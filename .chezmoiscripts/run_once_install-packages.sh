#!/bin/bash
# run_once_install-packages.sh
# This script runs once on first chezmoi apply to install essential packages

set -e

echo "📦 Installing essential packages..."

OS="{{ .os }}"

if [ "$OS" = "macos" ]; then
    echo "🍎 Detected macOS"

    # Check if Homebrew is installed
    if ! command -v brew &> /dev/null; then
        echo "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    # Install essential packages
    brew install git vim tmux zsh curl wget

    echo "✅ Homebrew packages installed"

elif [ "$OS" = "linux" ]; then
    echo "🐧 Detected Linux"

    # Determine package manager
    if command -v apt-get &> /dev/null; then
        echo "Using apt-get..."
        sudo apt-get update
        sudo apt-get install -y git vim tmux zsh curl wget build-essential
    elif command -v yum &> /dev/null; then
        echo "Using yum..."
        sudo yum install -y git vim tmux zsh curl wget gcc
    else
        echo "⚠️  Unknown package manager"
    fi

    echo "✅ Linux packages installed"

elif [ "$OS" = "windows" ]; then
    echo "🪟 Detected Windows"
    echo "⚠️  Windows installation needs manual package manager setup"

    # Try Windows Package Manager if available
    if command -v winget &> /dev/null; then
        winget install Git.Git vim
    fi
fi

echo "✅ Package installation complete!"
