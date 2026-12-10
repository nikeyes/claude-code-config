#!/usr/bin/env bash
set -euo pipefail

echo "🗑️  Uninstalling Claude Code Public Configuration"

# Remove Claude Code
rm -f ~/.local/bin/claude
rm -rf ~/.claude-code

# Remove public files
rm -f ~/.claude/CLAUDE.md
rm -f ~/.claude/statusline.sh
rm -f ~/.claude/switch-claude-config.sh
rm -rf ~/.claude/commands
rm -rf ~/.claude/settings-personal.json
rm -rf ~/.claude/marketplaces
rm -rf ~/.claude/plugins
rm -rf ~/.claude/skills

# Remove Herdr integration and configuration
# Session state (session.json, session-snapshots/) is intentionally preserved
if command -v herdr &> /dev/null; then
    herdr integration uninstall claude || true
fi
rm -f ~/.config/herdr/config.toml

echo "✅ Public configuration removed"
echo "ℹ️  Note: settings.json and profile files were not removed"
