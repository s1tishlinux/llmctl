#!/usr/bin/env bash
set -e

# ==============================================================
# llmctl installer for macOS
# ==============================================================

INSTALL_DIR="$HOME/.local/bin"
SCRIPT_SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/bin/llmctl"
TARGET="$INSTALL_DIR/llmctl"

echo "==> Installing llmctl to $INSTALL_DIR..."
mkdir -p "$INSTALL_DIR"

if [ -f "$SCRIPT_SRC" ]; then
    cp "$SCRIPT_SRC" "$TARGET"
else
    # Remote curl installation fallback
    curl -fsSL "https://raw.githubusercontent.com/s1tishlinux/llmctl/main/bin/llmctl" -o "$TARGET"
fi

chmod +x "$TARGET"

# Check if ~/.local/bin is in PATH
SHELL_CONFIG=""
if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = "*/zsh" ] || [ -f "$HOME/.zshrc" ]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_CONFIG="$HOME/.bashrc"
fi

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    if [ -n "$SHELL_CONFIG" ]; then
        echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$SHELL_CONFIG"
        echo "==> Added $INSTALL_DIR to $SHELL_CONFIG"
    fi
fi

# Create Desktop Shortcut
DESKTOP_SHORTCUT="$HOME/Desktop/LLM Controller.command"
cat << 'EOF' > "$DESKTOP_SHORTCUT"
#!/bin/bash
exec ~/.local/bin/llmctl
EOF
chmod +x "$DESKTOP_SHORTCUT"

echo ""
echo "✅ llmctl successfully installed!"
echo ""
echo "Usage:"
echo "  llmctl                  # Open interactive menu"
echo "  llmctl status           # View running AI services & RAM usage"
echo "  llmctl solo             # Keep only your primary IDE running, stop the rest"
echo "  llmctl disable-autostart# Stop heavy LLMs from auto-starting on reboot"
echo ""
echo "A clickable shortcut has also been placed on your Desktop: 'LLM Controller'"
echo ""
