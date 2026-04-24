# claude-statusline

A custom status line for [Claude Code CLI](https://claude.ai/code) that shows real-time token usage, context window consumption, and rate-limit reset time — right in your terminal.

## What it shows

```
claude-sonnet-4-6 | Ctx: 45% | Tokens: 524,806 | Plan: 23% (resets 14:30)
```

| Field | Description |
|-------|-------------|
| Model | Currently active Claude model |
| Ctx % | Percentage of the context window used |
| Tokens | Total tokens consumed this session (input + output) |
| Plan % | 5-hour rate-limit usage percentage |
| resets HH:MM | Local time when the rate-limit window resets |

## Requirements

- [Claude Code CLI](https://claude.ai/code) installed
- Python 3 in your PATH

## Install

**Mac / Linux**
```bash
curl -fsSL https://raw.githubusercontent.com/ajayender/claude-statusline/main/install.sh | bash
```

**Windows (PowerShell)**
```powershell
irm https://raw.githubusercontent.com/ajayender/claude-statusline/main/install.ps1 | iex
```

Restart Claude Code after installing — the status line appears within ~10 seconds.

## Manual install

1. Copy `statusline.py` to `~/.claude/statusline.py`
2. Add the following to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "python3 /home/yourname/.claude/statusline.py",
    "refreshInterval": 10
  }
}
```

On Windows use `python` and a Windows path:
```json
"command": "python C:/Users/YourName/.claude/statusline.py"
```

## Customization

**Refresh rate** — change `refreshInterval` (seconds) in `settings.json`.

**Output format** — edit `statusline.py`. The script receives a JSON object from Claude Code on stdin; `print()` whatever you want on stdout and it will appear in the status bar.

Available fields in the JSON input:
- `model.display_name` — active model name
- `context_window.used_percentage` — context window fill %
- `context_window.total_input_tokens` / `total_output_tokens`
- `rate_limits.five_hour.used_percentage` — 5-hour plan usage %
- `rate_limits.five_hour.resets_at` — Unix timestamp of reset

## How it works

Claude Code supports a `statusLine.command` setting that executes a script on a fixed interval. The CLI pipes a JSON payload to the script's stdin and renders whatever the script prints to stdout as the status bar text. No extensions or plugins needed — it's a built-in Claude Code feature.

## License

MIT
