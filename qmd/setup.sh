#!/bin/bash

# QMD Setup Script for OpenClaw
# This script ensures QMD is properly configured for use with OpenClaw

set -e

# Add Bun to PATH if not already there
if ! command -v bun &> /dev/null; then
    echo "Bun not found in PATH"
    echo "Adding ~/.bun/bin to PATH in .bashrc"

    if ! grep -q "~/.bun/bin" ~/.bashrc; then
        echo 'export PATH="$HOME/.bun/bin:$PATH"' >> ~/.bashrc
        echo "Added Bun to PATH. Run 'source ~/.bashrc' to apply."
    else
        echo "Bun already in PATH configuration"
    fi
else
    echo "✓ Bun found: $(which bun)"
fi

# Check if qmd is installed
if ! command -v qmd &> /dev/null; then
    echo "QMD not found"
    echo "Please install it with: bun install -g https://github.com/tobi/qmd"
    exit 1
else
    echo "✓ QMD found: $(which qmd)"
fi

# Check QMD status
echo ""
echo "=== QMD Status ==="
qmd status

echo ""
echo "=== Setup Complete ==="
echo "You can now use QMD from within OpenClaw by running:"
echo "  export PATH=\"\$HOME/.bun/bin:\$PATH\""
echo "  qmd search \"your query\""
