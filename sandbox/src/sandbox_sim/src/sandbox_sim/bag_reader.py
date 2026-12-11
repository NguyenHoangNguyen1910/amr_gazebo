from contextlib import contextmanager
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory

import rosbag
import roslib.message
import rospy

from sandbox_sim.replay_messages import message_stamp


@contextmanager
def open_recording(path):
    try:
        bag = rosbag.Bag(path, "r")
    except rosbag.ROSBagUnindexedException:
        # Reindex needs write access. Repair a temporary copy and keep the input intact.
        with TemporaryDirectory(prefix="amr-bag-") as directory:
            recovered = str(Path(directory) / "recovered.bag")
            copyfile(path, recovered)
            with rosbag.Bag(recovered, "a", allow_unindexed=True) as copy:
                for _ in copy.reindex():
                    pass
            with rosbag.Bag(recovered, "r") as bag:
                yield bag
    else:
        with bag:
            yield bag


def load_bag_messages(path, topics):
    """Read selected ROS1 messages without mutating the recording on disk."""
    types = {}
    records = []
    with open_recording(path) as bag:
        available = set(bag.get_type_and_topic_info().topics)
        for topic, raw, stamp in bag.read_messages(topics=topics or None, raw=True):
            message_type, data, _, position, _ = raw
            if message_type not in types:
                types[message_type] = roslib.message.get_message_class(message_type)
                if types[message_type] is None:
                    rospy.logwarn("Cannot resolve ROS message class '%s'; skipping messages of this type", message_type)
            cls = types[message_type]
            if cls is None:
                continue
            message = cls()
            message.deserialize(data)
            bag_time = stamp.secs + stamp.nsecs * 1e-9
            records.append((bag_time, position, message_stamp(message), topic, message_type, message))
    # Retain recording order at equal timestamps, including float rounding ties.
    records.sort(key=lambda record: (record[0], record[1]))
    return [(stamp, header, topic, kind, msg) for stamp, _, header, topic, kind, msg in records], available, types
