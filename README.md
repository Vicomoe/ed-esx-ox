# ED ESX Legacy + Overextended (`ed-esx-ox`)

Plantilla (`recipe.yaml`, `$engine: 3`) de **txAdmin** para desplegar un servidor FiveM limpio en **Windows** o **Linux**.

## ¿Qué incluye?
- **Game build:** `3889` (`mp2026_01` - The Kortz Center Heist)
- **Base / DB:** `oxmysql`
- **Suite Overextended:** `ox_lib`, `ox_target`, `ox_inventory` (releases compilados)
- **Framework:** `es_extended`, `esx_identity`, `esx_multicharacter`
- **Addons ESX:** `esx_status`, `esx_basicneeds`, `esx_ambulancejob`, `esx_policejob`
- **Apariencia / Voz / Clima:** `illenium-appearance`, `pma-voice`, `cd_easytime`
- **Eliminado a propósito:** `skinchanger`, `esx_skin`, `esx_context`, `esx_menu_default`
- **Idioma:** Español (`es`) por defecto, con líneas comentadas en `server.cfg` para cambiar rápido a inglés (`en`).

## Orden de carga
```text
oxmysql → ox_lib → es_extended → ox_target → illenium-appearance → ox_inventory → pma-voice → cd_easytime → esx_identity → esx_multicharacter → [esx] → [custom]
```

## Cómo publicarlo en GitHub y usarlo en txAdmin
1. Crea un repositorio **público** en GitHub llamado **`ed-esx-ox`**.
2. Sube el contenido de esta carpeta (`recipe.yaml`, `server.cfg`, `sql/`, `README.md`) a la rama `main`.
3. En `recipe.yaml`, reemplaza `Vicomoe` por tu usuario real de GitHub (aparece en `server.cfg` y en `sql/ed_jobs_es.sql`):
   ```yaml
   url: https://raw.githubusercontent.com/Vicomoe/ed-esx-ox/main/server.cfg
   url: https://raw.githubusercontent.com/Vicomoe/ed-esx-ox/main/sql/ed_jobs_es.sql
   ```
4. En **txAdmin** → *Deployment Type* → **Remote URL Template**, pega la URL raw de `recipe.yaml`:
   ```text
   https://raw.githubusercontent.com/Vicomoe/ed-esx-ox/main/recipe.yaml
   ```

## Editar jobs y rangos en español
Modifica [sql/ed_jobs_es.sql](./sql/ed_jobs_es.sql) antes de desplegar: puedes añadir o quitar trabajos, cambiar `label`, `salary` y el número de rangos (`grade`). El recipe lo importa **después** de los SQL de ESX para que sobrescriba los nombres en inglés.

> **Nota sobre `fxmanifest.lua`:** Como no se instalan `skinchanger` ni `esx_skin`, el propio `recipe.yaml` comenta esas dependencias en `esx_multicharacter/fxmanifest.lua` y `esx_ambulancejob/fxmanifest.lua`. Si alguna actualización de ESX cambia el formato de esas líneas o usa `esx_skin` en sus scripts de uniformes/ropa, revísalo tras desplegar.
