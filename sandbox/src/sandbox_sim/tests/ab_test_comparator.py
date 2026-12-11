#!/usr/bin/env python3
"""
A/B Test Comparator for Reverse-Engineered ROS Modules (.so).
Placed in reeman_ws/install/lib/sandbox_sim/ alongside original .so libraries.

Usage:
  1. Record baseline using original .so:
     rosrun sandbox_sim ab_test_comparator.py record --duration 20 --out /tmp/baseline_odom.json
  2. Swap in reversed .so and compare:
     rosrun sandbox_sim ab_test_comparator.py compare --baseline /tmp/baseline_odom.json --duration 20
"""

import argparse
import json
import math
import sys
import rospy
from nav_msgs.msg import Odometry


def quat_to_yaw(q):
    siny = 2.0 * (q.w * q.z + q.x * q.y)
    cosy = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
    return math.atan2(siny, cosy)


def collect_samples(topic, duration):
    samples = []
    start = rospy.Time.now()

    def cb(msg):
        t = (rospy.Time.now() - start).to_sec()
        samples.append({
            "t": round(t, 4),
            "x": msg.pose.pose.position.x,
            "y": msg.pose.pose.position.y,
            "yaw": quat_to_yaw(msg.pose.pose.orientation),
            "vx": msg.twist.twist.linear.x,
            "wz": msg.twist.twist.angular.z,
        })

    sub = rospy.Subscriber(topic, Odometry, cb, queue_size=50)
    rospy.loginfo("Collecting %s for %.1fs...", topic, duration)
    rate = rospy.Rate(20)
    while not rospy.is_shutdown() and (rospy.Time.now() - start).to_sec() < duration:
        rate.sleep()
    sub.unregister()
    return samples


def compare_trajectories(base, test, pos_tol=0.05, yaw_tol=0.05):
    if not base or not test:
        print("FAIL: Empty trajectory (baseline=%d, test=%d)" % (len(base), len(test)))
        return 1

    n = min(len(base), len(test))
    sq_pos = 0.0
    sq_yaw = 0.0
    for i in range(n):
        dx = test[i]["x"] - base[i]["x"]
        dy = test[i]["y"] - base[i]["y"]
        dyaw = math.atan2(math.sin(test[i]["yaw"] - base[i]["yaw"]),
                          math.cos(test[i]["yaw"] - base[i]["yaw"]))
        sq_pos += dx * dx + dy * dy
        sq_yaw += dyaw * dyaw

    rmse_pos = math.sqrt(sq_pos / n)
    rmse_yaw = math.sqrt(sq_yaw / n)
    passed = (rmse_pos <= pos_tol) and (rmse_yaw <= yaw_tol)
    status = "PASS" if passed else "FAIL"
    print("[%s] Samples=%d | Position RMSE=%.4f m (tol=%.3f) | Yaw RMSE=%.4f rad (tol=%.3f)"
          % (status, n, rmse_pos, pos_tol, rmse_yaw, yaw_tol))
    return 0 if passed else 1


def main():
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_rec = sub.add_parser("record")
    p_rec.add_argument("--topic", default="/odom")
    p_rec.add_argument("--duration", type=float, default=15.0)
    p_rec.add_argument("--out", default="/tmp/baseline_odom.json")

    p_cmp = sub.add_parser("compare")
    p_cmp.add_argument("--topic", default="/odom")
    p_cmp.add_argument("--duration", type=float, default=15.0)
    p_cmp.add_argument("--baseline", required=True)
    p_cmp.add_argument("--pos-tol", type=float, default=0.05)
    p_cmp.add_argument("--yaw-tol", type=float, default=0.05)

    args = parser.parse_args(rospy.myargv(argv=sys.argv)[1:])
    rospy.init_node("ab_test_comparator", anonymous=True)

    if args.cmd == "record":
        samples = collect_samples(args.topic, args.duration)
        with open(args.out, "w", encoding="utf-8") as f:
            json.dump(samples, f, indent=2)
        print("Saved %d samples to %s" % (len(samples), args.out))
    elif args.cmd == "compare":
        with open(args.baseline, "r", encoding="utf-8") as f:
            base = json.load(f)
        test = collect_samples(args.topic, args.duration)
        sys.exit(compare_trajectories(base, test, args.pos_tol, args.yaw_tol))


if __name__ == "__main__":
    main()
