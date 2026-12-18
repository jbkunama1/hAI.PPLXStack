#!/bin/sh
set -e

# ttyd basic auth (empty password disables auth; empty user -> default "admin")
TTYD_USER="${TTYD_USER:-admin}"
TTYD_PASSWORD="${TTYD_PASSWORD:-}"
TTYD_PORT="${TTYD_PORT:-8833}"
CMD="${TTYD_CMD:-bash}"

# Perplexity CLI: Sign-in liegt in PPLX_HOME (Volume). Einmalig im Web-Terminal:
#   perplexity login --device-auth
if [ "${PPLX_AUTO_CONNECT:-false}" = "true" ] && perplexity login --status >/dev/null 2>&1; then
  perplexity connect --name "${PPLX_DEVICE_NAME:-hAI.PPLXStack}" -C /workspace >/dev/null 2>&1 || true
fi

if [ -n "$TTYD_PASSWORD" ]; then
  exec ttyd -W -c "$TTYD_USER:$TTYD_PASSWORD" -p "$TTYD_PORT" $CMD
else
  exec ttyd -W -p "$TTYD_PORT" $CMD
fi
