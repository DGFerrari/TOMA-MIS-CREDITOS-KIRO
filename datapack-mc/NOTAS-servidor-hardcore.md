# Pendiente: servidor hardcore con reinicio de mundo

Idea: servidor para 2 jugadores. Cuando uno muere, ambos ven la cinemática del muerto y la partida se reinicia en un mundo nuevo.

## Reparto
- Datapack: muerte compartida (todos espectan la cámara del muerto) y, al terminar, escribe un marcador en consola (p. ej. `[RESET]`).
- Script externo (PowerShell o Python, ~50 líneas) que arranca el servidor y lee su consola. Al ver `[RESET]`:
  1. `stop` al servidor.
  2. Renombrar `world` (backup) o borrarlo.
  3. Dejar `level-seed=` vacío en `server.properties` (semilla aleatoria).
  4. Copiar el datapack a `world/datapacks`.
  5. Volver a arrancar.

## Decisiones
- Recomendado: servidor vanilla 26.3 + script (los plugins de Paper tardan en actualizarse).
- Alternativa: Paper + Multiverse-Core / plugin propio.
- Con `hardcore=true` al morir se queda en espectador; da igual porque el mundo se reinicia.
- Falta saber: ¿servidor en el PC o en un hosting?
