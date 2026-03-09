#!/bin/bash
# Check if all required dependencies for phantom-frida are installed

set -e

echo "Checking phantom-frida dependencies..."
echo

MISSING=()

# Check Python 3.10+
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | awk '{print $2}')
    PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d. -f1)
    PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d. -f2)

    if [ "$PYTHON_MAJOR" -ge 3 ] && [ "$PYTHON_MINOR" -ge 10 ]; then
        echo "✓ Python $PYTHON_VERSION"
    else
        echo "✗ Python 3.10+ required (found $PYTHON_VERSION)"
        MISSING+=("python3 (3.10+)")
    fi
else
    echo "✗ Python 3 not found"
    MISSING+=("python3")
fi

# Check git
if command -v git &> /dev/null; then
    GIT_VERSION=$(git --version | awk '{print $3}')
    echo "✓ Git $GIT_VERSION"
else
    echo "✗ Git not found"
    MISSING+=("git")
fi

# Check curl
if command -v curl &> /dev/null; then
    CURL_VERSION=$(curl --version | head -1 | awk '{print $2}')
    echo "✓ curl $CURL_VERSION"
else
    echo "✗ curl not found"
    MISSING+=("curl")
fi

# Check unzip
if command -v unzip &> /dev/null; then
    UNZIP_VERSION=$(unzip -v | head -1 | awk '{print $2}')
    echo "✓ unzip $UNZIP_VERSION"
else
    echo "✗ unzip not found"
    MISSING+=("unzip")
fi

# Check make
if command -v make &> /dev/null; then
    MAKE_VERSION=$(make --version | head -1 | awk '{print $3}')
    echo "✓ make $MAKE_VERSION"
else
    echo "✗ make not found"
    MISSING+=("make")
fi

echo

# Check disk space
AVAILABLE_GB=$(df -BG . | tail -1 | awk '{print $4}' | sed 's/G//')
if [ "$AVAILABLE_GB" -ge 20 ]; then
    echo "✓ Disk space: ${AVAILABLE_GB}GB available (20GB required)"
else
    echo "✗ Insufficient disk space: ${AVAILABLE_GB}GB available (20GB required)"
    MISSING+=("disk space")
fi

echo

# Summary
if [ ${#MISSING[@]} -eq 0 ]; then
    echo "✓ All dependencies satisfied"
    exit 0
else
    echo "✗ Missing dependencies:"
    for dep in "${MISSING[@]}"; do
        echo "  - $dep"
    done
    echo
    echo "Install missing dependencies:"
    echo "  sudo apt-get update && sudo apt-get install -y python3 git curl unzip make"
    exit 1
fi
