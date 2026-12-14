# CueCue home library for Windows: one command, no questions.
#   powershell -ExecutionPolicy Bypass -c "irm https://cuecuedj.app/home/install.ps1 | iex"
# It installs the home library, finds rekordbox's collection (%APPDATA%\Pioneer\rekordbox\master.db)
# or uses the Music folder, starts it with the computer, and shows a QR code and a 6-digit code
# for pairing the phone.
# Set $env:CUECUE_HOME_SOURCE to install from somewhere else (a folder or a .whl file).
$ErrorActionPreference = "Stop"
$Source = if ($env:CUECUE_HOME_SOURCE) { $env:CUECUE_HOME_SOURCE } else { "https://cuecuedj.app/home/cuecue-0.2.0-py3-none-any.whl" }

if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Host "Installing uv (a small tool that sets up Python for the home library)..."
    powershell -ExecutionPolicy Bypass -c "irm https://astral.sh/uv/install.ps1 | iex"
    $env:Path = "$env:USERPROFILE\.local\bin;$env:Path"
}

Write-Host "Installing the CueCue home library..."
uv tool install --force --python 3.12 "cuecue[rekordbox] @ $Source"
$env:Path = "$(uv tool dir --bin);$env:Path"

# Show the QR code's blocks properly in older PowerShell windows.
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$env:PYTHONIOENCODING = "utf-8"

cuecue setup
Write-Host "If Windows asks whether Python may use the network, allow it on private networks."
