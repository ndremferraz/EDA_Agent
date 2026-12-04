#!/usr/bin/env bash
# Build the hosted-UI container image.
#   deploy/build.sh [image-name]        (default: eda-agent)
# Needs KiCAD_benchmark cloned next to this repo. Only the project-local libraries
# the tasks copy into each run (data/*/OUTPUT) go into the image, not the reference
# netlists. Uses docker if available, otherwise podman.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
IMAGE="${1:-eda-agent}"
BENCH="../KiCAD_benchmark"
[[ -d "$BENCH/data" ]] || { echo "KiCAD_benchmark not found at $BENCH" >&2; exit 1; }

rm -rf deploy/benchmark
python3 - "$BENCH" deploy/benchmark <<'PY'
import json, shutil, sys
from pathlib import Path
bench, out = Path(sys.argv[1]), Path(sys.argv[2])
(out / "data").mkdir(parents=True)
for line in open("eval/tasks.jsonl"):
    t = json.loads(line)
    if t.get("type") != "build":
        continue
    rel = Path(t["instructions"]).parent / "OUTPUT"
    if (bench / rel).is_dir():
        # 3D models are not needed for schematics; leave them out to keep the image small.
        shutil.copytree(bench / rel, out / rel, dirs_exist_ok=True,
                        ignore=shutil.ignore_patterns("*.step", "*.STEP", "*.stp", "*.wrl", ".gitkeep"))
print("staged", sum(1 for _ in out.rglob("*") if _.is_file()), "benchmark library files")
PY

[[ "${STAGE_ONLY:-}" == 1 ]] && exit 0
ENGINE="$(command -v docker || command -v podman)"
"$ENGINE" build -t "$IMAGE" .
echo "Built $IMAGE. Test it with:  $ENGINE run --rm -p 8080:8080 $IMAGE"
