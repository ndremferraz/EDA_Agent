#!/bin/sh
# Start a virtual X display for KiCad's wx toolkit (nothing is shown), then the UI.
Xvfb :99 -screen 0 1280x1024x24 -nolisten tcp >/dev/null 2>&1 &
export DISPLAY=:99
exec python ui/server.py "$@"
