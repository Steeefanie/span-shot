# Keep the root entry point used by release automation.
$ErrorActionPreference = "Stop"
& (Join-Path $PSScriptRoot "windows\build.ps1") @args
