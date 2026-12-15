# Copy Firefox policies (extensions etc.) into place.
# Run as ADMINISTRATOR!

$src = Join-Path $PSScriptRoot "..\firefox\policies.json"
$dst = "$env:ProgramFiles\Mozilla Firefox\distribution"
New-Item -ItemType Directory -Force -Path $dst | Out-Null
Copy-Item $src $dst -Force
Write-Host "Done - check about:policies in Firefox"
