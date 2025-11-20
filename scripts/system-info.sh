#!/bin/bash
# Display system information

echo "═══════════════════════════════════════"
echo "       SYSTEM INFORMATION"
echo "═══════════════════════════════════════"
echo "OS: $(lsb_release -ds 2>/dev/null || cat /etc/*release 2>/dev/null | head -n1)"
echo "Kernel: $(uname -r)"
echo "Shell: $SHELL"
echo "Python: $(python3 --version 2>/dev/null || echo 'Not installed')"
echo "Node: $(node --version 2>/dev/null || echo 'Not installed')"
echo "Git: $(git --version 2>/dev/null || echo 'Not installed')"
echo "Docker: $(docker --version 2>/dev/null || echo 'Not installed')"
echo "═══════════════════════════════════════"
