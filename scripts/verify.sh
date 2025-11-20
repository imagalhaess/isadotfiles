#!/bin/bash
# Verify installation

echo "🧪 Verifying installation..."
echo ""

check() {
    if command -v "$1" &> /dev/null; then
        echo "✅ $1 installed"
    else
        echo "❌ $1 not found"
    fi
}

check git
check python3
check pip3
check node
check npm
check code
check docker

echo ""
echo "Checking symlinks..."
[ -L ~/.bashrc ] && echo "✅ .bashrc linked" || echo "❌ .bashrc not linked"
[ -L ~/.gitconfig ] && echo "✅ .gitconfig linked" || echo "❌ .gitconfig not linked"

echo ""
echo "✅ Verification complete!"
