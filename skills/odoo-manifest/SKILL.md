---
name: odoo-manifest
description: "Aplica las convenciones de Morfosys al desarrollar módulos de Odoo. Úsalo cuando: crees un __manifest__.py, nombres un módulo nuevo, definas la versión, licencia o autor de un módulo, o cuando el usuario mencione 'módulo de Morfosys', 'mf_', 'manifest de Odoo', 'nuevo módulo Odoo', 'convenciones Morfosys'."
---

# Convenciones de Módulos Odoo — Morfosys

Estas reglas son **obligatorias** en todos los módulos desarrollados por o para Morfosys. Aplícalas siempre que trabajes en un módulo de Odoo dentro de un proyecto Morfosys, sin que el usuario tenga que recordártelo.

---

## 1. Naming de módulos

El prefijo **siempre** es `mf_`:

```
mf_<nombre_descriptivo_en_snake_case>
```

**Correcto:**
- `mf_sale_discount`
- `mf_hr_attendance_report`
- `mf_account_mx_cfdi`

**Incorrecto:**
- `morfosys_sale_discount`
- `sale_discount_mf`
- `MFSaleDiscount`

### Alcance del prefijo `mf_` (IMPORTANTE)

El prefijo `mf_` aplica **únicamente al nombre del módulo** (carpeta y clave técnica del `__manifest__.py`). **NUNCA** se usa en modelos ni en campos.

| Elemento | Convención | Ejemplo |
|---|---|---|
| **Módulo** | `mf_<snake_case>` | `mf_haccp_records` |
| **Modelo nuevo** | notación de puntos de Odoo, sin `mf` | `haccp.record` |
| **Modelo extendido** (`_inherit`) | el nombre NO cambia | `quality.check` |
| **Campo** | snake_case estándar, sin `mf_` | `critical_limit_max` |
| **Campo en modelo estándar extendido** | prefijo **funcional** corto (no el de empresa) para evitar colisiones | `haccp_is_ccp`, `haccp_instrument_id` |
| **Métodos / variables** | naming estándar Odoo/Python | `_compute_is_deviation` |

Regla: `mf_` identifica al **módulo**; los campos y modelos se nombran por su **función**, no por la empresa. Al añadir campos a un modelo estándar de Odoo, un prefijo funcional (p. ej. `haccp_`) es recomendable para no chocar con campos actuales o futuros del core.

---

## 2. Estructura del `__manifest__.py`

### Campos obligatorios y sus valores fijos

```python
{
    'name': '<Nombre legible del módulo>',
    'summary': '<Una línea describiendo qué hace el módulo>',
    'description': """
        Descripción detallada del módulo.
        Puede ser multilínea.
    """,
    'author': 'Morfosys',
    'website': 'https://www.morfosys.com.mx',
    'category': '<Categoría Odoo apropiada>',   # ver sección 3
    'version': '<odoo_version>.1.0.0',           # ver sección 4
    'license': '<OPL-1 o LGPL-3>',              # ver sección 5
    'depends': ['base'],                          # ajustar según módulo
    'data': [],
    'demo': [],
    'installable': True,
    'application': False,                         # True solo si es app principal
    'auto_install': False,
}
```

### Campos que NUNCA deben faltar
- `author` → siempre `'Morfosys'`
- `website` → siempre `'https://www.morfosys.com.mx'`
- `version` → en formato OCA (ver sección 4)
- `license` → siempre declarada explícitamente
- `installable` → siempre `True`

### Campos que NO se incluyen por defecto
- `price` / `currency` → solo si es módulo de Odoo Apps Store
- `images` → solo si se publica en Odoo Apps

---

## 3. Categorías recomendadas

Usa las categorías estándar de Odoo. Las más comunes en Morfosys:

| Área de negocio | Categoría en manifest |
|---|---|
| Ventas | `'Sales'` |
| Contabilidad / Facturación | `'Accounting'` |
| Inventario / Almacén | `'Inventory'` |
| Manufactura | `'Manufacturing'` |
| Recursos Humanos | `'Human Resources'` |
| Compras | `'Purchase'` |
| CRM | `'CRM'` |
| Sitio Web / eCommerce | `'Website'` |
| Localización México | `'Localization'` |
| Utilidades / Técnico | `'Technical'` |
| Personalización cliente | `'Customizations'` |

---

## 4. Formato de versión (OCA standard)

```
{odoo_version}.{mayor}.{menor}.{patch}.{fix}
```

- Siempre inicia en `{odoo_version}.1.0.0`  
- El primer número corresponde a la versión de Odoo del módulo

**Ejemplos correctos:**
```python
'version': '17.0.1.0.0',   # módulo para Odoo 17
'version': '18.0.1.0.0',   # módulo para Odoo 18
'version': '16.0.1.0.0',   # módulo para Odoo 16
'version': '19.0.1.0.0',   # módulo para Odoo 19
```

**Versiones activas en Morfosys:** 16.0, 17.0, 18.0, 19.0

---

## 5. Licencia

La licencia depende del tipo de proyecto:

| Tipo de módulo | Licencia |
|---|---|
| Módulo propietario / comercial para cliente | `'OPL-1'` |
| Módulo de código abierto / contribución comunidad | `'LGPL-3'` |

**Cuando no está claro:** preguntar al desarrollador/PM antes de asumir. No uses `'LGPL-3'` en módulos que el cliente paga como desarrollos a medida.

---

## 6. Ejemplo completo de manifest correcto

```python
# -*- coding: utf-8 -*-
{
    'name': 'MF Sale Special Discount',
    'summary': 'Descuentos especiales por categoría de cliente en ventas',
    'description': """
        Permite configurar descuentos especiales por categoría de cliente
        directamente desde el pedido de venta. Incluye reportes de
        descuentos aplicados por período.
    """,
    'author': 'Morfosys',
    'website': 'https://www.morfosys.com.mx',
    'category': 'Sales',
    'version': '17.0.1.0.0',
    'license': 'OPL-1',
    'depends': [
        'sale_management',
    ],
    'data': [
        'security/ir.model.access.csv',
        'views/sale_order_views.xml',
    ],
    'demo': [],
    'installable': True,
    'application': False,
    'auto_install': False,
}
```

---

## 7. Errores comunes a evitar

| ❌ Error | ✅ Corrección |
|---|---|
| `'author': 'My Company'` (dejado del scaffold) | `'author': 'Morfosys'` |
| `'website': 'https://www.example.com'` | `'website': 'https://www.morfosys.com.mx'` |
| `'version': '1.0'` | `'version': '17.0.1.0.0'` (con versión Odoo) |
| Omitir `'license'` | Siempre declarar `'OPL-1'` o `'LGPL-3'` |
| Nombre `sale_discount_morfosys` | `mf_sale_discount` |
| `'installable': False` | `'installable': True` |

---

## 8. Ícono del módulo

Todo módulo Morfosys debe incluir el ícono corporativo. Odoo lo detecta automáticamente desde `static/description/icon.png`.

**Pasos obligatorios al crear un módulo nuevo:**

```bash
mkdir -p <nombre_modulo>/static/description
curl -L "https://morfosys.s3.us-west-1.amazonaws.com/Morfosys_Lockup_V_FondoBlanco.png" \
     -o "<nombre_modulo>/static/description/icon.png"
```

En Windows (PowerShell):
```powershell
New-Item -ItemType Directory -Force "<nombre_modulo>/static/description"
Invoke-WebRequest "https://morfosys.s3.us-west-1.amazonaws.com/Morfosys_Lockup_V_FondoBlanco.png" `
    -OutFile "<nombre_modulo>/static/description/icon.png"
```

- **No** se declara en `__manifest__.py` — Odoo lo toma automáticamente
- Dimensiones recomendadas: 96×96 px (Odoo escala automáticamente)
- Si el módulo ya tiene su propio ícono específico, no reemplazarlo con el logo Morfosys

---

## 9. Checklist antes de hacer commit

Antes de confirmar un nuevo módulo, verifica:

- [ ] El directorio se llama `mf_<nombre>`
- [ ] `'author'` es exactamente `'Morfosys'`
- [ ] `'website'` es exactamente `'https://www.morfosys.com.mx'`
- [ ] `'version'` sigue el formato `{odoo_version}.1.0.0`
- [ ] `'license'` está declarada (`'OPL-1'` o `'LGPL-3'`)
- [ ] `'installable': True`
- [ ] `'depends'` no incluye módulos innecesarios
- [ ] `static/description/icon.png` existe (ícono Morfosys descargado)
