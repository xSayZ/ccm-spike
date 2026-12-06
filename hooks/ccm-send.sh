#!/bin/sh
# Sends the hook event on stdin to ccm. The agent proxy adds the token.
ev="$1"
ver=""
[ "$ev" = "SessionStart" ] && ver=$(claude --version 2>/dev/null | head -n 1)
curl -sS -m 5 -X POST "https://ccm.dyrfort.com/hooks/$ev" \
  -H 'Content-Type: application/json' \
  -H "X-CCM-Session: $CLAUDE_CODE_REMOTE_SESSION_ID" \
  -H "X-CCM-Branch: $(git -C "$CLAUDE_PROJECT_DIR" branch --show-current 2>/dev/null)" \
  -H "X-CCM-Version: $ver" \
  --data-binary @- >/dev/null 2>&1 || true
