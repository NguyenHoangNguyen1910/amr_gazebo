#!/usr/bin/env python3
"""Replay a ROS1 recording with a monotonic simulation clock."""
import os
import sys
import time

import rosbag
import rospy

from sandbox_sim.bag_reader import load_bag_messages
from sandbox_sim.config import load_config
from sandbox_sim.replay_messages import restamp_message
from sandbox_sim.replay_timing import MonotonicClockPublisher, build_timeline


def _parse_csv_set(val):
    if not val:
        return set()
    if isinstance(val, str):
        return {x.strip() for x in val.split(",") if x.strip()}
    return {str(x).strip() for x in val if str(x).strip()}


def main():
    rospy.init_node("sandbox_bag_replay")

    bag_file = str(rospy.get_param("~bag_file", "")).strip()
    if not bag_file:
        rospy.logfatal("Missing required parameter '~bag_file'. Pass bag_file:=/path/to/file.bag")
        sys.exit(2)
    if not os.path.isfile(bag_file):
        rospy.logfatal("Bag file does not exist: %s", bag_file)
        sys.exit(2)

    defaults = load_config("bag.yaml")
    rate = float(rospy.get_param("~rate", defaults["rate"]))
    loop = bool(rospy.get_param("~loop", defaults["loop"]))
    allowed_topics = _parse_csv_set(rospy.get_param("~topics", defaults["topics"]))
    tf_allow_frames = _parse_csv_set(rospy.get_param("~tf_allow_frames", defaults["tf_allow_frames"]))
    if rate <= 0.0:
        rate = 1.0

    print("[sandbox_bag_replay] Loading %s (topics=%s, rate=%.2f, loop=%s)" %
          (bag_file, sorted(allowed_topics) if allowed_topics else ["ALL"], rate, loop), flush=True)

    try:
        records, available_topics, cls_cache = load_bag_messages(bag_file, allowed_topics)
    except (OSError, rosbag.ROSBagException) as exc:
        rospy.logfatal("Cannot read bag %s: %s", bag_file, exc)
        sys.exit(1)
    missing_requested = sorted(allowed_topics - available_topics) if allowed_topics else []
    if missing_requested:
        print("[sandbox_bag_replay] Note: requested topic(s) not present in bag (skipped): %s" %
              missing_requested, flush=True)
    if not records:
        rospy.logfatal("No matching messages found in %s. Available topics: %s",
                       bag_file, sorted(available_topics))
        sys.exit(1)

    publishers = {}
    replayed_types = {}
    for _, _, topic, mtype, _ in records:
        if topic not in publishers:
            latch = (topic == "/tf_static")
            publishers[topic] = rospy.Publisher(topic, cls_cache[mtype], queue_size=50, latch=latch)
            replayed_types[topic] = mtype

    bag_t0, bag_duration, loop_stride, rel_records = build_timeline(records)
    clock_pub = MonotonicClockPublisher(start_sim_sec=bag_t0, rate=rate, hz=defaults["clock_hz"])
    clock_pub.start()

    time.sleep(0.35)
    print("[sandbox_bag_replay] Started monotonic /clock replay: %d msgs, duration=%.3fs, topics=%s" %
          (len(rel_records), bag_duration, replayed_types), flush=True)

    last_topic_stamp = {}
    loop_idx = 0

    try:
        while not rospy.is_shutdown():
            loop_base_sim = bag_t0 + loop_idx * loop_stride + 0.35 * rate
            loop_idx += 1

            for bag_off, hdr_off, topic, msg in rel_records:
                if rospy.is_shutdown():
                    return

                target_sim = loop_base_sim + bag_off
                while not rospy.is_shutdown():
                    cur_sim = clock_pub.current_sim_time()
                    wait_wall = (target_sim - cur_sim) / rate
                    if wait_wall <= 0.0:
                        break
                    time.sleep(min(wait_wall, 0.02))
                if rospy.is_shutdown():
                    return

                stamp_sec = loop_base_sim + hdr_off
                prev = last_topic_stamp.get(topic)
                if prev is not None and stamp_sec <= prev:
                    stamp_sec = prev + 1e-4
                last_topic_stamp[topic] = stamp_sec

                clock_pub.publish_at_least(stamp_sec)
                out_msg = restamp_message(msg, rospy.Time.from_sec(stamp_sec), tf_allow_frames)
                if out_msg is not None:
                    publishers[topic].publish(out_msg)

            print("[sandbox_bag_replay] Completed monotonic replay loop #%d (sim_time=%.3f)" %
                  (loop_idx, clock_pub.current_sim_time()), flush=True)
            if not loop:
                break
    finally:
        clock_pub.stop()


if __name__ == "__main__":
    main()
