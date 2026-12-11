import threading
import time

import rospy
from rosgraph_msgs.msg import Clock


class MonotonicClockPublisher:
    """Publishes strictly non-decreasing /clock driven by time.monotonic()."""

    def __init__(self, start_sim_sec, rate=1.0, hz=100.0):
        self.pub = rospy.Publisher("/clock", Clock, queue_size=10)
        self.start_sim_sec = float(start_sim_sec)
        self.start_mono = time.monotonic()
        self.rate = float(rate)
        self.period = 1.0 / max(10.0, float(hz))
        self._lock = threading.Lock()
        self._last_clock = self.start_sim_sec
        self._stop = threading.Event()
        self._thread = threading.Thread(target=self._run, daemon=True)

    def current_sim_time(self):
        return self.start_sim_sec + (time.monotonic() - self.start_mono) * self.rate

    def publish_at_least(self, t_sec):
        with self._lock:
            now_sim = max(self.current_sim_time(), t_sec, self._last_clock)
            self._last_clock = now_sim
            c = Clock()
            c.clock = rospy.Time.from_sec(now_sim)
            self.pub.publish(c)
            return now_sim

    def start(self):
        self._thread.start()

    def stop(self):
        self._stop.set()
        self._thread.join(timeout=1.0)

    def _run(self):
        while not self._stop.is_set() and not rospy.is_shutdown():
            self.publish_at_least(self.current_sim_time())
            time.sleep(self.period)


def build_timeline(records):
    bag_t0 = records[0][0]
    bag_t_end = records[-1][0]
    bag_duration = max(0.05, bag_t_end - bag_t0)

    min_hdr_off = min(
        ((orig - bag_t0) if orig is not None else (bt - bag_t0))
        for bt, orig, _, _, _ in records
    )
    rel_records = []
    for bag_t, orig_stamp, topic, _, msg in records:
        bag_off = bag_t - bag_t0
        hdr_off = (orig_stamp - bag_t0) if orig_stamp is not None else bag_off
        rel_records.append((bag_off, hdr_off - min_hdr_off, topic, msg))

    max_hdr_span = max(r[1] for r in rel_records)
    loop_stride = max(bag_duration, max_hdr_span) + 0.05

    return bag_t0, bag_duration, loop_stride, rel_records
