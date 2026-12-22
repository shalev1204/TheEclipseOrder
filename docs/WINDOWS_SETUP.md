# Configuración de Windows para TheEclipseOrder

Decisión del 21-12-2026: el juego nuevo se hará en **Godot 4** (3D, GDScript), con Blender para los modelos.

**Estado (22-12-2026):** los programas están instalados, el repositorio clonado y `scratch/` copiada. Siguen pendientes las herramientas
candidatas (3), la configuración de Antigravity y Claude Code (4), las claves (5) y el primer hito (6).

## 0. Premisa (21-12-2026)
El juego es solo para el Operador y no se vende (no hay decisión sobre ello). Hunyuan3D se usa igualmente. Las licencias no comerciales
no bloquean nada, pero conviene apuntar de qué herramienta y de qué día sale cada recurso generado, por si algún día se vende.
Hasta que el PC esté configurado y listo, no se hace diseño ni planes.

## 1. Programas
Git, GitHub CLI (`gh auth login`), Node LTS, Python 3, `uv`, Godot 4 (estable), Blender (estable), Claude Code y Antigravity.

Versiones comprobadas en el PC el 22-12-2026:

| Programa | Versión | Nota |
|---|---|---|
| Git | 2.53.0 | |
| GitHub CLI | 2.96.0 | Sesión iniciada y `gh auth setup-git` hecho |
| Node | 24.14.1 | |
| Python | 3.14.3 y 3.12.10 | `python` y `py` abren la 3.14 |
| `uv` | 0.14.0 | |
| Godot | 4.8 estable | La orden es `Godot_v4.8-stable_win64`: winget no pudo crear el alias `godot` sin permisos de administrador |
| Blender | 5.3.1 | No está en el PATH: `C:\Program Files\Blender Foundation\Blender 5.3\blender.exe` |
| Claude Code | 2.1.146 | No se instaló con winget |
| Antigravity | 2.38.0 | |

`scripts/windows/setup.ps1` los instala con winget, clona el repositorio en `Proyectos\TheEclipseOrder` (carpeta del usuario) y dice qué
tarjeta gráfica hay. Escrito el 22-12-2026 en el Mac. En Windows solo se ha probado `-Check`, que funciona; la instalación
completa sigue sin probar. En PowerShell, desde cualquier carpeta:

```powershell
irm https://raw.githubusercontent.com/shalev1204/TheEclipseOrder/main/scripts/windows/setup.ps1 -OutFile "$env:TEMP\teo-setup.ps1"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\teo-setup.ps1" -Check
powershell -ExecutionPolicy Bypass -File "$env:TEMP\teo-setup.ps1"
```

La segunda línea solo informa; la tercera instala. No inicia sesión en nada ni guarda claves. Claude Code instalado con winget no se
actualiza solo: `winget upgrade Anthropic.ClaudeCode`.

**En este PC no ejecute la tercera línea:** el script solo reconoce lo que ve winget, así que da por ausentes Node, Python 3.13 y Claude Code
e intentaría instalarlos aunque ya haya otra copia. Lo que falte se instala suelto: `winget install --id <Id> --exact --source winget`.

## 2. Código
- Hecho (22-12-2026): `shalev1204/TheEclipseOrder` está en `C:\Proyectos\TheEclipseOrder`, junto a los demás proyectos del PC, y no en la
  carpeta del usuario que usa el script por defecto (se cambia con `-Folder`). Las sesiones se abren ahí, para que se carguen las reglas.
- Hecho (22-12-2026): `scratch/` copiada del Mac por la red local (ilustraciones, grabados, capturas): 8.232 ficheros y 4.126.864.741 bytes,
  iguales en los dos equipos. No viaja con git: los cambios posteriores en un equipo no llegan al otro.
  Lleva material personal: `.gitignore` la excluye porque el repositorio es público.
- Hecho (22-12-2026): `AGENTS.md` tiene las reglas del juego nuevo; `CLAUDE.md` y `GEMINI.md` remiten a él.

## 3. Herramientas candidatas (revisar cada una antes de instalar, fijando la versión exacta)
| Herramienta | Para qué | Licencia | Última actividad (21-12) |
|---|---|---|---|
| `hi-godot/godot-ai` | Servidor MCP de Godot (declara Claude Code y Antigravity) | MIT | 20-12-2026 |
| `ahujasid/mcp-for-blender` (antes `blender-mcp`) | Claude controla Blender; ejecuta Python dentro de Blender | GPL-3.0 | 16-12-2026 |
| `Donchitos/Claude-Code-Game-Studios` | Plantilla de agentes y comandos para juegos | MIT | 9-11-2026 |
| `Coding-Solo/godot-mcp` | Otro servidor de Godot | MIT | 16-4-2026 (parado) |

Notas: la licencia GPL de la herramienta de Blender no afecta a lo que se crea con ella, pero **no se copia su código dentro del juego**.
Las bibliotecas de los reels (Jolt Physics, Terrain3D, Effekseer, Voxel Tools, Recast Navigation) son para Godot y se evalúan una a una.

## 4. Antigravity y Claude Code sobre la misma carpeta
Antigravity lee los servidores MCP de `.agents/mcp_config.json`, las habilidades de carpetas con `SKILL.md` y las reglas de `GEMINI.md`.
Claude Code usa `.mcp.json`, `CLAUDE.md` y sus plugins. Los dos pueden compartir carpeta si cada uno tiene su configuración.

## 5. Claves
No viajan con git. Hay que volver a configurar en Windows: Gemini, Cloudflare (`wrangler login`) y Supabase.
No guardarlas nunca en el repositorio, que es público.

## 6. Primer hito
Un proyecto Godot vacío dentro del repositorio con una escena 3D mínima, Blender conectado y un modelo exportado a Godot.

## 7. El PC (comprobado el 22-12-2026)
NVIDIA GeForce RTX 4060 Ti con 8 GB de VRAM (controlador 616.56) y 31 GB de RAM. Lo que sigue es una estimación; no se ha probado en el PC.
- **Cabe en local:** Godot 4, Blender, Hunyuan3D-2mini solo para la forma (modo de poca memoria, unos 6 GB), TripoSR (~6 GB),
  Qwen3-TTS 1.7B (~4 GB), ACE-Step 1.5 (se adapta a la memoria; 6 GB es viable) y SDXL en ComfyUI (10–20 s por imagen).
- **No cabe:** TRELLIS.2 (24 GB), Hunyuan3D 2.1 completo (10–29 GB), texturas de Hunyuan3D (12 GB o más) y FLUX (lento, solo comprimido).
- Cifras de fuentes de terceros: confirmar en las páginas oficiales antes de depender de ellas.

## 8. Colab como GPU en la nube (idea de un reel, comprobada)
- Existe el conector oficial `googlecolab/colab-mcp` (Google, abril de 2026), compatible con Claude Code. Solo admite un cliente a la vez.
- Google AI Pro incluiría unas 200 unidades de cómputo al mes (cifra de blogs, sin verificar). La GPU de 96 GB (G4, RTX PRO 6000) gasta unas
  10 unidades por hora: unas 20 horas al mes. La disponibilidad es dinámica: suelen dar T4 o L4 (24 GB, que ya cubre TRELLIS.2).
- Útil para trabajos por lotes que no caben en 8 GB. Hay que comprobar en la cuenta cuántas unidades hay y qué tarjetas toca,
  leer los términos de Colab y revisar el conector antes de instalarlo (`sogna-core:incorporar`).

## 9. Pendiente de la sesión conjunta (en este orden)
1. Hecho (21-12-2026): proyecto `TheEclipseOrder` (eu-west-1) creado en la cuenta de Supabase de la Orden.
2. Hecho (21-12-2026): proyecto de Silvia movido a esa organización, con los datos y la web comprobados.
3. Hecho (22-12-2026): esquema aplicado, `web/hub/js/cloud-config.js` y `web/_headers` rellenados. El conector de Supabase de Claude
   no se reconecta de momento: se trabaja por el navegador.
4. Cloudflare (cuenta de la Orden): proyecto nuevo con `wrangler deploy`, solo cuando haya algo que mostrar. `wrangler pages project create`
   publica `web/` por sorpresa: no usarlo.
5. GitHub: lo que corresponda (el repositorio de Silvia ya es privado; este sigue público).
6. Configurar el PC. Hecho (22-12-2026): programas, repositorio y `scratch/`. Falta: Claude Code (plugins, habilidades, servidores MCP) y
   Antigravity (`.agents/mcp_config.json`, habilidades, `GEMINI.md`).
