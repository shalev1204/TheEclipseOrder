# AGENTS.md — Reglas de The Eclipse Order and the Three Towers

Valen para Claude Code, Antigravity y cualquier otro agente. `CLAUDE.md` y `GEMINI.md` remiten aquí: si algo cambia, se cambia en este fichero.

## Qué es este proyecto
Un juego de aventura en 3D hecho con **Godot 4**, segunda vida de *Silvia's 23*, la caza del tesoro web que Carles (el Operador)
regaló en 2026. Se trabaja en un PC con Windows, con Claude Code y Antigravity.

- **Premisa:** el juego es para uso personal del Operador; no hay decisión de venderlo.
- **Coste:** solo herramientas gratuitas, más las suscripciones que ya tiene (Claude y Google AI Pro).
- **Estado:** el proyecto de Godot existe en `game/`, con una escena de prueba y sin nada del juego. Hasta que el PC esté
  configurado no se hacen planes ni diseño del juego: lo que toca es [docs/WINDOWS_SETUP.md](docs/WINDOWS_SETUP.md).
- **El juego original está cerrado** y vive en su propio repositorio privado, su web y su proyecto de Supabase. No se toca desde aquí.
- **Los dos juegos comparten cuentas, no recursos.** Este usa solo el proyecto de Supabase `TheEclipseOrder` (`sscfwtkbrozxvypijqfl`). El otro
  proyecto de esa organización y la web `the-eclipse-order.pages.dev` son del original: no se consultan, no se cambian y no se publica en
  ellos. No ejecute aquí el `wrangler pages deploy web` que citan los scripts heredados; la web de este juego, si la hay, llevará otro nombre.

## Trato
- Con el Operador, en español y de usted, directo y sin marketing. Distinga lo comprobado de lo supuesto.
- Ante una decisión real, pregunte con 2–4 opciones, la recomendada primero. Lo rutinario, decídalo y dígalo.
- No cree documentos que no se hayan pedido.

## Qué hay en el repositorio
| Carpeta | Qué es |
|---|---|
| `game/` | Proyecto de Godot 4.8 del juego nuevo. `game/addons/godot_ai/` es de terceros: no se edita |
| `docs/` | Historia, puzles y sistemas del juego original: material de partida, no un plan del juego nuevo |
| `web/` | Prototipo web del original (JavaScript, Three.js). Sirve de referencia; el juego nuevo no se construye sobre él |
| `assets/`, `puzzles/` | Ilustraciones, glifos y datos del original |
| `scripts/` | Herramientas del original (audio, mapas, páginas impresas). `scripts/windows/setup.ps1` prepara el PC |
| `supabase/` | Esquema del guardado en la nube del prototipo web |
| `scratch/` | Pruebas y material de trabajo. Solo en local: git lo ignora |

Para la historia, empiece por [docs/CANONICAL_LORE_AND_VOCABULARY_AUDIT.md](docs/CANONICAL_LORE_AND_VOCABULARY_AUDIT.md);
para las herramientas de Godot, por [docs/TOOLING_RESEARCH_2026-12.md](docs/TOOLING_RESEARCH_2026-12.md).

Estos ficheros describen el regalo de Silvia (páginas impresas, fechas, entradas, estaciones) y **no mandan aquí**:
`PROJECT_MASTER.md`, `docs/GAME_MASTER_GUIDE.md`, `docs/guide/`, `.agents/rules/user-preferences.md`, `.cursorrules` y `.cursor/`.
Si contradicen a este fichero, prevalece este.

## Historia y textos
- El texto para el jugador va en **inglés**: claro, natural, de novela, con vocabulario sencillo.
- Mientras el Operador no decida otra cosa, se conservan los nombres del original: The Eclipse Order (◐, 22:22), The Cartographer, The Oracle,
  The Mirror Speaker, The Alpine Observatory, The Sandstone Sanctuary, The Stage Tower y The Vault of the Grand Eclipse.
- GitHub comprueba los términos descartados con `scripts/audit/lint_lore_and_vocabulary.py`.
- Lo personal del regalo queda fuera del juego nuevo.

## Gustos del Operador, aprendidos en el primer juego
- Instrucciones claras antes que dificultad: cada regla se enseña dentro del juego.
- Todo movimiento suave, con respuesta al gesto y sensación de recompensa. La cámara no tiembla.
- Estética de grabado renacentista (Da Vinci, Kepler, Durero), trabajada; nada de formas básicas sin detalle.
- Títulos cortos y limpios: *The Astrolabe*, no *The Astrolabe of Distant Light*.
- El jugador resuelve; los personajes acompañan y no dan la solución.

## Cómo se trabaja
- Cambios mínimos y con motivo. Lea el código y quién lo usa antes de tocarlo. Sin dependencias nuevas si lo que hay ya lo cubre.
- Código de Godot en **GDScript**. Al cambiarlo, pase `gdlint` y `gdformat --check` a esos ficheros, nunca a `game/addons/`; `gdformat` sin `--check`
  los reescribe.
- Nada está hecho sin prueba: diga qué orden ejecutó y qué salió. Si no pudo comprobarlo, dígalo.
- Al cambiar textos o documentos: `python scripts/audit/lint_lore_and_vocabulary.py`. Al cambiar `web/`: `python scripts/web/offline_list.py`.
  (En Mac y Linux, `python3`.)
- Pruebas y borradores, en `scratch/`; nunca en la raíz.
- Cada recurso generado con IA se apunta con su herramienta y su fecha.
- Claude Code y Antigravity no editan los mismos ficheros a la vez.

## Herramientas de terceros
Antes de instalar un servidor MCP, un plugin, un addon o un repositorio ajeno: revise su origen y su código, fije la versión exacta y
pida el visto bueno del Operador. Las candidatas están en `docs/WINDOWS_SETUP.md`. Aprobadas el
22-12-2026: `godot-ai` 4.6.2 y el servidor oficial de Blender Lab 1.0.3; el 23-12-2026, `gdtoolkit` 4.8.0.
Pasar a otra versión exige otra revisión: no pulse **Update** en el panel de Godot AI.

Con `godot-ai`: abra Godot desde el menú Inicio antes de usar Claude, y no edite a mano una escena abierta en el editor, porque al guardarla
desde la herramienta se pierden sin aviso los cambios hechos fuera.

Con Blender: ábralo con `scripts/windows/blender-mcp.ps1` y ciérrelo al terminar; mientras está abierto, cualquier programa del PC puede
ejecutar código en él. No use las herramientas acabadas en `_for_cli`.

## Git
- Commit y push, solo con orden textual del Operador. Stage por rutas concretas, nunca `git add .`.
- Prohibido siempre: push forzado, `reset --hard`, `clean -f` y `--no-verify`.
- Los mensajes de commit explican el porqué, en frases completas.

## Secretos y datos
- **El repositorio es público.** Nada de claves, contraseñas, correos, cartas, fotos personales ni partidas de Silvia.
- No lea ni muestre `.env*`, `credentials.json` ni otros ficheros de claves; nombre la variable, nunca su valor.
- La clave de `web/hub/js/cloud-config.js` es la pública de Supabase y puede estar ahí. Una clave secreta o `service_role`, jamás.
- Publicar una web, borrar datos, gastar dinero o escribir a terceros: solo con el sí del Operador, cada vez.
