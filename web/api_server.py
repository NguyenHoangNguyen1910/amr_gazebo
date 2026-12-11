#!/usr/bin/env python3
"""Single-origin HTTP and ROS API for the Reeman HTML console.

This replaces the old Go webServer process. It serves web/index.html and the
small /reeman/* and /cmd/* API used by that page, while talking to the robot
through ROS topics and the files inside this AMR package.
"""

from __future__ import annotations

import argparse
import base64
import hashlib
import json
import math
import os
import re
import struct
import threading
import time
import urllib.parse
import zlib
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import yaml


ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "web"
DATA = ROOT / "data"
MAPS = DATA / "maps"
MAP_FILE = MAPS / "default.yaml"
WAYPOINT_FILE = MAPS / "waypoint.yaml"
VIRTUAL_FILE = MAPS / "virtual.yaml"
HTTP_PORT = int(os.environ.get("AMR_WEB_PORT", "8080"))
MAX_BODY = 1024 * 1024


class ApiError(Exception):
    def __init__(self, message: str, status: int = 400, code: str = ""):
        super().__init__(message)
        self.status = status
        self.code = code


def read_yaml(path: Path, default):
    try:
        with path.open("r", encoding="utf-8") as stream:
            value = yaml.safe_load(stream)
        return value if value is not None else default
    except FileNotFoundError:
        return default


def yaml_write_atomic(path: Path, value) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(path.name + ".tmp")
    with temp.open("w", encoding="utf-8") as stream:
        yaml.safe_dump(value, stream, allow_unicode=True, sort_keys=False)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temp, path)


def json_write_atomic(path: Path, value) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(path.name + ".tmp")
    with temp.open("w", encoding="utf-8") as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temp, path)


def finite_number(value, label: str) -> float:
    if isinstance(value, bool):
        raise ApiError(f"{label} must be a number")
    try:
        result = float(value)
    except (TypeError, ValueError):
        raise ApiError(f"{label} must be a number")
    if not math.isfinite(result):
        raise ApiError(f"{label} must be finite")
    return result


def pose_to_json(pose) -> dict:
    q = pose.orientation
    theta = math.atan2(2.0 * (q.w * q.z + q.x * q.y),
                       1.0 - 2.0 * (q.y * q.y + q.z * q.z))
    return {
        "x": float(pose.position.x),
        "y": float(pose.position.y),
        "theta": float(theta),
    }


def quaternion_from_yaw(theta: float):
    return math.sin(theta / 2.0), math.cos(theta / 2.0)


def png_bytes(width: int, height: int, rgb_rows: bytes) -> bytes:
    def chunk(kind: bytes, payload: bytes) -> bytes:
        body = kind + payload
        return struct.pack(">I", len(payload)) + body + struct.pack(">I", zlib.crc32(body) & 0xFFFFFFFF)

    raw = b"".join(b"\x00" + rgb_rows[y * width * 3:(y + 1) * width * 3]
                   for y in range(height))
    return (b"\x89PNG\r\n\x1a\n"
            + chunk(b"IHDR", struct.pack(">2I5B", width, height, 8, 2, 0, 0, 0))
            + chunk(b"IDAT", zlib.compress(raw, 6))
            + chunk(b"IEND", b""))


def occupancy_png(grid) -> bytes:
    width = int(grid.info.width)
    height = int(grid.info.height)
    if width <= 0 or height <= 0 or width * height != len(grid.data):
        raise ApiError("ROS map is incomplete", 503)
    pixels = bytearray(width * height * 3)
    for output_y in range(height):
        source_y = height - 1 - output_y
        for x in range(width):
            value = int(grid.data[source_y * width + x])
            shade = 205 if value < 0 else max(0, min(255, round(254 - value * 2.54)))
            index = (output_y * width + x) * 3
            pixels[index:index + 3] = bytes((shade, shade, shade))
    return png_bytes(width, height, bytes(pixels))


def image_data_url(path: Path) -> str | None:
    if not path.is_file():
        return None
    suffix = path.suffix.lower()
    mime = {".png": "image/png", ".jpg": "image/jpeg", ".jpeg": "image/jpeg",
            ".webp": "image/webp"}.get(suffix)
    if mime is None:
        return None
    try:
        encoded = base64.b64encode(path.read_bytes()).decode("ascii")
        return f"data:{mime};base64,{encoded}"
    except OSError:
        return None


def map_yaml(directory: Path) -> dict:
    value = read_yaml(directory / "default.yaml", {}) or {}
    image = Path(str(value.get("image", "default.pgm"))).name
    if not (directory / image).is_file():
        image = "default.pgm"
    return {
        "resolution": float(value.get("resolution", 0.05)),
        "origin_x": float((value.get("origin") or [0.0, 0.0, 0.0])[0]),
        "origin_y": float((value.get("origin") or [0.0, 0.0, 0.0])[1]),
        "image": image,
    }


def map_id(directory: Path) -> str:
    pgm = directory / "default.pgm"
    if pgm.is_file():
        digest = hashlib.md5()
        with pgm.open("rb") as stream:
            for block in iter(lambda: stream.read(1024 * 1024), b""):
                digest.update(block)
        return digest.hexdigest()
    return directory.name


def map_alias(directory: Path, identifier: str) -> str:
    for name_file in (directory / "name.md", directory / "name.txt"):
        try:
            alias = name_file.read_text(encoding="utf-8").strip()
            if alias:
                return alias
        except OSError:
            pass
    return identifier


def archive_directories():
    if not MAPS.is_dir():
        return []
    values = []
    for directory in MAPS.iterdir():
        if (directory.is_dir() and (directory / "default.yaml").is_file()
                and (directory / "default.pgm").is_file()):
            values.append(directory)
    return sorted(values, key=lambda item: item.name)


class RosBridge:
    def __init__(self):
        self.lock = threading.RLock()
        self.ready = False
        self.error = "waiting for ROS master"
        self.stop_event = threading.Event()
        self.values = {
            "pose_msg": None, "pose_at": 0.0, "tf_listener": None,
            "map": None, "map_at": 0.0, "scan": None, "scan_at": 0.0,
            "plan": None, "plan_at": 0.0, "score": None, "score_at": 0.0,
            "battery": None, "battery_at": 0.0, "charge_flag": 0,
            "mode_text": "", "mode_at": 0.0,
            "nav_status": None, "nav_at": 0.0, "move_status": None,
            "mileage": 0.0, "odom": None, "map_result": "", "map_result_at": 0.0,
            "goal": None, "goal_xy": None, "requested_mode": 2,
            "requested_mode_at": 0.0, "requested_mode_timeout": 0.0,
        }
        self.rospy = None
        self.publishers = {}
        self.subscribers = []

    def start(self):
        threading.Thread(target=self._ros_thread, name="amr-ros-bridge", daemon=True).start()

    def _ros_thread(self):
        try:
            import rosgraph
            import rospy

            master_uri = os.environ.get("ROS_MASTER_URI", "http://127.0.0.1:11311")
            master = rosgraph.Master("/amr_html_api")
            while not self.stop_event.is_set():
                try:
                    master.getPid()
                    break
                except Exception:
                    time.sleep(0.5)
            if self.stop_event.is_set():
                return

            rospy.init_node("amr_html_api", anonymous=False, disable_signals=True)
            from actionlib_msgs.msg import GoalStatusArray
            from cartographer_ros_msgs.msg import WorkingState
            from driver_msgs.msg import BatteryInfo, PowerSystemEvent
            from geometry_msgs.msg import PoseStamped, Twist
            from nav_msgs.msg import OccupancyGrid, Odometry, Path as RosPath
            from sensor_msgs.msg import LaserScan
            from std_msgs.msg import Empty, Float32, Int32, String
            from yocs_msgs.msg import NavigationControl, NavigationControlStatus, Waypoint, WaypointList
            from yoyo_msgs.msg import Reloc

            self.rospy = rospy
            self.msg = {
                "GoalStatusArray": GoalStatusArray, "WorkingState": WorkingState,
                "BatteryInfo": BatteryInfo, "PowerSystemEvent": PowerSystemEvent,
                "PoseStamped": PoseStamped, "Twist": Twist,
                "OccupancyGrid": OccupancyGrid, "Odometry": Odometry,
                "RosPath": RosPath, "LaserScan": LaserScan, "Empty": Empty,
                "Float32": Float32, "Int32": Int32, "String": String,
                "NavigationControl": NavigationControl,
                "NavigationControlStatus": NavigationControlStatus,
                "Waypoint": Waypoint, "WaypointList": WaypointList, "Reloc": Reloc,
            }
            self.publishers = {
                "/robot_api/nav_ctrl": rospy.Publisher("/robot_api/nav_ctrl", NavigationControl, queue_size=10),
                "/robot_api/docking": rospy.Publisher("/robot_api/docking", String, queue_size=5),
                "/robot_api/reloc": rospy.Publisher("/robot_api/reloc", Reloc, queue_size=2),
                "/robot_api/robot_mode": rospy.Publisher("/robot_api/robot_mode", String, queue_size=2),
                "/robot_api/map_controller": rospy.Publisher("/robot_api/map_controller", String, queue_size=2),
                "/robot_api/remap_initpose": rospy.Publisher("/robot_api/remap_initpose", Empty, queue_size=2),
                "/robot_api/waypoints": rospy.Publisher("/robot_api/waypoints", WaypointList, queue_size=1, latch=True),
                "/agv_mode": rospy.Publisher("/agv_mode", Int32, queue_size=2),
                "/input/webapp": rospy.Publisher("/input/webapp", Twist, queue_size=2),
            }
            self.subscribers = [
                rospy.Subscriber("/get_current_pose", PoseStamped, self._pose_cb, queue_size=1),
                rospy.Subscriber("/move_base/feedback", self._feedback_class(), self._feedback_cb, queue_size=1),
                rospy.Subscriber("/move_base/current_goal", PoseStamped, self._current_goal_cb, queue_size=1),
                rospy.Subscriber("/map", OccupancyGrid, self._map_cb, queue_size=1),
                rospy.Subscriber("/scan", LaserScan, self._scan_cb, queue_size=1),
                rospy.Subscriber("/move_base/FTCPlanner/global_plan", RosPath, self._plan_cb, queue_size=1),
                rospy.Subscriber("/scan_match_score", Float32, self._score_cb, queue_size=1),
                rospy.Subscriber("/mobile_base/events/battery_info", BatteryInfo, self._battery_cb, queue_size=1),
                rospy.Subscriber("/mobile_base/events/charger", PowerSystemEvent, self._charger_cb, queue_size=1),
                rospy.Subscriber("/robot_api/nav_ctrl_status", NavigationControlStatus, self._nav_cb, queue_size=1),
                rospy.Subscriber("/move_base/status", GoalStatusArray, self._move_status_cb, queue_size=1),
                rospy.Subscriber("/robot_api/mileage_vel", self._mileage_class(), self._mileage_cb, queue_size=1),
                rospy.Subscriber("/odom", Odometry, self._odom_cb, queue_size=1),
                rospy.Subscriber("/working_state", WorkingState, self._mode_cb, queue_size=1),
                rospy.Subscriber("/robot_api/map_result", String, self._map_result_cb, queue_size=1),
            ]
            import tf
            with self.lock:
                self.values["tf_listener"] = tf.TransformListener(cache_time=rospy.Duration(5.0))
            self.ready = True
            self.error = ""
            rospy.spin()
        except Exception as exc:
            self.error = str(exc)
            self.ready = False

    def _feedback_class(self):
        from move_base_msgs.msg import MoveBaseActionFeedback
        return MoveBaseActionFeedback

    def _mileage_class(self):
        from yoyo_msgs.msg import MileageVel
        return MileageVel

    def _put(self, **values):
        with self.lock:
            self.values.update(values)

    def _pose_cb(self, msg):
        self._put(pose_msg=msg, pose_at=time.time())

    def _feedback_cb(self, msg):
        self._put(pose_msg=msg.feedback.base_position, pose_at=time.time())

    def _current_goal_cb(self, msg):
        self._put(goal_xy=(float(msg.pose.position.x), float(msg.pose.position.y)))

    def _map_cb(self, msg):
        self._put(map=msg, map_at=time.time())

    def _scan_cb(self, msg):
        self._put(scan=msg, scan_at=time.time())

    def _plan_cb(self, msg):
        self._put(plan=msg, plan_at=time.time())

    def _score_cb(self, msg):
        self._put(score=float(msg.data), score_at=time.time())

    def _battery_cb(self, msg):
        self._put(battery=msg, battery_at=time.time())

    def _charger_cb(self, msg):
        self._put(charge_flag=int(msg.event))

    def _nav_cb(self, msg):
        self._put(nav_status=msg, nav_at=time.time())

    def _move_status_cb(self, msg):
        self._put(move_status=msg)

    def _mileage_cb(self, msg):
        value = float(getattr(msg, "dis_x", 0.0))
        self._put(mileage=value)

    def _odom_cb(self, msg):
        self._put(odom=msg)

    def _mode_cb(self, msg):
        text_value = str(getattr(msg, "state", "")).strip().lower()
        if text_value:
            self._put(mode_text=text_value, mode_at=time.time())

    def _map_result_cb(self, msg):
        self._put(map_result=str(msg.data), map_result_at=time.time())

    def require_ready(self):
        if not self.ready:
            raise ApiError("ROS bridge is not ready: " + (self.error or "waiting for ROS"), 503)

    def publish(self, topic: str, msg):
        self.require_ready()
        publisher = self.publishers.get(topic)
        if publisher is None:
            raise ApiError("ROS publisher is unavailable", 503)
        deadline = time.time() + 1.5
        while publisher.get_num_connections() == 0 and time.time() < deadline:
            if self.rospy.is_shutdown():
                raise ApiError("ROS is shutting down", 503)
            time.sleep(0.05)
        publisher.publish(msg)

    def mode(self):
        with self.lock:
            state = dict(self.values)
        text_value = state["mode_text"]
        reported = None
        if "navigation" in text_value or "localization" in text_value:
            reported = 2
        elif any(word in text_value for word in ("mapping", "scan", "slam", "update")):
            reported = 1
        if time.time() - state["requested_mode_at"] < state["requested_mode_timeout"]:
            if reported == state["requested_mode"]:
                return int(reported)
            return 0
        if reported is not None:
            return int(reported)
        return int(state["requested_mode"] or 2)

    def pose(self):
        self.require_ready()
        with self.lock:
            msg = self.values["pose_msg"]
            listener = self.values["tf_listener"]
            at = self.values["pose_at"]
        if msg is not None and time.time() - at < 2.5:
            return pose_to_json(msg.pose)
        if listener is not None:
            for frame in ("base_footprint", "base_link", "base_laser"):
                try:
                    listener.waitForTransform("map", frame, self.rospy.Time(0), self.rospy.Duration(0.25))
                    trans, rot = listener.lookupTransform("map", frame, self.rospy.Time(0))
                    from tf.transformations import euler_from_quaternion
                    theta = euler_from_quaternion(rot)[2]
                    return {"x": float(trans[0]), "y": float(trans[1]), "theta": float(theta)}
                except Exception:
                    continue
        raise ApiError("Robot pose is not available yet", 503)

    def map_snapshot(self):
        self.require_ready()
        with self.lock:
            msg = self.values["map"]
            at = self.values["map_at"]
        if msg is not None and time.time() - at < 10.0:
            return msg
        return None

    def scan_points(self):
        self.require_ready()
        with self.lock:
            scan = self.values["scan"]
            at = self.values["scan_at"]
        if scan is None or time.time() - at > 3.0:
            return []
        points = []
        count = len(scan.ranges)
        step = max(1, count // 1200)
        angle = scan.angle_min
        for index in range(0, count, step):
            distance = float(scan.ranges[index])
            if math.isfinite(distance) and scan.range_min <= distance <= scan.range_max:
                a = angle + index * scan.angle_increment
                points.append([distance * math.cos(a), distance * math.sin(a)])
        return points

    def plan_points(self):
        self.require_ready()
        with self.lock:
            plan = self.values["plan"]
            at = self.values["plan_at"]
        if plan is None or time.time() - at > 5.0:
            return []
        return [[float(p.pose.position.x), float(p.pose.position.y)] for p in plan.poses]

    def status(self):
        self.require_ready()
        with self.lock:
            state = dict(self.values)
        status_msg = state["nav_status"]
        now = time.time()
        if status_msg is None or now - state["nav_at"] > 3.0:
            return None
        result = int(status_msg.status)
        if result == 0 and not state["goal"]:
            return None
        plan = state["plan"]
        pose = None
        try:
            pose = self.pose()
        except ApiError:
            pass
        points = []
        if plan is not None and now - state["plan_at"] < 5.0:
            points = [[float(p.pose.position.x), float(p.pose.position.y)] for p in plan.poses]
        distance = None
        if len(points) >= 2:
            distance = sum(math.hypot(points[i][0] - points[i-1][0],
                                      points[i][1] - points[i-1][1])
                           for i in range(1, len(points)))
        elif pose is not None and state["goal_xy"] is not None:
            distance = math.hypot(state["goal_xy"][0] - pose["x"],
                                  state["goal_xy"][1] - pose["y"])
        goal = state["goal"]
        return {
            "res": result,
            "goal": goal if goal else None,
            "dist": distance,
            "mileage": float(state["mileage"]),
        }


BRIDGE = RosBridge()
WAYPOINT_LOCK = threading.RLock()
COMMAND_LOCK = threading.RLock()


def read_waypoints() -> list[dict]:
    value = read_yaml(WAYPOINT_FILE, {}) or {}
    items = value.get("waypoints", []) if isinstance(value, dict) else []
    results = []
    for item in items:
        if not isinstance(item, dict):
            continue
        pose = item.get("pose") or {}
        try:
            results.append({
                "name": str(item["name"]),
                "type": str(item.get("type", "normal")),
                "pose": {
                    "x": float(pose["x"]),
                    "y": float(pose["y"]),
                    "theta": float(pose["theta"]),
                },
            })
        except (KeyError, TypeError, ValueError):
            continue
    return results


def write_waypoints(items: list[dict]) -> None:
    with WAYPOINT_LOCK:
        yaml_write_atomic(WAYPOINT_FILE, {"waypoints": items})
    BRIDGE.require_ready()
    WaypointList = BRIDGE.msg["WaypointList"]
    Waypoint = BRIDGE.msg["Waypoint"]
    message = WaypointList()
    stamp = BRIDGE.rospy.Time.now()
    for item in items:
        point = Waypoint()
        point.header.stamp = stamp
        point.header.frame_id = "map"
        point.name = item["name"]
        point.type = item["type"]
        point.pose.position.x = item["pose"]["x"]
        point.pose.position.y = item["pose"]["y"]
        point.pose.position.z = 0.0
        z, w = quaternion_from_yaw(item["pose"]["theta"])
        point.pose.orientation.z = z
        point.pose.orientation.w = w
        message.waypoints.append(point)
    BRIDGE.publish("/robot_api/waypoints", message)


def current_map_info():
    config = map_yaml(MAPS)
    identifier = map_id(MAPS)
    matching = next((d for d in archive_directories() if map_id(d) == identifier), None)
    alias = map_alias(matching, identifier) if matching else identifier
    image = MAPS / "default.png"
    return {
        "name": identifier,
        "alias": alias,
        "resolution": config["resolution"],
        "origin_x": config["origin_x"],
        "origin_y": config["origin_y"],
        "image": image,
    }


def map_payload(directory: Path, current: bool = False) -> dict:
    metadata = map_yaml(directory)
    if current:
        grid = BRIDGE.map_snapshot() if BRIDGE.ready else None
        if grid is not None:
            png = occupancy_png(grid)
            width, height = int(grid.info.width), int(grid.info.height)
            resolution = float(grid.info.resolution)
            origin_x = float(grid.info.origin.position.x)
            origin_y = float(grid.info.origin.position.y)
            url = "data:image/png;base64," + base64.b64encode(png).decode("ascii")
            return {
                "width": width, "height": height, "resolution": resolution,
                "origin_x": origin_x, "origin_y": origin_y, "image_url": url,
            }
    image_url = image_data_url(directory / "default.png")
    if image_url is None:
        image_url = image_data_url(directory / "default_thumb.png")
    if image_url is None:
        raise ApiError(f"Map image is missing in {directory.name}", 404)
    width = height = 0
    try:
        with (directory / "default.png").open("rb") as stream:
            header = stream.read(24)
        if header[:8] == b"\x89PNG\r\n\x1a\n":
            width, height = struct.unpack(">II", header[16:24])
    except OSError:
        pass
    return {
        "width": width, "height": height,
        "resolution": metadata["resolution"],
        "origin_x": metadata["origin_x"], "origin_y": metadata["origin_y"],
        "image_url": image_url,
    }


def map_entries(include_current: bool) -> list[dict]:
    entries = []
    if include_current:
        current = current_map_info()
        try:
            entries.append({
                "name": current["name"], "alias": current["alias"],
                "map": map_payload(MAPS, current=True),
            })
        except ApiError:
            pass
    current_name = current_map_info()["name"]
    for directory in archive_directories():
        identifier = map_id(directory)
        if identifier == current_name:
            continue
        entry = {
            "name": identifier,
            "alias": map_alias(directory, identifier),
        }
        if include_current:
            try:
                entry["map"] = map_payload(directory)
            except ApiError:
                entry["map"] = {}
        entries.append(entry)
    return entries


def json_error(handler, error: ApiError):
    payload = {"error": str(error)}
    if error.code:
        payload["error_code"] = error.code
    handler.send_json(payload, error.status)


class Handler(BaseHTTPRequestHandler):
    server_version = "AMRHtmlApi/1.0"

    def log_message(self, fmt, *args):
        if args and str(args[1]) not in ("200", "304"):
            super().log_message(fmt, *args)

    def send_json(self, value, status=200):
        body = json.dumps(value, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(body)

    def send_bytes(self, data: bytes, content_type: str, status=200):
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(data)

    def read_json(self):
        try:
            length = int(self.headers.get("Content-Length", "0"))
        except ValueError:
            raise ApiError("Invalid Content-Length")
        if length <= 0 or length > MAX_BODY:
            raise ApiError("Request body is empty or too large")
        try:
            value = json.loads(self.rfile.read(length).decode("utf-8"))
        except (UnicodeDecodeError, json.JSONDecodeError):
            raise ApiError("Request body must be valid JSON")
        return value

    def do_OPTIONS(self):
        self.send_response(204)
        self.send_header("Allow", "GET, POST, PUT, DELETE, OPTIONS")
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        self.end_headers()

    def do_GET(self):
        path = urllib.parse.urlsplit(self.path).path
        try:
            if path == "/healthz":
                self.send_json({"status": "ok", "ros_ready": BRIDGE.ready,
                                "ros_error": BRIDGE.error})
                return
            if path == "/":
                self.serve_web("index.html")
                return
            if path.startswith("/static/"):
                self.serve_web(path[len("/static/"):])
                return
            if path == "/reeman/pose":
                self.send_json(BRIDGE.pose())
            elif path == "/reeman/current_map":
                info = current_map_info()
                self.send_json({"name": info["name"], "alias": info["alias"]})
            elif path == "/reeman/map":
                self.send_json(map_payload(MAPS, current=True))
            elif path == "/reeman/position":
                self.send_json({"waypoints": read_waypoints()})
            elif path == "/reeman/restrict_layer":
                self.send_json(read_yaml(VIRTUAL_FILE, {"waypoints": []}))
            elif path == "/reeman/base_encode":
                self.send_json(self.base_encode())
            elif path == "/reeman/nav_status":
                status = BRIDGE.status()
                if status is None:
                    self.send_json({"error": "No active navigation goal", "error_code": "004"}, 404)
                else:
                    self.send_json(status)
            elif path == "/reeman/global_plan":
                self.send_json({"coordinates": BRIDGE.plan_points()})
            elif path == "/reeman/ros_res":
                with BRIDGE.lock:
                    score = BRIDGE.values["score"]
                    at = BRIDGE.values["score_at"]
                if score is None or time.time() - at > 5.0:
                    self.send_json({"error": "Localization score is not available"}, 503)
                else:
                    self.send_json({"result": f"fitness_score: {score:.6f}"})
            elif path == "/reeman/laser_pro":
                self.send_json({"coordinates": BRIDGE.scan_points()})
            elif path == "/reeman/get_mode":
                self.send_json({"mode": BRIDGE.mode()})
            elif path == "/reeman/map_list":
                self.send_json([{"name": e["name"], "alias": e["alias"]}
                                for e in map_entries(False)])
            elif path == "/reeman/history_map":
                self.send_json({"maps": map_entries(True)})
            else:
                self.send_json({"error": "Not found"}, 404)
        except ApiError as error:
            json_error(self, error)
        except (OSError, ValueError, TypeError) as error:
            json_error(self, ApiError(str(error), 500))

    def base_encode(self):
        BRIDGE.require_ready()
        with BRIDGE.lock:
            battery = BRIDGE.values["battery"]
            at = BRIDGE.values["battery_at"]
            flag = BRIDGE.values["charge_flag"]
        percent = 0.0
        if battery is not None and time.time() - at < 10.0:
            full = float(getattr(battery, "full_capacity", 0))
            capacity = float(getattr(battery, "capacity", 0))
            if full > 0:
                percent = max(0.0, min(100.0, capacity * 100.0 / full))
            elif hasattr(battery, "battery"):
                percent = float(battery.battery)
        return {"battery": percent, "chargeFlag": int(flag)}

    def serve_web(self, relative):
        candidate = (WEB / relative).resolve()
        try:
            candidate.relative_to(WEB.resolve())
        except ValueError:
            self.send_json({"error": "Not found"}, 404)
            return
        if not candidate.is_file():
            self.send_json({"error": "Not found"}, 404)
            return
        suffix = candidate.suffix.lower()
        content_type = {
            ".html": "text/html; charset=utf-8",
            ".css": "text/css; charset=utf-8",
            ".js": "application/javascript; charset=utf-8",
            ".svg": "image/svg+xml",
            ".png": "image/png",
            ".jpg": "image/jpeg",
            ".ico": "image/x-icon",
        }.get(suffix, "application/octet-stream")
        self.send_bytes(candidate.read_bytes(), content_type)

    def do_POST(self):
        self.handle_mutation("POST")

    def do_PUT(self):
        self.handle_mutation("PUT")

    def do_DELETE(self):
        self.handle_mutation("DELETE")

    def handle_mutation(self, method):
        path = urllib.parse.urlsplit(self.path).path
        try:
            if path.startswith("/cmd/"):
                payload = self.read_json()
                result = self.dispatch_command(path[len("/cmd/"):], method, payload)
                self.send_json(result)
                return
            self.send_json({"error": "Not found"}, 404)
        except ApiError as error:
            json_error(self, error)
        except Exception as error:
            json_error(self, ApiError(str(error), 500))

    def dispatch_command(self, name, method, payload):
        if name == "position":
            return self.edit_waypoint(method, payload)
        if method != "POST":
            raise ApiError("This command requires POST", 405)
        if not isinstance(payload, dict):
            raise ApiError("Request body must be a JSON object")
        if name in ("nav", "reloc_pose"):
            x = finite_number(payload.get("x"), "x")
            y = finite_number(payload.get("y"), "y")
            theta = finite_number(payload.get("theta"), "theta")
            if name == "nav":
                self.send_nav_goal(x, y, theta)
                return {"status": "success"}
            BRIDGE.require_ready()
            msg = BRIDGE.msg["Reloc"]()
            msg.x, msg.y, msg.z = x, y, theta
            BRIDGE.publish("/robot_api/reloc", msg)
            return {"status": "success"}
        if name == "nav_name":
            point = payload.get("point")
            if not isinstance(point, str) or not point:
                raise ApiError("point must be a non-empty string")
            if not any(item["name"] == point for item in read_waypoints()):
                raise ApiError("Point not found", 404)
            self.send_named_goal(point)
            return {"status": "success"}
        if name in ("cancel_goal", "resume_nav"):
            self.send_nav_control(0 if name == "cancel_goal" else 3)
            if name == "cancel_goal":
                with BRIDGE.lock:
                    BRIDGE.values["goal"] = None
                    BRIDGE.values["goal_xy"] = None
            return {"status": "success"}
        if name == "charge":
            charge_type = payload.get("type")
            if charge_type not in (0, 1, False, True):
                raise ApiError("type must be 0 or 1")
            point = payload.get("point", "charging_pile")
            if not isinstance(point, str) or not point:
                raise ApiError("point must be a non-empty string")
            BRIDGE.require_ready()
            docking = BRIDGE.msg["String"]()
            docking.data = "dock:start" if int(charge_type) == 0 else "dock:stop"
            BRIDGE.publish("/robot_api/docking", docking)
            self.send_named_goal(point, charge=True)
            return {"status": "success"}
        if name == "speed":
            vx = finite_number(payload.get("vx"), "vx")
            vth = finite_number(payload.get("vth"), "vth")
            if BRIDGE.mode() != 1:
                raise ApiError("Manual drive is only enabled in map scan mode", 409)
            # Keep the scan-mode drive pad within the robot API's configured limits.
            vx = max(-0.3, min(0.3, vx))
            vth = max(-0.6, min(0.6, vth))
            BRIDGE.require_ready()
            msg = BRIDGE.msg["Twist"]()
            msg.linear.x = vx
            msg.angular.z = vth
            BRIDGE.publish("/input/webapp", msg)
            return {"status": "success"}
        if name == "set_mode":
            mode = payload.get("mode")
            if isinstance(mode, bool) or mode not in (1, 2):
                raise ApiError("mode must be 1 (mapping) or 2 (navigation)")
            BRIDGE.require_ready()
            if mode == 1:
                self.require_idle_navigation()
            msg = BRIDGE.msg["Int32"]()
            msg.data = int(mode)
            BRIDGE.publish("/agv_mode", msg)
            mode_text = BRIDGE.msg["String"]()
            mode_text.data = "slam" if mode == 1 else "navigation"
            BRIDGE.publish("/robot_api/robot_mode", mode_text)
            with BRIDGE.lock:
                BRIDGE.values["requested_mode"] = int(mode)
                BRIDGE.values["requested_mode_at"] = time.time()
                BRIDGE.values["requested_mode_timeout"] = 35.0
            return {"status": "success"}
        if name == "save_map":
            if BRIDGE.mode() != 1:
                raise ApiError("Robot is not in map scan mode", 409)
            BRIDGE.require_ready()
            with BRIDGE.lock:
                before = BRIDGE.values["map_result_at"]
            command = BRIDGE.msg["String"]()
            command.data = "save"
            BRIDGE.publish("/robot_api/map_controller", command)
            threading.Thread(target=self._finish_map_save, args=(before,),
                             name="amr-map-save-watch", daemon=True).start()
            return {"status": "success"}
        if name == "apply_map":
            map_name = payload.get("name")
            if not isinstance(map_name, str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", map_name):
                raise ApiError("Invalid map name")
            if BRIDGE.mode() != 2:
                raise ApiError("Switch to navigation mode before applying a map", 409)
            self.require_idle_navigation()
            BRIDGE.require_ready()
            match = next((d for d in archive_directories() if map_id(d) == map_name), None)
            if match is None:
                raise ApiError("Map not found", 404)
            command = BRIDGE.msg["String"]()
            command.data = "edit " + map_name
            BRIDGE.publish("/robot_api/map_controller", command)
            return {"status": "success"}
        raise ApiError("Unknown command", 404)

    def send_nav_control(self, control, mode=0, x=0.0, y=0.0, theta=0.0,
                         goal_name="", set_points=""):
        BRIDGE.require_ready()
        message = BRIDGE.msg["NavigationControl"]()
        message.control = int(control)
        message.mode = int(mode)
        message.x = float(x)
        message.y = float(y)
        message.z = float(theta)
        message.goal_name = goal_name
        message.set_points = set_points
        BRIDGE.publish("/robot_api/nav_ctrl", message)

    def send_nav_goal(self, x, y, theta):
        # Match yoyo_webapp's GOAL command: START control, point mode, pose fields.
        point_string = f"{theta:.6f},{x:.6f},{y:.6f},"
        self.send_nav_control(1, 4, x, y, theta, goal_name=point_string)
        with BRIDGE.lock:
            BRIDGE.values["goal"] = "map pose"
            BRIDGE.values["goal_xy"] = (x, y)

    def send_named_goal(self, point, charge=False):
        self.send_nav_control(1, 5, goal_name=point)
        with BRIDGE.lock:
            BRIDGE.values["goal"] = point
            match = next((item for item in read_waypoints() if item["name"] == point), None)
            BRIDGE.values["goal_xy"] = ((match["pose"]["x"], match["pose"]["y"])
                                        if match else None)

    def edit_waypoint(self, method, payload):
        BRIDGE.require_ready()
        with WAYPOINT_LOCK:
            points = read_waypoints()
            if method == "POST":
                item = self.validate_waypoint(payload)
                if any(point["name"] == item["name"] for point in points):
                    raise ApiError("Waypoint name already exists", 409)
                points.append(item)
            elif method == "PUT":
                if not isinstance(payload, dict) or not isinstance(payload.get("name"), str):
                    raise ApiError("name is required")
                item = self.validate_waypoint(payload.get("point"))
                old_name = payload["name"]
                index = next((i for i, point in enumerate(points)
                              if point["name"] == old_name), None)
                if index is None:
                    raise ApiError("Waypoint not found", 404)
                if item["name"] != old_name and any(p["name"] == item["name"] for p in points):
                    raise ApiError("Waypoint name already exists", 409)
                points[index] = item
            elif method == "DELETE":
                if not isinstance(payload, list) or not payload or not all(isinstance(n, str) for n in payload):
                    raise ApiError("DELETE body must be an array of waypoint names")
                selected = set(payload)
                remaining = [point for point in points if point["name"] not in selected]
                if len(remaining) == len(points):
                    raise ApiError("Waypoint not found", 404)
                points = remaining
            write_waypoints(points)
        return {"status": "success"}

    @staticmethod
    def require_idle_navigation():
        status = BRIDGE.status()
        if status is not None and status["res"] not in (0, 3, 4):
            raise ApiError("Stop the current navigation task first", 409)

    @staticmethod
    def _finish_map_save(previous_result_at):
        deadline = time.time() + 90.0
        while time.time() < deadline and not BRIDGE.stop_event.is_set():
            with BRIDGE.lock:
                result = BRIDGE.values["map_result"]
                result_at = BRIDGE.values["map_result_at"]
            if result and result_at > previous_result_at:
                lowered = result.lower()
                if any(word in lowered for word in ("fail", "error", "abort", "failed")):
                    return
                try:
                    mode_msg = BRIDGE.msg["Int32"]()
                    mode_msg.data = 2
                    BRIDGE.publish("/agv_mode", mode_msg)
                    robot_mode = BRIDGE.msg["String"]()
                    robot_mode.data = "navigation"
                    BRIDGE.publish("/robot_api/robot_mode", robot_mode)
                    with BRIDGE.lock:
                        BRIDGE.values["requested_mode"] = 2
                        BRIDGE.values["requested_mode_at"] = time.time()
                        BRIDGE.values["requested_mode_timeout"] = 35.0
                except Exception:
                    pass
                return
            time.sleep(0.25)

    @staticmethod
    def validate_waypoint(value):
        if not isinstance(value, dict):
            raise ApiError("Waypoint must be a JSON object")
        name = value.get("name")
        kind = value.get("type")
        if not isinstance(name, str) or not name or len(name) > 32 or re.search(r'[\\\s%$/"]', name) or name.startswith("w_"):
            raise ApiError("Invalid waypoint name")
        if not isinstance(kind, str) or not kind:
            raise ApiError("type must be a non-empty string")
        pose = value.get("pose")
        if not isinstance(pose, dict):
            raise ApiError("pose must be an object")
        return {
            "name": name,
            "type": kind,
            "pose": {
                "x": finite_number(pose.get("x"), "pose.x"),
                "y": finite_number(pose.get("y"), "pose.y"),
                "theta": finite_number(pose.get("theta"), "pose.theta"),
            },
        }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", default=os.environ.get("AMR_WEB_HOST", "0.0.0.0"))
    parser.add_argument("--port", type=int, default=HTTP_PORT)
    args = parser.parse_args()
    if not (1 <= args.port <= 65535):
        parser.error("--port must be between 1 and 65535")
    BRIDGE.start()
    server = ThreadingHTTPServer((args.host, args.port), Handler)
    server.daemon_threads = True
    print(f"AMR HTML/API listening on http://{args.host}:{args.port} (webServer is not used)", flush=True)
    try:
        server.serve_forever(poll_interval=0.25)
    except KeyboardInterrupt:
        pass
    finally:
        BRIDGE.stop_event.set()
        server.server_close()


if __name__ == "__main__":
    main()
