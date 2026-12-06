#!/bin/sh
# CueCue home library for Mac: installs it, then runs the guided setup.
#   curl -LsSf https://nicholaspjm.github.io/cuecue-site/home/install.sh | sh
# Set CUECUE_HOME_SOURCE to install from somewhere else (a folder or a .whl file).
set -eu
SOURCE="${CUECUE_HOME_SOURCE:-https://nicholaspjm.github.io/cuecue-site/home/cuecue-0.1.0-py3-none-any.whl}"

if ! command -v uv >/dev/null 2>&1; then
  echo "Installing uv (a small tool that sets up Python for the home library)..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  PATH="$HOME/.local/bin:$PATH"
fi

echo "Installing the CueCue home library..."
uv tool install --force --python 3.12 "cuecue[rekordbox] @ $SOURCE"
PATH="$(uv tool dir --bin):$PATH"

cuecue setup < /dev/tty
