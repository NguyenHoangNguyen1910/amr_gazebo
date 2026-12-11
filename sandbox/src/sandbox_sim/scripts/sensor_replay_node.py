#!/usr/bin/env python3
"""Publish simulated AMR sensor messages and simulation time."""
import os
import threading
import time

import rospy
from geometry_msgs.msg import Twist
from nav_msgs.msg import Odometry
from rosgraph_msgs.msg import Clock
from sensor_msgs.msg import Imu, JointState, LaserScan

from sandbox_sim.config import load_config
from sandbox_sim.kinematics import DifferentialDrive
from sandbox_sim.mock_map import PgmGridMap
from sandbox_sim.mock_messages import imu_message, odometry_messages, scan_message


class SandboxSensorReplayNode:
    def __init__(self):
        rospy.init_node("sandbox_sensor_replay")
        self.settings = load_config("mock.yaml")
        self.settings.update(rospy.get_param("~", {}))
        settings = self.settings
        for key in ("imu_yaw_noise_std", "imu_wz_noise_std", "imu_wz_bias", "gravity_z"):
            settings[key] = float(settings[key])
        settings["scan_samples"] = int(settings["scan_samples"])
        topics = settings["topics"]
        self.frames = settings["frames"]
        self.drive = DifferentialDrive(settings)

        self.clock_pub = rospy.Publisher("/clock", Clock, queue_size=10)
        self._sim_t0 = time.time()
        self._mono_t0 = time.monotonic()
        self._last_sim = self._sim_t0
        self._clk_lock = threading.Lock()

        self.scan_noise_std = float(settings["scan_noise_std"])

        self.grid_map = None
        map_yaml = str(settings["map_yaml"]).strip()
        if map_yaml and os.path.isfile(map_yaml):
            try:
                self.grid_map = PgmGridMap(map_yaml)
                rospy.loginfo("Mock sensor loaded PGM map: %s (%dx%d @ %.3fm)",
                              map_yaml, self.grid_map.width, self.grid_map.height, self.grid_map.resolution)
            except Exception as exc:
                rospy.logwarn("Failed to load ~map_yaml '%s' (%s); falling back to built-in room", map_yaml, exc)

        self.odom_pub = rospy.Publisher(topics["odom"], Odometry, queue_size=10)
        self.imu_pub = rospy.Publisher(topics["imu"], Imu, queue_size=20)
        self.scan_pub = rospy.Publisher(topics["scan"], LaserScan, queue_size=10)
        self.cam_scan_pub = rospy.Publisher(topics["camera"], LaserScan, queue_size=10)
        self.joint_pub = rospy.Publisher(topics["joints"], JointState, queue_size=10)
        rospy.Subscriber(topics["velocity"], Twist, self.cmd_cb, queue_size=10)

        self.drive.last_step_mono = time.monotonic()
        self.drive.last_ax = 0.0
        self.odom_period = 1.0 / float(settings["odom_rate"])
        self.imu_period = 1.0 / float(settings["imu_rate"])
        self.scan_period = 1.0 / float(settings["scan_rate"])
        self.cam_period = 1.0 / float(settings["cam_rate"])

        rospy.loginfo(
            "sandbox_sensor_replay started (monotonic /clock, map=%s, noise=%.4f)",
            "PGM" if self.grid_map else "builtin_room", self.scan_noise_std,
        )

    def now_sim(self):
        with self._clk_lock:
            t = max(self._sim_t0 + (time.monotonic() - self._mono_t0), self._last_sim + 1e-6)
            self._last_sim = t
            c = Clock()
            c.clock = rospy.Time.from_sec(t)
            self.clock_pub.publish(c)
            return c.clock

    def cmd_cb(self, msg):
        self.drive.command(msg.linear.x, msg.angular.z)

    def step_and_pub_odom(self):
        vl, vr = self.drive.step(time.monotonic(), self.odom_period)
        odom, joints = odometry_messages(
            self.drive, self.now_sim(), self.frames, self.settings["joints"], vl, vr
        )
        self.odom_pub.publish(odom)
        self.joint_pub.publish(joints)

    def pub_imu(self):
        self.imu_pub.publish(imu_message(self.drive, self.now_sim(), self.settings))

    def scan(self, frame, sensor, samples, period):
        return scan_message(
            self.drive, self.now_sim(), self.grid_map, self.scan_noise_std, self.frames[frame],
            sensor["offset_x"], sensor["angle_min"], sensor["angle_max"], samples,
            sensor["range_min"], sensor["range_max"], period,
        )

    def pub_scan(self):
        self.scan_pub.publish(self.scan(
            "scan", self.settings["laser"], self.settings["scan_samples"], self.scan_period
        ))

    def pub_camera_scan(self):
        camera = self.settings["camera"]
        self.cam_scan_pub.publish(self.scan("camera", camera, camera["samples"], self.cam_period))

    def spin(self):
        now = time.monotonic()
        next_odom = now
        next_imu = now
        next_scan = now
        next_cam = now
        while not rospy.is_shutdown():
            now = time.monotonic()
            did_work = False
            if now >= next_imu:
                self.pub_imu()
                next_imu += self.imu_period
                if next_imu < now:
                    next_imu = now + self.imu_period
                did_work = True
            if now >= next_odom:
                self.step_and_pub_odom()
                next_odom += self.odom_period
                if next_odom < now:
                    next_odom = now + self.odom_period
                did_work = True
            if now >= next_scan:
                self.pub_scan()
                next_scan += self.scan_period
                if next_scan < now:
                    next_scan = now + self.scan_period
                did_work = True
            if now >= next_cam:
                self.pub_camera_scan()
                next_cam += self.cam_period
                if next_cam < now:
                    next_cam = now + self.cam_period
                did_work = True
            if not did_work:
                nxt = min(next_imu, next_odom, next_scan, next_cam)
                time.sleep(min(max(0.001, nxt - now), 0.01))


if __name__ == "__main__":
    SandboxSensorReplayNode().spin()
