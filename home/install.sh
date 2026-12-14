#!/bin/sh
# CueCue home library for Mac: one command, no questions.
#   curl -LsSf https://cuecuedj.app/home/install.sh | sh
# It installs the home library, finds rekordbox's collection (or uses the Music folder), starts it
# with the computer, and shows a QR code and a 6-digit code for pairing the phone.
# Set CUECUE_HOME_SOURCE to install from somewhere else (a folder or a .whl file).
set -eu
SOURCE="${CUECUE_HOME_SOURCE:-https://cuecuedj.app/home/cuecue-0.2.0-py3-none-any.whl}"

if ! command -v uv >/dev/null 2>&1; then
  echo "Installing uv (a small tool that sets up Python for the home library)..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  PATH="$HOME/.local/bin:$PATH"
fi

echo "Installing the CueCue home library..."
uv tool install --force --python 3.12 "cuecue[rekordbox] @ $SOURCE"
PATH="$(uv tool dir --bin):$PATH"

cuecue setup
