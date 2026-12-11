import copy


def message_stamp(msg):
    """Return original header timestamp in seconds if present, else None."""
    if hasattr(msg, "header") and hasattr(msg.header, "stamp"):
        sec = msg.header.stamp.to_sec()
        return sec if sec > 1.0 else None
    if hasattr(msg, "transforms") and msg.transforms:
        sec = msg.transforms[0].header.stamp.to_sec()
        return sec if sec > 1.0 else None
    return None


def restamp_message(msg, stamp_ros, tf_allow_frames):
    """Update header timestamp(s) monotonically; return None if TF filtered empty."""
    if hasattr(msg, "header") and hasattr(msg.header, "stamp"):
        msg.header.stamp = stamp_ros
        return msg
    if hasattr(msg, "transforms"):
        if tf_allow_frames:
            kept = [copy.deepcopy(tr) for tr in msg.transforms if tr.child_frame_id in tf_allow_frames]
            if not kept:
                return None
            out = type(msg)()
            for tr in kept:
                tr.header.stamp = stamp_ros
            out.transforms = kept
            return out
        for tr in msg.transforms:
            tr.header.stamp = stamp_ros
        return msg
    return msg
