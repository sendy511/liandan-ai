#!/usr/bin/env bash

set -e

# Configuration - Update these variables
SERVER_USER="ubuntu"
SERVER_HOST="10.204.202.24"
REMOTE_PATH="/home/ubuntu/liandan-ai"
LOCAL_PATH="$(cd "$(dirname "$0")" && pwd)"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Deploying liandan-ai to remote server ===${NC}"
echo ""
echo "Local path:  $LOCAL_PATH"
echo "Remote:      $SERVER_USER@$SERVER_HOST:$REMOTE_PATH"
echo ""

# Check if server is provided
if [ "$SERVER_HOST" = "your-server-ip-or-hostname" ]; then
    echo -e "${RED}Error: Please update SERVER_HOST in the script${NC}"
    echo "Edit deploy.sh and set SERVER_HOST to your server's IP or hostname"
    exit 1
fi

# Test SSH connection
echo -e "${YELLOW}Testing SSH connection...${NC}"
if ! ssh -o ConnectTimeout=5 "$SERVER_USER@$SERVER_HOST" "echo 'Connection successful'" 2>/dev/null; then
    echo -e "${RED}Error: Cannot connect to $SERVER_USER@$SERVER_HOST${NC}"
    echo "Please check your SSH configuration and server details"
    exit 1
fi

# Create remote directory if it doesn't exist
echo -e "${YELLOW}Creating remote directory...${NC}"
ssh "$SERVER_USER@$SERVER_HOST" "mkdir -p $REMOTE_PATH"

# Sync files using rsync
echo -e "${YELLOW}Syncing files...${NC}"
rsync -avz --progress \
    --exclude '.git/' \
    --exclude '__pycache__/' \
    --exclude '*.pyc' \
    --exclude '.pytest_cache/' \
    --exclude 'venv/' \
    --exclude 'env/' \
    --exclude '.venv/' \
    --exclude 'dist/' \
    --exclude 'build/' \
    --exclude '*.egg-info/' \
    --exclude '.DS_Store' \
    --exclude '.idea/' \
    --exclude '.vscode/' \
    --exclude 'lora-output/' \
    --exclude '*.log' \
    "$LOCAL_PATH/" "$SERVER_USER@$SERVER_HOST:$REMOTE_PATH/"

echo ""
echo -e "${GREEN}✓ Deployment completed successfully!${NC}"
echo ""

