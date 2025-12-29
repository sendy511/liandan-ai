#!/usr/bin/env bash

set -e

echo "=== Setting up liandan-ai environment ==="
echo ""

# Check Python version
PYTHON_VERSION=$(python --version 2>&1 | awk '{print $2}')
echo "Python version: $PYTHON_VERSION"
echo ""

# Uninstall conflicting packages
echo "Uninstalling old packages..."
pip uninstall -y transformers peft 2>/dev/null || true

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip

# Install dependencies
echo "Installing dependencies from requirements.txt..."
pip install -r requirements.txt

echo ""
echo "✓ Setup complete!"
echo ""
echo "Installed versions:"
pip show transformers | grep Version
pip show peft | grep Version
pip show torch | grep Version
echo ""

