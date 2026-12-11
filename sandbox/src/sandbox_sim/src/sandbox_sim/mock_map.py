"""Load a ROS PGM map and ray cast in the map or built-in room."""
import os

import yaml


ROOM_SEGMENTS = [
    (-6.0, -5.0,  6.0, -5.0),
    ( 6.0, -5.0,  6.0,  5.0),
    ( 6.0,  5.0, -6.0,  5.0),
    (-6.0,  5.0, -6.0, -5.0),
    ( 2.0, -0.5,  2.0,  3.5),
    (-2.9,  1.6, -2.1,  1.6),
    (-2.1,  1.6, -2.1,  2.4),
    (-2.1,  2.4, -2.9,  2.4),
    (-2.9,  2.4, -2.9,  1.6),
    ( 2.5, -2.8,  4.5, -2.8),
    ( 4.5, -2.8,  4.5, -2.2),
    ( 4.5, -2.2,  2.5, -2.2),
    ( 2.5, -2.2,  2.5, -2.8),
]


def ray_segment_intersection(ox, oy, dx, dy, x1, y1, x2, y2):
    sx = x2 - x1
    sy = y2 - y1
    denom = dx * sy - dy * sx
    if abs(denom) < 1e-9:
        return None
    qpx = x1 - ox
    qpy = y1 - oy
    t = (qpx * sy - qpy * sx) / denom
    u = (qpx * dy - qpy * dx) / denom
    if t >= 0.0 and 0.0 <= u <= 1.0:
        return t
    return None


class PgmGridMap:
    """Pure-Python ROS map_server YAML + PGM (P5/P2) loader with grid raycasting."""

    def __init__(self, yaml_path):
        with open(yaml_path, "r", encoding="utf-8") as f:
            meta = yaml.safe_load(f)
        img_rel = meta["image"]
        img_path = img_rel if os.path.isabs(img_rel) else os.path.join(os.path.dirname(yaml_path), img_rel)
        self.resolution = float(meta["resolution"])
        self.origin_x = float(meta["origin"][0])
        self.origin_y = float(meta["origin"][1])
        occ_thresh = float(meta.get("occupied_thresh", 0.65))
        negate = int(meta.get("negate", 0))

        with open(img_path, "rb") as f:
            magic = f.readline().strip()
            if magic not in (b"P5", b"P2"):
                raise ValueError("Unsupported PGM format: %s" % magic)
            tokens = []
            while len(tokens) < 3:
                line = f.readline()
                if not line:
                    break
                line = line.split(b"#", 1)[0].strip()
                if line:
                    tokens.extend(line.split())
            self.width = int(tokens[0])
            self.height = int(tokens[1])
            maxval = int(tokens[2])
            if magic == b"P5":
                pixels = f.read(self.width * self.height)
            else:
                pixels = [int(x) for x in f.read().split()]

        self.occupied = bytearray(self.width * self.height)
        for img_y in range(self.height):
            map_y = self.height - 1 - img_y
            src_row = img_y * self.width
            dst_row = map_y * self.width
            for x in range(self.width):
                p = pixels[src_row + x] / float(maxval)
                occ = p if negate else (1.0 - p)
                if occ >= occ_thresh:
                    self.occupied[dst_row + x] = 1

    def raycast(self, ox, oy, dx, dy, rmin, rmax):
        step = self.resolution * 0.75
        d = rmin
        w, h = self.width, self.height
        res = self.resolution
        ox0, oy0 = self.origin_x, self.origin_y
        occ = self.occupied
        while d < rmax:
            wx = ox + d * dx
            wy = oy + d * dy
            mx = int((wx - ox0) / res)
            my = int((wy - oy0) / res)
            if mx < 0 or mx >= w or my < 0 or my >= h:
                return rmax
            if occ[my * w + mx]:
                return d
            d += step
        return rmax


def raycast(grid, ox, oy, dx, dy, minimum, maximum):
    if grid is not None:
        return grid.raycast(ox, oy, dx, dy, minimum, maximum)
    best = maximum
    for x1, y1, x2, y2 in ROOM_SEGMENTS:
        distance = ray_segment_intersection(ox, oy, dx, dy, x1, y1, x2, y2)
        if distance is not None and minimum <= distance < best:
            best = distance
    return best
