#!/usr/bin/env bash

set -e

PIP_DIR="$HOME/.pip"
PIP_CONF="$PIP_DIR/pip.conf"

echo "Configuring pip to use Aliyun PyPI mirror..."

mkdir -p "$PIP_DIR"

cat > "$PIP_CONF" << 'EOF'
[global]
index-url = https://mirrors.aliyun.com/pypi/simple
trusted-host = mirrors.aliyun.com
timeout = 120
EOF

echo "pip configuration written to:"
echo "  $PIP_CONF"
echo
echo "Current pip config:"
pip config list
