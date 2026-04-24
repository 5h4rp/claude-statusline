import sys
import json
from datetime import datetime

data = json.load(sys.stdin)

model = data.get('model', {}).get('display_name', 'unknown')
ctx_pct = data.get('context_window', {}).get('used_percentage', 0)
ctx = data.get('context_window', {})
tokens_used = ctx.get('total_input_tokens', 0) + ctx.get('total_output_tokens', 0)

parts = [
    model,
    f"Ctx: {ctx_pct:.0f}%",
    f"Tokens: {tokens_used:,}",
]

rate_limits = data.get('rate_limits', {})
five_hour = rate_limits.get('five_hour')
if five_hour:
    plan_pct = five_hour.get('used_percentage', 0)
    resets_at = five_hour.get('resets_at')
    reset_str = 'N/A'
    if resets_at:
        try:
            reset_dt = datetime.fromtimestamp(resets_at)
            reset_str = reset_dt.strftime('%H:%M')
        except Exception:
            pass
    parts.append(f"Plan: {plan_pct:.0f}% (resets {reset_str})")

print(' | '.join(parts))
