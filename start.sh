#!/bin/sh
set -eu

export DISPLAY=:99

Xvfb "$DISPLAY" -screen 0 1024x768x24 -nolisten tcp &
sleep 1

fluxbox >/tmp/fluxbox.log 2>&1 &
x11vnc -display "$DISPLAY" -forever -shared -nopw -rfbport 5900 >/tmp/x11vnc.log 2>&1 &
websockify --web=/usr/share/novnc 0.0.0.0:6080 localhost:5900 >/tmp/novnc.log 2>&1 &

exec python gui-tkinter.py
