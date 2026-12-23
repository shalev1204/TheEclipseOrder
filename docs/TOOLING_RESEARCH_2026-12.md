# Investigación de herramientas gratuitas (21-12-2026)

Resultado de cinco investigaciones en paralelo. Las licencias y los límites cambian: antes de usar algo en el juego final,
volver a leer la página oficial. Lo marcado «sin verificar» no se pudo confirmar en la fuente.

## Decisiones tomadas
- Motor: **Godot 4** (última estable el 10-12-2026: 4.8; base prudente: 4.7.2; fijar la versión en el repositorio).
- Alcance realista: aventura de puzles con historia, de 3 a 5 horas, un centro y tres regiones (una por torre), unos 12–18 puzles.
  Un RPG con combate y mundo abierto no cabe en un desarrollador en solitario. Estimación: 14–20 meses.
- Arte: estilizado (poco polígono o pintado a mano), paleta cerrada, una guía de estilo de una página antes de generar nada.

## Trampas de licencia
| Qué | Problema |
|---|---|
| Hunyuan3D 2.1 | La licencia excluye la UE, el Reino Unido y Corea del Sur: **no se puede usar desde España**. |
| TRELLIS.2 | MIT, pero pide una tarjeta NVIDIA de 24 GB. |
| Tripo y Meshy (gratis) | Salidas públicas con CC BY o «no comercial»: tratar como no comerciales. |
| Suno y ElevenLabs (gratis) | Solo uso no comercial. |
| MusicGen, XTTS-v2, F5-TTS | Pesos no comerciales. |
| Freesound | Solo CC0 y CC BY; nunca CC BY-NC. |
| Quaternius | Uso comercial gratis, pero no es CC0: no se pueden revender los modelos. |
| blender-mcp / mcp-for-blender | GPL-3.0: usarlo como herramienta, no copiar su código al juego. |
| Lyria y Gemini (música, imágenes, voz) | Google no reclama la propiedad, pero no hay una cláusula comercial explícita. |
| Claude Pro y Max | Los términos de consumidor (8-10-2025, §11) prohíben «fines comerciales o de negocio» según la página leída. **Sin resolver: preguntar a Anthropic por escrito**; alternativa: créditos de API o términos comerciales. |
| Antigravity | No se puede usar su sesión desde Claude Code ni desde otras herramientas (términos §6). Cada uno trabaja en su carpeta o rama. |
| Steam | Hay que declarar el contenido de IA que ve u oye el jugador (arte, audio, texto, voces). Las herramientas de desarrollo, como asistentes de código, quedan fuera. |

## Pila recomendada
**3D y arte:** Blender (glTF y Rigify), Poly Haven y ambientCG (CC0), Quaternius (leer cada pack), Mixamo para animaciones humanoides
(releer su FAQ), Terrain3D y Sky3D, Jolt (ya integrado en Godot), GPUParticles3D (Effekseer, sin verificar su actividad).
**Audio:** Godot (buses y `AudioStreamInteractive`), Sonniss GDC (efectos), Freesound (CC0 y CC BY, con lista de créditos),
ACE-Step 1.5 en local para música, Gemini TTS o Qwen3-TTS (Apache-2.0) para voces, Audacity, jsfxr.
**Godot y agentes:** godot-ai (MCP, MIT, activo), gdUnit4 (pruebas por línea de órdenes), gdtoolkit (lint y formato), Dialogue Manager
(diálogos en texto; la 4.3.0 pide Godot 4.8), Phantom Camera, LimboAI (árboles de comportamiento; 1.9 pide 4.8),
traducciones `.po` o CSV (inglés y español), GodotSteam (ahora en Codeberg; el repositorio de GitHub se archivó el 12-12-2026).
Mandos de personaje, misiones, guardado: escribirlos en GDScript con recursos y JSON.

## Reparto de las dos suscripciones
- **Claude:** código de Godot, arquitectura, pruebas, habilidades, ganchos y subagentes. Mantener `CLAUDE.md` corto (menos de 200 líneas).
- **Google AI Pro:** fábrica de medios (Flow para vídeo e imágenes, Flow Music, la app de Gemini para arte conceptual) y Antigravity como segundo programador.
  Su cuota se renueva cada 5 horas con tope semanal, pero hay quejas de bloqueos de varios días: no depender de ella para lo crítico.
- Apuntar de qué herramienta y de qué día sale cada recurso (para el formulario de Steam y por si hay dudas de derechos).
- Gemini CLI dejó de servir al plan Pro el 18-6-2026 (lo sustituye la CLI de Antigravity). Chatterbox TTS se retiró en agosto de 2026.

## Negocio
Steam cuesta 100 dólares por aplicación. Precio razonable: 14,99–19,99 dólares. Hacen falta unos 5–10 mil deseados antes del lanzamiento
(cifra poco fiable) y una demo pulida. Revisar la marca «The Eclipse Order and the Three Towers» en USPTO y EUIPO (clases 9 y 41) antes de gastar en imagen.
Derechos de autor: se protege la historia, el código y lo retocado a mano; el arte y la música sin intervención humana quizá no.

## Riesgos principales
1. Crecer hasta un RPG. 2. Agotamiento (Blue Prince tardó 8 años). 3. Rechazo o falsas acusaciones por IA: documentar y retocar a mano lo visible.
4. Poca visibilidad sin deseados. 5. Arte incoherente y código generado frágil: guía de estilo, pruebas e integración continua.

## Qué reutilizar del juego de Silvia
Casi directo: biblia de historia, lógica de los puzles, diálogos del Wire (revisando el tono). Rehacer: todo el código de Three.js y la interfaz web.
Fuera: lo personal del regalo. Revisar antes de reutilizar las imágenes y la música generadas (licencia, calidad, declaración en Steam).

## Publicaciones de Instagram (leídas el 23-12-2026)
Guardadas a petición del Operador. Leídas por textos, imágenes y subtítulos, sin escuchar el audio. Son ideas, no un plan del juego.

| Publicación | Qué enseña | Para este juego |
|---|---|---|
| [netsin_ai, 9-12](https://www.instagram.com/p/DgvG6T6K7kN/) | Jolt, Terrain3D, Effekseer, Voxel Tools y Recast. Otros cinco sin nombrar | Ver «Bibliotecas» |
| [noorxai.official, 1-12](https://www.instagram.com/p/DgaQurXBb6q/) | Los mismos cinco | Ver «Bibliotecas» |
| [many.talks.biz, 7-12](https://www.instagram.com/p/Dgh0T2_KxNa/) | Narrativa en cuatro pasos: algo en juego, gran pregunta, giro y nuevo gancho | Sirve la idea. Sobran su *skill* y Pozy, que publica vídeos |
| [technology, 6-11](https://www.instagram.com/p/DfYoe3GDUDm/) | Sumiro, juego 3D hecho con IA «en 24 horas» (dato del autor, sin verificar) | Sirve el método; usa Three.js |
| [gittrend.io, 23-8](https://www.instagram.com/p/DcY6-PRji1y/) | `img2threejs`: de una foto a un modelo 3D escrito en código | Sirve el método; no se instala |
| [tunestechtips, 23-10](https://www.instagram.com/p/De0cO6lCUrG/) | Claude modela, pinta y anima en Blockbench con un complemento | No encaja: estilo de bloques |

**Bibliotecas:** Jolt ya está activado en `game/`. Terrain3D 1.1.0 (MIT) admite Godot 4.8 y solo interesa si hay grandes exteriores. Effekseer
puede esperar, porque Godot trae partículas. Voxel Tools no encaja. Recast sobra, porque Godot trae navegación.

**`img2threejs`** (`img2threejs/img2threejs`, 2.5.0, Apache-2.0): produce Three.js, no Godot, y su instalador declara solo macOS y Linux. Sus vías
para obtener GLB pasan por servicios externos: Hyper3D, Tripo (gasta créditos) o TRELLIS alojado.

**Blockbench** (`jasonjgardner/blockbench-mcp-plugin`, GPL-3.0): solo si algún día se quiere un estilo de bloques. Su código no se ha revisado.

### Catálogo por utilidad (23-12-2026)
Reúne lo que sale de las seis publicaciones y lo que se encontró al investigarlas. «Puede servir» no es una aprobación: antes de instalar, se revisa.

| Herramienta | Estado | Cuándo o por qué |
|---|---|---|
| Jolt | **Ya sirve** | Activado en `game/` |
| `gdtoolkit` 4.8.0 | **Ya sirve** | Instalado y probado |
| Método de Sumiro e `img2threejs` | **Ya sirve** | Probado con el astrolabio, salvo conceptos, personajes y tramo jugable |
| Terrain3D 1.1.0 (MIT) | Puede servir | Si hay grandes exteriores. Declara Godot 4.5 a 4.8 |
| Dialogue Manager 4.3.0 (MIT) | Puede servir | Al escribir diálogos. Declara Godot 4.6 o posterior |
| Phantom Camera 0.12.1.1 (MIT) | Puede servir | Si la cámara pide transiciones complejas. Compatibilidad con 4.8 sin confirmar |
| Effekseer para Godot 1.80.5.1 (MIT) | Puede servir | Si las partículas de Godot no bastan. Su última versión corrige un fallo con 4.7; con 4.8, sin confirmar |
| `alexmeckes/godot-claude-skills` (MIT) | Puede servir | Guías de sombreadores y escenas. Pensadas para otro servidor MCP, no para `godot-ai` |
| `Donchitos/Claude-Code-Game-Studios` 1.3.0 (MIT) | Puede servir | 49 agentes y 75 habilidades: mucho para una persona. Su autor dice que la vía de Godot está sin demostrar |
| `gdUnit4` 6.2.3 y GUT 9.7.1 | Esperar | Ninguno declara Godot 4.8 en su versión estable. Mientras, `godot-ai` trae pruebas |
| Voxel Tools 1.7 (MIT) | Descartado | Mundos excavables. Esa versión es un Godot propio basado en 4.7 |
| Recast | Descartado | Godot ya trae navegación |
| `img2threejs`, como programa | Descartado | Produce Three.js |
| `lovisdotio/video-to-game` | Descartado como programa | Produce Three.js y usa fal, de pago. Sirve su forma de comprobar |
| Blockbench y su complemento | Descartado | Estilo de bloques |
| Story Loop y Pozy | Descartado | La idea ya está apuntada; Pozy publica vídeos |
| Flux, GPT Image y Tripo | Descartado | No entran en las suscripciones que hay |

**Sin averiguar:** los cinco repositorios que netsin_ai no nombra (texturas, animación de personajes, modelos más rápidos, terreno procedural y motor
propio), porque pide un comentario público. Tampoco se ha leído el hilo original de Sumiro en X, sino sus capturas.

### Método que se puede aprovechar con lo ya instalado
1. **Una referencia visual única** que mande sobre todo lo demás (Sumiro).
2. **Imágenes de concepto por lugar** antes de modelarlo, y cuatro vistas de cada personaje (Sumiro).
3. **Lista de detalles antes de modelar:** remaches, biseles, grabados y desgaste. Cada uno acaba en una pieza o un material (`img2threejs`).
4. **Modelar por pasadas:** volumen, estructura, forma, material, superficie y luz. En cada una se compara la imagen con la referencia (`img2threejs`).
5. **Piezas móviles con su eje bien puesto** desde el principio, para puertas, anillos y mecanismos (`img2threejs`).
6. **Un tramo jugable antes de construir más;** después, jugar, apuntar fallos, corregir y repetir (Sumiro).
7. **Cada capítulo cierra una pregunta y abre otra** (many.talks.biz).
8. **Separar lo observado de lo inventado** al partir de una referencia, y comprobar aparte el aspecto y el funcionamiento (`video-to-game`, el
   proyecto que inspiró Sumiro; leído en un artículo, no en su código).
9. **Probar con mandos reales,** no cambiando valores por dentro, e incluir el fallo y el reinicio (`video-to-game`).

### Prueba del método (23-12-2026)
Un astrolabio de latón hecho con Claude Opus 5.6 y Blender 5.3.1, a partir de `web/assets/items/item_astrolabe.png` del juego original.
- **Resultado:** `game/models/astrolabe.glb`, 36.000 triángulos, con anillos, alidada y plomada que se mueven por separado. Se ve en
  `game/tests/astrolabe_test.tscn` y la gráfica tarda unos 0,5 ms por fotograma. Es una prueba, no una pieza decidida del juego.
- **Funciona:** la lista de detalles, las pasadas y los ejes puestos desde el principio.
- **Por mejorar:** en Godot, el grabado y el cardenillo se ven menos que en la referencia, y el modelo con sus texturas ocupa unos 50 MB.
- **Aprendido:** el metal necesita un entorno que reflejar (`game/tests/studio.hdr`, generado por código). Las texturas se hornean con Blender
  sin ventana, porque con ventana se cerró una vez a mitad.
