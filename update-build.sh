#!/usr/bin/env bash
# Reads the game repo and writes build.json for the page, then publishes it.
#
# Run it by hand after a game change:
#     site/update-build.sh --push
#
# The game repo also calls it from .git/hooks/post-commit, so a commit is
# enough and the page is never out of date.
set -euo pipefail

SITE="$(cd "$(dirname "$0")" && pwd)"
GAME="$(cd "$SITE/.." && pwd)"
PUSH="no"
[ "${1:-}" = "--push" ] && PUSH="yes"

python3 - "$GAME" "$SITE/neondash/build.json" <<'PY'
import datetime
import json
import pathlib
import re
import subprocess
import sys

game = pathlib.Path(sys.argv[1])
out = pathlib.Path(sys.argv[2])


def read(rel):
    return (game / rel).read_text(encoding="utf-8")


def number(text, name, default=None):
    match = re.search(rf"\b{name}\s*=\s*(\d+)", text)
    return int(match.group(1)) if match else default


version = read("src/shared/Version.luau")
config = read("src/shared/Config.luau")

major = number(version, "MAJOR", 0)
minor = number(version, "MINOR", 0)
menu = number(version, "MENU", 0)
place = number(version, "PLACE", 0)

layouts = number(config, "LayoutPeriod", 3600)
if layouts % 3600 == 0:
    layout = f"{layouts // 3600} hr"
elif layouts % 60 == 0:
    layout = f"{layouts // 60} min"
else:
    layout = f"{layouts} s"

lane_block = re.search(r"LaneOffsets\s*=\s*\{([^}]*)\}", config)
lanes = len(re.findall(r"-?\d+", lane_block.group(1))) if lane_block else 5

race_block = re.search(r"Race\s*=\s*\{(.*?)\n\t\}", config, re.S)
pads = number(race_block.group(1), "Pads", 7) if race_block else 7

modules = len(list((game / "src").rglob("*.luau")))
harnesses = len(
    [p for p in (game / "tests").glob("*.luau") if p.name != "RaceSources.luau"]
)


def git(*args):
    return subprocess.run(
        ["git", "-C", str(game), *args], capture_output=True, text=True, check=False
    ).stdout.strip()


subject = git("log", "-1", "--pretty=%s")
when = git("log", "-1", "--pretty=%cs")

data = {
    "version": f"v{major}.{minor}.{menu}.{place}",
    "menu": menu,
    "place": place,
    "published": place,
    "modules": modules,
    "harnesses": harnesses,
    "lanes": lanes,
    "pads": pads,
    "speed": number(config, "RunSpeed", 34),
    "layout": layout,
    "commit": subject,
    "commitDate": when,
    "generated": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d"),
}

out.write_text(json.dumps(data, indent=1) + "\n", encoding="utf-8")
print(f"{out.name}: {data['version']} · {modules} modules · {harnesses} checks · {subject[:48]}")
PY

cd "$SITE"
git add neondash/build.json
if ! git diff --cached --quiet; then
  git -c user.name="MR SJS" -c user.email="ayemysavage@users.noreply.github.com" \
    commit -q -m "Refresh the build facts from the game repo"
  if [ "$PUSH" = "yes" ]; then
    git push -q origin main
  fi
fi
