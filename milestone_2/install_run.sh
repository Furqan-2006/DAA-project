#!/usr/bin/env bash
# Installs what code.py needs (only Python 3 + Tkinter, no pip packages) and runs it.
# Usage: bash install_run.sh
set -euo pipefail

cd "$(dirname "$0")"

have_python() { command -v python3 >/dev/null 2>&1; }
have_tk() { python3 -c "import tkinter" >/dev/null 2>&1; }

install_pkgs() {
    local os
    os="$(uname -s)"
    if [ "$os" = "Darwin" ]; then
        command -v brew >/dev/null 2>&1 || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
        brew install python python-tk
    elif command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update && sudo apt-get install -y python3 python3-tk
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y python3 python3-tkinter
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --noconfirm python tk
    else
        echo "Unsupported system. Please install Python 3 and Tkinter manually."
        exit 1
    fi
}

if ! have_python || ! have_tk; then
    echo "Python 3 / Tkinter not found. Installing..."
    install_pkgs
fi

have_python && have_tk || { echo "Tkinter is still missing after install."; exit 1; }

echo "Starting DAA visualizer (datasets are generated on first run)..."
exec python3 code.py
