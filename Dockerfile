# KiCad EDA agent web UI, packaged for hosting.
#
# Build with deploy/build.sh (it stages the benchmark libraries the tasks need).
# Runs in public mode: every visitor supplies their own OpenAI key in the browser.

# ---- KiCad MCP server (Node) -------------------------------------------------
FROM node:22-bookworm-slim AS mcp
ARG MCP_REF=1d204fe
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /build
RUN git clone https://github.com/mixelpixx/KiCAD-MCP-Server.git . \
    && git checkout "$MCP_REF" \
    && npm ci \
    && npm run build \
    && npm prune --omit=dev \
    && rm -rf .git

# ---- Runtime: KiCad 10 + Python + Node ---------------------------------------
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

# KiCad 10 from the official PPA. Symbols and footprints are needed by the agent;
# the multi-GB 3D model package is not, so recommends are skipped.
RUN apt-get update \
    && apt-get install -y --no-install-recommends software-properties-common gpg-agent ca-certificates \
    && add-apt-repository -y ppa:kicad/kicad-10.0-releases \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        kicad kicad-symbols kicad-footprints \
        python3 python3-venv python3-pip \
        xvfb tini fonts-dejavu-core \
    && apt-get purge -y software-properties-common \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/*

COPY --from=mcp /usr/local/bin/node /usr/local/bin/node

# The venv sees the system site-packages so KiCad's pcbnew module is importable.
RUN python3 -m venv --system-site-packages /opt/venv
ENV PATH=/opt/venv/bin:$PATH \
    KICAD_PYTHON=/opt/venv/bin/python \
    PYTHONPATH=/usr/lib/python3/dist-packages

WORKDIR /srv/EDA_Agent
COPY --from=mcp /build ./KiCAD-MCP-Server
COPY requirements.txt ./
RUN pip install -r requirements.txt -r KiCAD-MCP-Server/requirements.txt \
        starlette uvicorn sse-starlette

COPY agent.py tools.py ./
COPY eval/tasks.py eval/tasks.jsonl ./eval/
COPY ui/server.py ui/index.html ./ui/
COPY deploy/entrypoint.sh /usr/local/bin/entrypoint.sh
# Project-local libraries the benchmark tasks copy into each run (no reference answers).
COPY deploy/benchmark /srv/KiCAD_benchmark

# Hugging Face Spaces run containers as uid 1000; Ubuntu's image already has a
# user with that id, so replace it with ours.
RUN (userdel --remove ubuntu 2>/dev/null || true) \
    && useradd --create-home --uid 1000 agent \
    && mkdir -p ui/runs eval/output \
    && chown -R agent:agent ui/runs eval/output
USER agent

ENV EDA_PUBLIC=1 \
    HOST=0.0.0.0 \
    PORT=8080 \
    EDA_MAX_CONCURRENT_RUNS=3
EXPOSE 8080

# tini reaps the KiCad/Node child processes each run starts.
ENTRYPOINT ["tini", "--", "/usr/local/bin/entrypoint.sh"]
