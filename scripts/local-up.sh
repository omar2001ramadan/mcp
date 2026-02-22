#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

LOCAL_OPEN_BROWSER="${LOCAL_OPEN_BROWSER:-1}"

is_port_open() {
  local port="$1"
  lsof -nP -iTCP:"${port}" -sTCP:LISTEN >/dev/null 2>&1
}

if is_port_open 3000; then
  echo "Port 3000 is already in use."
  echo "Run 'npm run local:down' first, then retry."
  exit 1
fi

export MCP_URL="${MCP_URL:-http://localhost:3000}"
export NODE_ENV=development
export MAPLE_ENABLE_JUDGE_UI=true
export MAPLE_ENABLE_DEMO_ROUTES=true
export MAPLE_ALLOW_NO_AUTH=true
export MAPLE_LOCK_BRIDGE_TARGET=false

echo "Starting Maple locally..."
echo "  URL:      http://localhost:3000"
echo "  Judge:    http://localhost:3000/judge"
echo "  Inspector:http://localhost:3000/inspector"
echo ""
echo "Authentication:"
echo "  disabled"
echo ""

if [ "${LOCAL_OPEN_BROWSER}" = "1" ]; then
  (
    sleep 2
    if command -v open >/dev/null 2>&1; then
      open "http://localhost:3000/judge"
    fi
  ) &
fi

npm run dev
