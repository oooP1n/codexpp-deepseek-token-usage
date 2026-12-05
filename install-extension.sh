#!/usr/bin/env sh
set -eu
ROOT=$(cd "$(dirname "$0")" && pwd)
SRC="$ROOT/codexpp/deepseek-token-usage"
CODEXPP_HOME=${CODEXPP_HOME:-"$HOME/.config/Codex++"}
DEST="$CODEXPP_HOME/user_scripts/deepseek-token-usage"
mkdir -p "$DEST/preload" "$DEST/backend"
cp "$SRC/codexpp.json" "$DEST/codexpp.json"
cp "$SRC/preload/usage.js" "$DEST/preload/usage.js"
cp "$SRC/backend/main.mjs" "$DEST/backend/main.mjs"
python3 - <<'PY'
import json, os
path = os.path.join(os.environ.get("CODEXPP_HOME", os.path.expanduser("~/.config/Codex++")), "user_scripts.json")
with open(path, "r", encoding="utf-8") as f:
    data = json.load(f)
data.setdefault("scripts", {})["user:deepseek-token-usage"] = True
data["scripts"]["user:deepseek-magpie-balance-proxy"] = False
data["scripts"]["user:deepseek用量计算.js"] = False
with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=2)
PY
echo "installed: $DEST"
echo "restart Codex++ to load preload scripts"
