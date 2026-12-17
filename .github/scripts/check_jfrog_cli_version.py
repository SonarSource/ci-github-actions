"""Require the same jfrog-cli version in all tracked mise configurations."""

import re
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
        content = Path(name).read_text(encoding="utf-8")
        version = tomllib.loads(content).get("tools", {}).get("jfrog-cli")
        if version is not None:
            sections = re.findall(r"(?:^|\n)\[tools\][^\[]*", content)
            matches = [
                match
                for section in sections
                for match in re.findall(
                    r"(?:^|\n)[ \t]*jfrog-cli[ \t]*=[ \t]*[\"'](\d+\.\d+\.\d+)[\"']",
                    section,
                )
            ]
            if not isinstance(version, str) or matches != [version]:
                print(
                    f"{name}: use jfrog-cli = \"X.Y.Z\" in [tools] so Renovate can update it.",
                    file=sys.stderr,
                )
                return 1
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
