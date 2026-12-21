# Configuración de Windows para TheEclipseOrder.TTT

Decisión del 21-12-2026: el juego nuevo se hará en **Godot 4** (3D, GDScript), con Blender para los modelos. Nada de esto está
instalado ni revisado todavía: es la lista de lo que hay que hacer en la primera sesión en el PC.

## 1. Programas
Git, GitHub CLI (`gh auth login`), Node LTS, Python 3, `uv`, Godot 4 (estable), Blender (estable), Claude Code y Antigravity.

## 2. Código
- Clonar `shalev1204/TheEclipseOrder.TTT`.
- Copiar aparte la carpeta `scratch/` del Mac (unos 3,9 GB: ilustraciones, grabados, capturas); no viaja con git.
- Reescribir `CLAUDE.md`, `AGENTS.md` y `GEMINI.md`: todavía hablan del regalo de Silvia.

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
