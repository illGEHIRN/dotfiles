# FUll Windows setup.
# Run as ADMINISTRATOR!
#    powershell -ExecutionPolicy Bypass -File .\windows\setup.ps1

$ErrorActionPreference = 'Stop'

Set-ExecutionPolicy Bypass -Scope Process -Force
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Run via "irm | iex" = no local files -> download the repo first
if (-not $PSScriptRoot) {
    $zip = Join-Path $env:TEMP 'dotfiles.zip'
    $dir = Join-Path $env:TEMP 'dotfiles'
    Invoke-WebRequest 'https://github.com/illGEHIRN/dotfiles/archive/refs/heads/main.zip' -OutFile $zip -UseBasicParsing
    Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
    Expand-Archive $zip $dir -Force
    $root = Join-Path $dir 'dotfiles-main\windows'
} else {
    $root = $PSScriptRoot
}

& "$root\install-winget.ps1"
& "$root\apps.ps1"
& "$root\firefox-policies.ps1"
