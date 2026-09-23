#!/usr/bin/env bash
set -e

echo "==> Uninstalling llmctl..."
rm -f "$HOME/.local/bin/llmctl"
rm -f "$HOME/Desktop/LLM Controller.command"

echo "✅ llmctl has been removed from ~/.local/bin and Desktop."
