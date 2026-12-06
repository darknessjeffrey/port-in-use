#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# port-in-use
# Problem: you start a program and get "address already in use" because
# some other process is holding the port, and you do not know which one.
# This script finds the process using a port and asks before killing it.
#
# Usage:
#   ./port-killer.sh <port>
#   ./port-killer.sh 3000
#
# Requires: ss (iproute2) and sudo to see other users' processes.

set -euo pipefail

PORT="${1:-}"

if [ -z "$PORT" ]; then
    echo "Usage: $0 <port>"
    echo "Example: $0 3000"
    exit 1
fi

echo "== What is using port $PORT? =="
sudo ss -ltnp "sport = :$PORT" 2>/dev/null || true

PID=$(sudo ss -ltnpH "sport = :$PORT" 2>/dev/null | sed -n 's/.*pid=\([0-9]*\).*/\1/p' | head -n 1)

if [ -z "$PID" ]; then
    echo "Port $PORT is free. Nothing is listening on it."
    exit 0
fi

echo
ps -p "$PID" -o pid,user,cmd= || true

echo
read -r -p "Kill process $PID? [y/N] " answer
if [[ "$answer" =~ ^[Yy]$ ]]; then
    sudo kill "$PID"
    echo "Process $PID killed. Port $PORT should be free now."
else
    echo "Cancelled. Process $PID is still running."
fi
