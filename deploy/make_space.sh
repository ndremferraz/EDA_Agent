#!/usr/bin/env bash
# Assemble a Hugging Face Space (Docker SDK) folder for the hosted UI.
#   deploy/make_space.sh [target-dir]     (default: ../EDA_Agent_space)
# Then push that folder to your Space's git repo (see deploy/HOSTING.md).
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
OUT="${1:-../EDA_Agent_space}"

STAGE_ONLY=1 deploy/build.sh            # refresh deploy/benchmark

mkdir -p "$OUT"
# Keep the Space's .git; replace everything else.
find "$OUT" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
mkdir -p "$OUT/eval" "$OUT/ui" "$OUT/deploy"
cp Dockerfile .dockerignore requirements.txt agent.py tools.py "$OUT/"
cp eval/tasks.py eval/tasks.jsonl "$OUT/eval/"
cp ui/server.py ui/index.html "$OUT/ui/"
cp deploy/entrypoint.sh "$OUT/deploy/"
cp -r deploy/benchmark "$OUT/deploy/benchmark"

cat > "$OUT/README.md" <<'MD'
---
title: KiCad EDA Agent
emoji: ⚡
colorFrom: blue
colorTo: indigo
sdk: docker
app_port: 8080
pinned: false
---

# KiCad EDA Agent

An LLM agent that draws KiCad schematics from plain-English requests, using KiCad 10
through an MCP server. Type a circuit request (or pick a benchmark task), choose an
approach (default, ReAct, Plan-and-Replan), and watch the agent build the schematic live.

**You need your own OpenAI API key.** Enter it under *API key* in the sidebar. It is
kept in your browser, sent only when you start a run, and never stored on the server.
Runs are billed to your OpenAI account (a run typically uses 0.4–0.8M tokens).

Each visitor only sees their own runs. Runs are not kept when the Space restarts,
so download the files you want to keep.
MD
echo "Space folder ready: $OUT"
