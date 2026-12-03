#!/usr/bin/env bash
# Runs the board (Node) and the MCP server (Python) in one container.
# If either stops, the other is stopped too and the container exits, so
# Docker's restart policy brings both back together.
set -u
node /app/server.js &
app=$!
milaclone-mcp &
mcp=$!
trap 'kill -TERM "$app" "$mcp" 2>/dev/null' TERM INT
wait -n "$app" "$mcp"
code=$?
kill -TERM "$app" "$mcp" 2>/dev/null
wait
exit "$code"
