"""Translate public versions and Play build numbers for release tools."""
import re
import sys

# Preserve historical tag identities. The last 1.1 release consumed code 138.
# A new series starts at patch zero and keeps its base for all future retries.
SERIES_BASE = {"1.2": 139}


def build_number(version: str) -> int:
    match = re.fullmatch(r"([0-9]+\.[0-9]+)\.(0|[1-9][0-9]*)", version)
    if not match:
        raise ValueError("version must be X.Y.Z")
    series, patch = match.groups()
    code = SERIES_BASE.get(series, 0) + int(patch)
    if code < 1:
        raise ValueError(f"no positive build number for {version}")
    return code


def version_name(series: str, code: int) -> str:
    version = f"{series}.{code - SERIES_BASE.get(series, 0)}"
    if build_number(version) != code:
        raise ValueError(f"invalid build number {code} for {series}")
    return version


if __name__ == "__main__":
    try:
        if len(sys.argv) == 2:
            print(build_number(sys.argv[1]))
        elif len(sys.argv) == 3 and sys.argv[1] == "--first":
            print(SERIES_BASE.get(sys.argv[2], 1))
        elif len(sys.argv) == 3:
            print(version_name(sys.argv[1], int(sys.argv[2])))
        else:
            sys.exit("usage: release_version.py X.Y.Z | X.Y BUILD | --first X.Y")
    except ValueError as error:
        sys.exit(str(error))
