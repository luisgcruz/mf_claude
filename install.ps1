# Instala el plugin mf_claude en ~/.claude/plugins/ (Windows)
$repo = "https://raw.githubusercontent.com/luisgcruz/mf_claude/main"
$dest = "$env:USERPROFILE\.claude\plugins\morfosys-odoo"

New-Item -ItemType Directory -Force "$dest\.claude-plugin" | Out-Null
New-Item -ItemType Directory -Force "$dest\skills\odoo-manifest" | Out-Null

Invoke-WebRequest "$repo/.claude-plugin/plugin.json" -OutFile "$dest\.claude-plugin\plugin.json"
Invoke-WebRequest "$repo/skills/odoo-manifest/SKILL.md" -OutFile "$dest\skills\odoo-manifest\SKILL.md"

Write-Host "Plugin morfosys-odoo instalado. Reinicia Claude Code."
