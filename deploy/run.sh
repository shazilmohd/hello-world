#!/usr/bin/env bash
set -euo pipefail

# Simple deploy script that stops a previously started instance (if any)
# and starts the new JAR in background, logging to `hello-world.log`.

JAR=target/hello-world-1.0-SNAPSHOT.jar
PID_FILE=./hello-world.pid
LOG_FILE=./hello-world.log

if [ ! -f "$JAR" ]; then
  echo "Error: jar not found at $JAR"
  exit 1
fi

if [ -f "$PID_FILE" ]; then
  OLD_PID=$(cat "$PID_FILE")
  if kill -0 "$OLD_PID" 2>/dev/null; then
    echo "Stopping existing process $OLD_PID"
    kill "$OLD_PID" || true
    sleep 1
  fi
fi

echo "Starting $JAR"
nohup java -jar "$JAR" > "$LOG_FILE" 2>&1 &
echo $! > "$PID_FILE"
echo "Started pid $(cat $PID_FILE), logs: $LOG_FILE"
