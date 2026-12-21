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
