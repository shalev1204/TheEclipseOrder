# Configuración de Windows para TheEclipseOrder

Decisión del 21-12-2026: el juego nuevo se hará en **Godot 4** (3D, GDScript), con Blender para los modelos. Nada de esto está
instalado ni revisado todavía: es la lista de lo que hay que hacer en la primera sesión en el PC.

## 0. Premisa (21-12-2026)
El juego es solo para el Operador y no se vende (no hay decisión sobre ello). Hunyuan3D se usa igualmente. Las licencias no comerciales
no bloquean nada, pero conviene apuntar de qué herramienta y de qué día sale cada recurso generado, por si algún día se vende.
Hasta que el PC esté configurado y listo, no se hace diseño ni planes.

## 1. Programas
Git, GitHub CLI (`gh auth login`), Node LTS, Python 3, `uv`, Godot 4 (estable), Blender (estable), Claude Code y Antigravity.

`scripts/windows/setup.ps1` los instala con winget, clona el repositorio en `Proyectos\TheEclipseOrder` (carpeta del usuario) y dice qué
tarjeta gráfica hay. Escrito el 22-12-2026 en el Mac y **sin probar en Windows**. En PowerShell, desde cualquier carpeta:

```powershell
irm https://raw.githubusercontent.com/shalev1204/TheEclipseOrder/main/scripts/windows/setup.ps1 -OutFile "$env:TEMP\teo-setup.ps1"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\teo-setup.ps1" -Check
powershell -ExecutionPolicy Bypass -File "$env:TEMP\teo-setup.ps1"
```

La segunda línea solo informa; la tercera instala. No inicia sesión en nada ni guarda claves. Claude Code instalado con winget no se
actualiza solo: `winget upgrade Anthropic.ClaudeCode`.

## 2. Código
- Clonar `shalev1204/TheEclipseOrder` (lo hace el script).
- Copiar aparte la carpeta `scratch/` del Mac (unos 3,9 GB: ilustraciones, grabados, capturas); no viaja con git.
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

## 7. El PC (a confirmar)
Tarjeta NVIDIA de 8 GB de VRAM, probablemente una RTX 4060 Ti (Administrador de tareas, Rendimiento, GPU).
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
6. Configurar el PC: programas, Claude Code (plugins, habilidades, servidores MCP) y Antigravity (`.agents/mcp_config.json`, habilidades, `GEMINI.md`).
