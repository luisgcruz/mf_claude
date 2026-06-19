# mf_claude

Plugin de Claude Code con convenciones de desarrollo Odoo para Morfosys.

## Skills incluidos

- **odoo-manifest** — Naming de módulos (`mf_`), estructura de `__manifest__.py`, versiones OCA, licencias, ícono corporativo.

## Instalación

### Linux / macOS
```bash
curl -fsSL https://raw.githubusercontent.com/luisgcruz/mf_claude/main/install.sh | bash
```

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/luisgcruz/mf_claude/main/install.ps1 | iex
```

Reinicia Claude Code después de instalar.

## Uso

El skill se activa automáticamente cuando mencionas:
- `__manifest__.py`
- `mf_` (prefijo de módulo)
- `nuevo módulo Odoo`
- `convenciones Morfosys`
- `manifest de Odoo`
