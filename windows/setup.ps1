# FUll Windows setup.
# Run as ADMINISTRATOR!
#    powershell -ExecutionPolicy Bypass -File .\windows\setup.ps1

$ErrorActionPreference = 'Stop'

& "$PSScriptRoot\install-winget.ps1"
& "$PSScriptRoot\apps.ps1"
& "$PSScriptRoot\firefox-policies.ps1"
