from pathlib import Path

import rospkg
import yaml


def load_config(filename):
    package = Path(rospkg.RosPack().get_path("sandbox_sim"))
    with (package / "config" / filename).open(encoding="utf-8") as stream:
        return yaml.safe_load(stream)
