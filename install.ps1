$ErrorActionPreference = "Stop"

$repo = "https://raw.githubusercontent.com/ajayender/claude-statusline/main"
$dest = "$env:USERPROFILE\.claude\statusline.py"
$cfgPath = "$env:USERPROFILE\.claude\settings.json"

# Check for python
$python = $null
foreach ($cmd in @("python", "python3")) {
    try {
        $ver = & $cmd --version 2>&1
        if ($ver -match "Python 3") { $python = $cmd; break }
    } catch {}
}
if (-not $python) {
    Write-Error "Python 3 not found in PATH. Install Python 3 and retry."
    exit 1
}

Write-Host "Installing Claude status line..."
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude" | Out-Null
Invoke-WebRequest -Uri "$repo/statusline.py" -OutFile $dest
Write-Host "  -> Downloaded statusline.py to $dest"

# Merge statusLine into settings.json
$cfg = if (Test-Path $cfgPath) {
    Get-Content $cfgPath -Raw | ConvertFrom-Json
} else {
    [PSCustomObject]@{}
}

$statusLine = [PSCustomObject]@{
    type            = "command"
    command         = "$python $dest"
    refreshInterval = 10
}
$cfg | Add-Member -NotePropertyName "statusLine" -NotePropertyValue $statusLine -Force
$cfg | ConvertTo-Json -Depth 10 | Set-Content $cfgPath -Encoding utf8
Write-Host "  -> Updated $cfgPath"

Write-Host ""
Write-Host "Done! Restart Claude Code to see the status line."
