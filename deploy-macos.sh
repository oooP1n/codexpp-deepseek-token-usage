#!/usr/bin/env sh
# Deploy the modified userscript into the running Codex++ install on macOS.
#
# Usage: ./deploy-macos.sh
# Override the config dir with CODEXPP_HOME=/path/to/Codex++ if needed.
set -eu

ROOT=$(cd "$(dirname "$0")" && pwd)
SOURCE="$ROOT/codexpp/deepseek-token-usage.user.js"
CODEXPP_HOME=${CODEXPP_HOME:-"$HOME/.config/Codex++"}
USER_SCRIPT_DIR="$CODEXPP_HOME/user_scripts"

if [ ! -f "$SOURCE" ]; then
  echo "missing userscript: $SOURCE" >&2
  exit 1
fi
if [ ! -d "$USER_SCRIPT_DIR" ]; then
  echo "Codex++ user_scripts not found: $USER_SCRIPT_DIR" >&2
  echo "Set CODEXPP_HOME to the real Codex++ config directory." >&2
  exit 1
fi
if command -v node >/dev/null 2>&1; then
  node --check "$SOURCE"
fi

# This machine uses the local-only install registered as
# user:deepseek用量计算.js; keep that exact filename.
TARGET="$USER_SCRIPT_DIR/deepseek用量计算.js"

STAMP=$(date +%Y%m%d-%H%M%S)
cp -f "$TARGET" "$TARGET.bak-$STAMP" 2>/dev/null || true
cp -f "$SOURCE" "$TARGET"
echo "deployed: $TARGET"
echo "backup:   $TARGET.bak-$STAMP"
echo "restart Codex++ (quit and reopen) to load the new script."
