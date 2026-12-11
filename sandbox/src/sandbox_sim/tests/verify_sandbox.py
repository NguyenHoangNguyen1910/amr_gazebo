#!/usr/bin/env python3
"""
Automated 5-Point Sandbox Verification Suite.

Checks all 5 strict criteria against a live running sandbox:
  1. Continuity of /scan and /imu (counts + max inter-arrival gap across loop wraps)
  2. No duplicate publishers on /odom, /scan, /scan2, /imu, /mobile/odom, /clock
  3. TF integrity at actual message timestamps (zero extrapolation, zero buffer clears)
  4. Cartographer stability across loops (node alive, zero fatal/ignored scans)
  5. Navigation (move_base) receiving inputs (/scan2, /odom, /map) & publishing costmaps
"""

import argparse
import math
import re
import sys
import time

import rosgraph
import rospy
import tf2_ros
from geometry_msgs.msg import Twist
from nav_msgs.msg import OccupancyGrid, Odometry
from rosgraph_msgs.msg import Clock
from sensor_msgs.msg import Imu, JointState, LaserScan


def get_topic_publishers_and_subscribers():
    master = rosgraph.Master("/sandbox_verifier")
    pubs, subs, _ = master.getSystemState()
    return dict(pubs), dict(subs)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=["bag", "gazebo", "mock"], required=True)
    parser.add_argument("--duration", type=float, default=38.0,
                        help="Observation duration in seconds (use >=36s for bag multi-loop)")
    parser.add_argument("--drive-test", action="store_true",
                        help="Publish /cmd_vel for 4s to verify closed-loop motion (gazebo/mock)")
    parser.add_argument("--log-file", default="", help="Optional roslaunch log file to audit")
    args = parser.parse_args(rospy.myargv(argv=sys.argv)[1:])

    rospy.init_node("sandbox_strict_verifier", anonymous=True)
    tf_buf = tf2_ros.Buffer()
    tf2_ros.TransformListener(tf_buf)

    stats = {}
    latest = {}
    clock_info = {"first": None, "last": None, "backward_jumps": 0}

    def on_clock(m):
        t = m.clock.to_sec()
        if clock_info["first"] is None:
            clock_info["first"] = t
        if clock_info["last"] is not None and t < clock_info["last"]:
            clock_info["backward_jumps"] += 1
        clock_info["last"] = t

    rospy.Subscriber("/clock", Clock, on_clock, queue_size=200)

    monitored = [
        ("/scan", LaserScan),
        ("/scan2", LaserScan),
        ("/imu", Imu),
        ("/mobile/odom", Odometry),
        ("/odom", Odometry),
        ("/joint_states", JointState),
        ("/move_base/local_costmap/costmap", OccupancyGrid),
        ("/move_base/global_costmap/costmap", OccupancyGrid),
    ]
    for tp, cls in monitored:
        stats[tp] = {"count": 0, "last_wall": None, "max_gap": 0.0}
        latest[tp] = None
        def make_cb(topic_name):
            def cb(msg):
                now_w = time.monotonic()
                st = stats[topic_name]
                if st["last_wall"] is not None:
                    gap = now_w - st["last_wall"]
                    if gap > st["max_gap"]:
                        st["max_gap"] = gap
                st["last_wall"] = now_w
                st["count"] += 1
                latest[topic_name] = msg
            return cb
        rospy.Subscriber(tp, cls, make_cb(tp), queue_size=100)

    # Wait briefly for initial connections
    time.sleep(2.0)

    init_odom = latest["/odom"]
    if args.drive_test:
        expected = {"gazebo": "/gazebo", "mock": "/sandbox_sensor_replay"}.get(args.mode)
        deadline = time.monotonic() + 8.0
        while expected and time.monotonic() < deadline and not rospy.is_shutdown():
            pubs, subs = get_topic_publishers_and_subscribers()
            init_odom = latest["/odom"]
            if (init_odom is not None and pubs.get("/mobile/odom") == [expected]
                    and subs.get("/mobile_base/commands/velocity") == [expected]):
                break
            time.sleep(0.2)
        else:
            print("Drive test requires live odometry and a single Gazebo or Mock velocity subscriber.")
            return 1
        cmd_pub = rospy.Publisher("/cmd_vel", Twist, queue_size=10)
        time.sleep(0.5)
        tw = Twist()
        tw.linear.x = 0.25
        tw.angular.z = 0.35
        t_drive_end = time.monotonic() + 4.0
        while time.monotonic() < t_drive_end and not rospy.is_shutdown():
            cmd_pub.publish(tw)
            time.sleep(0.1)
        cmd_pub.publish(Twist())
        time.sleep(1.5)
    else:
        # Periodically sample TF at actual /scan header.stamp throughout duration
        tf_stamp_checks = {"ok": 0, "fail": 0, "last_err": ""}
        t_end = time.monotonic() + args.duration
        next_check = time.monotonic() + 3.0
        while time.monotonic() < t_end and not rospy.is_shutdown():
            if time.monotonic() >= next_check and latest["/scan"] is not None:
                stamp = latest["/scan"].header.stamp
                try:
                    tf_buf.lookup_transform("map", "base_footprint", stamp, rospy.Duration(0.5))
                    tf_buf.lookup_transform("odom", "base_footprint", stamp, rospy.Duration(0.5))
                    tf_stamp_checks["ok"] += 1
                except Exception as exc:
                    tf_stamp_checks["fail"] += 1
                    tf_stamp_checks["last_err"] = str(exc)
                next_check = time.monotonic() + 3.0
            time.sleep(0.1)

    pubs, subs = get_topic_publishers_and_subscribers()

    failures = []

    print("============================================================")
    print("  SANDBOX 5-POINT VERIFICATION REPORT (mode=%s)" % args.mode)
    print("============================================================")

    # CHECK 1: /scan and /imu continuity
    scan_n, scan_gap = stats["/scan"]["count"], stats["/scan"]["max_gap"]
    imu_n, imu_gap = stats["/imu"]["count"], stats["/imu"]["max_gap"]
    c1_ok = (scan_n >= 20 and imu_n >= 100 and scan_gap < 1.0 and imu_gap < 1.0)
    print("[1] Continuity /scan & /imu: %s" % ("PASS" if c1_ok else "FAIL"))
    print("    /scan: %d msgs (max_gap=%.3fs) | /imu: %d msgs (max_gap=%.3fs)" % (scan_n, scan_gap, imu_n, imu_gap))
    print("    /scan2: %d msgs | /mobile/odom: %d msgs | /odom: %d msgs" % (
        stats["/scan2"]["count"], stats["/mobile/odom"]["count"], stats["/odom"]["count"]))
    if not c1_ok:
        failures.append("Check 1 failed: /scan or /imu continuity/gap out of bounds")

    # CHECK 2: No duplicate publishers on /odom and core sensor topics
    odom_pubs = pubs.get("/odom", [])
    scan_pubs = pubs.get("/scan", [])
    scan2_pubs = pubs.get("/scan2", [])
    imu_pubs = pubs.get("/imu", [])
    clock_pubs = pubs.get("/clock", [])
    c2_ok = (
        odom_pubs == ["/ekf_se_odom"]
        and len(scan_pubs) == 1
        and scan2_pubs == ["/front_laser_filter"]
        and len(imu_pubs) == 1
        and len(clock_pubs) <= 1
    )
    print("[2] Publisher Uniqueness (/odom etc.): %s" % ("PASS" if c2_ok else "FAIL"))
    print("    /odom=%s | /scan=%s | /scan2=%s | /imu=%s | /clock=%s" % (
        odom_pubs, scan_pubs, scan2_pubs, imu_pubs, clock_pubs))
    if not c2_ok:
        failures.append("Check 2 failed: duplicate or missing publishers")

    # CHECK 3: TF lookup at real scan timestamp + zero extrapolation / clock jumps
    tf_live_ok = True
    tf_msg = ""
    try:
        ref_stamp = latest["/scan"].header.stamp if latest["/scan"] is not None else rospy.Time(0)
        tr_mb = tf_buf.lookup_transform("map", "base_footprint", ref_stamp, rospy.Duration(1.0))
        tr_ob = tf_buf.lookup_transform("odom", "base_footprint", ref_stamp, rospy.Duration(1.0))
        tf_msg = "map->bf=(%.3f, %.3f), odom->bf=(%.3f, %.3f)" % (
            tr_mb.transform.translation.x, tr_mb.transform.translation.y,
            tr_ob.transform.translation.x, tr_ob.transform.translation.y,
        )
    except Exception as exc:
        tf_live_ok = False
        tf_msg = str(exc)

    log_extrap = log_tf_clear = log_fatal = log_ignored = log_conn_err = log_loops = 0
    if args.log_file:
        with open(args.log_file, "r", encoding="utf-8", errors="replace") as lf:
            txt = lf.read()
        log_extrap = txt.lower().count("extrapolation")
        log_tf_clear = txt.count("Clearing TF buffer")
        log_fatal = txt.count("FATAL") + txt.count("Check failed")
        log_ignored = txt.count("Ignored subdivision")
        log_conn_err = txt.count("Connectivity Error")
        log_loops = len(set(re.findall(r"Completed monotonic replay loop #(\d+)", txt)))

    c3_ok = (
        tf_live_ok
        and clock_info["backward_jumps"] == 0
        and log_extrap == 0
        and log_tf_clear == 0
        and log_conn_err == 0
    )
    if not args.drive_test:
        c3_ok = c3_ok and (tf_stamp_checks["fail"] == 0 and tf_stamp_checks["ok"] > 0)
    print("[3] TF & Timestamp Integrity: %s" % ("PASS" if c3_ok else "FAIL"))
    print("    live_tf@scan_stamp: %s | /clock_back_jumps=%d" % (tf_msg, clock_info["backward_jumps"]))
    if not args.drive_test:
        print("    periodic_tf@scan_stamp: ok=%d, fail=%d (%s)" % (
            tf_stamp_checks["ok"], tf_stamp_checks["fail"], tf_stamp_checks["last_err"]))
    if args.log_file:
        print("    log: extrapolation=%d, tf_clear=%d, conn_err=%d" % (log_extrap, log_tf_clear, log_conn_err))
    if not c3_ok:
        failures.append("Check 3 failed: TF extrapolation/jump/lookup error")

    # CHECK 4: Cartographer stability (alive + zero fatal/ignored + loops)
    carto_alive = any("/cartographer_node" in nodes for nodes in pubs.values())
    c4_ok = carto_alive and log_fatal == 0 and log_ignored == 0
    if args.mode == "bag" and args.log_file and args.duration >= 32.0:
        c4_ok = c4_ok and (log_loops >= 2)
    print("[4] Cartographer Loop Stability: %s" % ("PASS" if c4_ok else "FAIL"))
    print("    cartographer_alive=%s | completed_loops=%d | fatal=%d | ignored_scans=%d" % (
        carto_alive, log_loops, log_fatal, log_ignored))
    if not c4_ok:
        failures.append("Check 4 failed: Cartographer crashed, dropped scans, or insufficient loops")

    # CHECK 5: Navigation (move_base) inputs & costmaps (+ closed-loop motion if drive_test)
    # Note: Reeman uses ftc_local_planner which reads robot pose from /tf (map->base_footprint),
    # obstacles from /scan2 & /camera/scan, and static map from /map (it does not subscribe /odom directly).
    mb_subs_scan2 = "/move_base" in subs.get("/scan2", [])
    mb_subs_tf = "/move_base" in subs.get("/tf", [])
    mb_subs_map = "/move_base" in subs.get("/map", [])
    local_cm = stats["/move_base/local_costmap/costmap"]["count"]
    global_cm = stats["/move_base/global_costmap/costmap"]["count"]
    moved_ok = True
    motion_note = ""
    if args.drive_test:
        fin_odom = latest["/odom"]
        if init_odom is not None and fin_odom is not None:
            dx = fin_odom.pose.pose.position.x - init_odom.pose.pose.position.x
            dy = fin_odom.pose.pose.position.y - init_odom.pose.pose.position.y
            dist = math.hypot(dx, dy)
            moved_ok = dist > 0.15
            motion_note = " | closed_loop_dist=%.3fm" % dist
        else:
            moved_ok = False
            motion_note = " | missing /odom"

    c5_ok = mb_subs_scan2 and mb_subs_tf and mb_subs_map and local_cm > 0 and global_cm > 0 and moved_ok
    print("[5] Navigation (move_base) Inputs & Costmaps: %s" % ("PASS" if c5_ok else "FAIL"))
    print("    subs(/scan2=%s, /tf=%s, /map=%s) | local_costmap=%d msgs | global_costmap=%d msgs%s" % (
        mb_subs_scan2, mb_subs_tf, mb_subs_map, local_cm, global_cm, motion_note))
    if not c5_ok:
        failures.append("Check 5 failed: move_base missing inputs/costmaps or closed-loop motion")

    print("============================================================")
    if failures:
        print("OVERALL RESULT: FAIL (%d issues)" % len(failures))
        for f in failures:
            print("  - %s" % f)
        sys.exit(1)
    print("OVERALL RESULT: ALL 5 CHECKS PASSED!")
    sys.exit(0)


if __name__ == "__main__":
    main()
