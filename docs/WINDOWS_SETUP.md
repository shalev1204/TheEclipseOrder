# Configuración de Windows para TheEclipseOrder

Decisión del 21-12-2026: el juego nuevo se hará en **Godot 4** (3D, GDScript), con Blender para los modelos.

**Estado (22-12-2026):** los programas están instalados, el repositorio clonado y `scratch/` copiada. El proyecto de Godot está en `game/` y
`godot-ai` instalado y probado (3). El servidor de Blender (3) y el primer hito (6) también están hechos. Siguen pendientes
marcar la carpeta como de confianza en Antigravity (4) y la clave de Gemini (5).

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
| `hi-godot/godot-ai` | Servidor MCP de Godot (declara Claude Code y Antigravity). **Instalado: 4.6.2** | MIT | 20-12-2026 |
| `lab/blender_mcp` (projects.blender.org) | Servidor MCP oficial de Blender Lab. **Instalado: 1.0.3** | GPL-3.0 | 29-9-2026 |
| `ahujasid/mcp-for-blender` (antes `blender-mcp`) | **Descartado** el 22-12-2026 a favor del oficial | GPL-3.0 | 16-12-2026 |
| `Scony/godot-gdscript-toolkit` | Revisar y dar formato al código GDScript. **Instalado: 4.8.0** | MIT | 13-12-2026 |
| `Donchitos/Claude-Code-Game-Studios` | Plantilla de agentes y comandos para juegos | MIT | 9-11-2026 |
| `Coding-Solo/godot-mcp` | Otro servidor de Godot | MIT | 16-4-2026 (parado) |

Notas: la licencia GPL de la herramienta de Blender no afecta a lo que se crea con ella, pero **no se copia su código dentro del juego**.
Las bibliotecas de los reels (Jolt Physics, Terrain3D, Effekseer, Voxel Tools, Recast Navigation) son para Godot y se evalúan una a una.

### `godot-ai` 4.6.2 (aprobado e instalado el 22-12-2026)
- **Revisión:** firma válida; el complemento y el paquete de Python coinciden con el código de la versión 4.6.2. Se leyeron las partes
  sensibles, no las 90.000 líneas ni sus dependencias. Puede ejecutar código con los permisos del usuario.
- **Origen:** `godot-ai-v4-plugin.zip` de la versión 4.6.2 en GitHub, SHA-256
  `3b47ea425873a76de25b67d1920913290d5ac59dafdf6a3f84046e53d436b9b3`.
- **Ajustes que no viajan con git:** variable de usuario `GODOT_AI_DISABLE_TELEMETRY=true` y, en los ajustes del editor de Godot,
  `godot_ai/telemetry_enabled` y `godot_ai/auto_reconfigure_clients` en `false`, `godot_ai/mcp_client_scope` en `project` y
  `vision_routing/enabled` en `false` (si se activara con Gemini, enviaría capturas usando `GOOGLE_API_KEY`).
- **Con la app de escritorio de Claude:** `%LOCALAPPDATA%\godot-ai` tiene que existir antes de que Claude arranque el servidor, y Godot se
  abre desde el menú Inicio. Si no, la conexión puede fallar (`hi-godot/godot-ai#1432`, sin resolver a 22-12-2026).
- **Prueba:** con el editor abierto, una conexión con la orden de `.mcp.json` vio 47 herramientas y leyó los nodos de `main.tscn`.
  El 23-12-2026, `godot-ai` y `blender` respondieron ya cargados en una sesión de Claude Code, con Godot abierto después de Claude.

### Blender Lab MCP 1.0.3 (aprobado e instalado el 22-12-2026)
- **Por qué este:** es el oficial, más pequeño y sin telemetría en el código leído. `mcp-for-blender` 2.7.0 trae telemetría activada, muchos
  servicios externos y un fallo abierto en su modo seguro (`ahujasid/mcp-for-blender#447`).
- **Origen:** `mcp-1.0.3.zip`, SHA-256 `a7a9da816192502e5a0a202a396444e266b47d8fc4f74ad4698048bd43040707`, igual a su código. El servidor se
  toma del commit `2cea8d566dde07fbac28a61d698909d69724e853`; `.mcp.json` limita sus dependencias a lo publicado antes del 22-12-2026.
- **Uso:** `powershell -ExecutionPolicy Bypass -File scripts\windows\blender-mcp.ps1` abre Blender con el servidor en marcha. El arranque
  automático y el acceso en línea de Blender quedan desactivados; el lanzador permite el acceso solo mientras esa ventana está abierta.
- **Riesgos:** ejecuta Python con los permisos del usuario, y el puerto `127.0.0.1:9876` no pide contraseña.
- **Herramientas `_for_cli`:** no usarlas; en Windows hay avisos de que se quedan colgadas (`lab/blender_mcp#82`). No se han probado.
- **Primera vez en otro PC:** la descarga tardó un minuto y medio, y puede agotar la espera de Claude Code. Después arranca en unos 2 segundos.
- **Prueba:** 26 herramientas; se creó un modelo, se exportó a `game/models/test_model.glb` y Godot lo muestra en `main.tscn`.

### `gdtoolkit` 4.8.0 (aprobado e instalado el 23-12-2026)
- **Revisión:** el paquete de PyPI es igual al código de la versión 4.8.0; sin conexiones ni telemetría en lo leído. No se leyó el código de sus
  dependencias. SHA-256 del paquete: `b11d8fe5549d1b31361e323d51d5a5bb359010c12f3a3472c3c838fb0eee90fb`.
- **Instalación:** `uv tool install gdtoolkit==4.8.0 --exclude-newer 2026-12-14T00:00:00Z --no-build`. Queda aislado y no viaja con git.
- **Riesgo:** un fichero `gdlintrc` o `gdformatrc`, en la carpeta o en las superiores, puede ejecutar código. No aceptar uno ajeno sin leerlo.
- **Prueba:** `gdlint` y `gdformat` dan por bueno un script que Godot 4.8 también acepta, y detectan los errores de otros dos.

## 4. Antigravity y Claude Code sobre la misma carpeta
Antigravity lee los servidores MCP de `.agents/mcp_config.json`, las habilidades de carpetas con `SKILL.md` y las reglas de `GEMINI.md`.
Claude Code usa `.mcp.json`, `CLAUDE.md` y sus plugins. Los dos pueden compartir carpeta si cada uno tiene su configuración.

- Hecho (23-12-2026): `.agents/mcp_config.json` con `godot-ai` y `blender`, en las mismas versiones que `.mcp.json`. Los dos arrancan con esa
  configuración; no se ha probado dentro de Antigravity.
- **Falta, y lo hace el Operador:** abrir la carpeta en Antigravity y pulsar **Trust**. Hasta entonces, la aplicación no carga los servidores
  del proyecto. Si no aparecen después, la alternativa es la configuración global, `~/.gemini/config/mcp_config.json`.
- **Reglas:** Antigravity carga `AGENTS.md` y `GEMINI.md` por sí solo. Según su documentación, descarta `.agents/rules/user-preferences.md`, del
  juego anterior, porque no lleva la cabecera que exige.
- **Habilidades:** el proyecto no tiene ninguna y de momento no la necesita.

## 5. Claves
No viajan con git. Supabase, hecho (23-12-2026). Cloudflare, sin conectar a propósito: el juego nuevo aún no tiene web. Falta Gemini.

- **Supabase:** conexión `supabase-juego`, solo en esta carpeta de este PC, limitada con `project_ref` a `TheEclipseOrder`. Comprobado:
  `get_project_url` devuelve `sscfwtkbrozxvypijqfl` y no hay herramientas para listar proyectos ni organizaciones. Puede escribir y borrar en
  ese proyecto: solo con orden del Operador.
- **Conectores generales de claude.ai:** los de Supabase y Cloudflare llegan a toda la cuenta y están prohibidos aquí en
  `.claude/settings.local.json`, que no va en git. En otro PC hay que repetir las dos cosas.
- **Wrangler:** no ejecutar `wrangler login` para la Orden en este PC sin separar antes las cuentas. Guarda una sola sesión por usuario de
  Windows, y la actual es del proyecto Conversor.

No guardar nunca claves en el repositorio, que es público.

## 6. Primer hito
Un proyecto Godot vacío dentro del repositorio con una escena 3D mínima, Blender conectado y un modelo exportado a Godot.

- Hecho (22-12-2026): proyecto en `game/` con `main.tscn`; Godot 4.8 la dibuja con Forward+ en la RTX 4060 Ti.
- Hecho (22-12-2026): Blender conectado y modelo de prueba (la cabeza de mono que trae Blender) exportado en glTF e importado en Godot.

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
3. Hecho (22-12-2026): esquema aplicado, `web/hub/js/cloud-config.js` y `web/_headers` rellenados. Conexión limitada: ver la sección 5.
4. Cloudflare (cuenta de la Orden): proyecto nuevo con `wrangler deploy`, solo cuando haya algo que mostrar. `wrangler pages project create`
   publica `web/` por sorpresa: no usarlo.
5. GitHub: lo que corresponda (el repositorio de Silvia ya es privado; este sigue público).
6. Configurar el PC. Hecho (22-12-2026): programas, repositorio, `scratch/` y `godot-ai` en Claude Code. `blender` y la configuración de
   Antigravity también. Falta: marcar la carpeta como de confianza en Antigravity.
