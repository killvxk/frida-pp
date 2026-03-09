#!/bin/bash
# Fetch the latest Frida version from GitHub releases

set -e

echo "Fetching latest Frida version from GitHub..."

# Use GitHub API to get latest release
LATEST_VERSION=$(curl -s https://api.github.com/repos/frida/frida/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')

if [ -z "$LATEST_VERSION" ]; then
    echo "Error: Could not fetch latest version"
    exit 1
fi

echo "Latest Frida version: $LATEST_VERSION"
echo "$LATEST_VERSION"
