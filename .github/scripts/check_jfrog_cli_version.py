"""Require the same jfrog-cli version in all tracked mise configurations."""

import subprocess
import sys
import tomllib
from pathlib import Path


def main():
    paths = subprocess.check_output(
        ["git", "ls-files", "-z", "--", "mise.toml", "**/mise.toml", "mise.local.toml", "**/mise.local.toml"]
    ).decode().split("\0")
    pins = {}
    for name in filter(None, paths):
        with Path(name).open("rb") as config:
            version = tomllib.load(config).get("tools", {}).get("jfrog-cli")
        if version is not None:
            pins[name] = version

    if not pins:
        print("No jfrog-cli pins found.", file=sys.stderr)
        return 1
    if any(version != next(iter(pins.values())) for version in pins.values()):
        print("jfrog-cli versions must match:", file=sys.stderr)
        for name, version in pins.items():
            print(f"  {name}: {version}", file=sys.stderr)
        return 1
    print(f"All {len(pins)} jfrog-cli pins match.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
