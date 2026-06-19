#!/bin/bash
# Instala el plugin mf_claude en ~/.claude/plugins/
set -e

REPO="https://raw.githubusercontent.com/luisgcruz/mf_claude/main"
DEST="$HOME/.claude/plugins/morfosys-odoo"

mkdir -p "$DEST/.claude-plugin"
mkdir -p "$DEST/skills/odoo-manifest"

curl -fsSL "$REPO/.claude-plugin/plugin.json" -o "$DEST/.claude-plugin/plugin.json"
curl -fsSL "$REPO/skills/odoo-manifest/SKILL.md" -o "$DEST/skills/odoo-manifest/SKILL.md"

echo "✓ Plugin morfosys-odoo instalado. Reinicia Claude Code."
