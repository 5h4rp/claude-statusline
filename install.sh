#!/usr/bin/env bash
set -e

REPO="https://raw.githubusercontent.com/ajayender/claude-statusline/main"
DEST="$HOME/.claude/statusline.py"

# Check for python3
if ! command -v python3 &>/dev/null; then
    echo "Error: python3 not found in PATH. Install Python 3 and retry."
    exit 1
fi

echo "Installing Claude status line..."
mkdir -p "$HOME/.claude"
curl -fsSL "$REPO/statusline.py" -o "$DEST"
echo "  -> Downloaded statusline.py to $DEST"

python3 - "$DEST" <<'EOF'
import json, pathlib, sys

script_path = sys.argv[1]
p = pathlib.Path.home() / ".claude" / "settings.json"
cfg = json.loads(p.read_text()) if p.exists() else {}
cfg["statusLine"] = {
    "type": "command",
    "command": f"python3 {script_path}",
    "refreshInterval": 10
}
p.write_text(json.dumps(cfg, indent=2))
print(f"  -> Updated {p}")
EOF

echo ""
echo "Done! Restart Claude Code to see the status line."
