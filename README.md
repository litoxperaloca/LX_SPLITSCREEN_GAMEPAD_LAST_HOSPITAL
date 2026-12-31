# LX Last Hospital Split-Screen + Gamepad [B42]

Parche de [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405) para dos jugadores en la misma PC, con un mando cada uno. Necesita ese mod y ZombieBuddy, y va después de ellos. No se redistribuye nada del original: sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

## De a dos

El jugador 1 es el protagonista y el 2 lo acompaña.

| Cuándo | Qué pasa |
|---|---|
| Entra el jugador 2 | Aparece al lado del 1. Puede entrar cuando termina la primera escena del hall. |
| En una escena | Las dos mitades muestran lo mismo. Los dos están protegidos y los dos mandos sirven para los diálogos y los minijuegos. |
| Al terminar | Cada uno vuelve a donde estaba. Si la escena llevó al 1 a otro lado, el 2 aparece junto a él. |
| X en un objetivo (jugador 2) | Llama al jugador 1, si está a menos de 14 casillas y en el mismo piso. |
| X mantenida (jugador 2) | Vuelve con el jugador 1, si está lejos o en otro piso. |
| El jugador 2 está por morir | Vuelve en sí al lado del 1. El jugador 1 conserva la escena del original. |
| Lo que hace falta para salir | Cuenta lo que lleve cualquiera de los dos, menos el uniforme: ese lo tiene que llevar el 1. |
| Soldados y francotiradores | Van contra el jugador más expuesto. |
| Antes de la noche libre | Ninguno de los dos sale a la calle. |

Con un solo jugador la historia es la del original.

## Con otros mods

El original duerme las tareas de los demás mods mientras cuenta la historia. Siguen despiertos los LX que arreglan pantalla partida, mandos o rendimiento: LX_SplitAim, LX_CoopFixes, LX_BetterPerformanceOnLowPCs, LX_LogFixes, LX_GunworksSplit, LX_RasBodySplit, LX_HeliPackSplit, LX_SPLITSCREEN_*. Los que traen gente o necesidades (Amy, Bandits, taxi, Lifestyle) descansan, como quiere el autor. En las escenas la ayuda de puntería de LX_SplitAim se apaga, porque el stick derecho es la mano, y después vuelve a como estaba.

## Cómo está hecho

- `42/media/lua/**/LH1993_*.lua`: parches de texto sobre los archivos del original. Los genera `_claude_work/scripts/gen_lasthospital_split.py`; no se editan a mano.
- `LXLH_Core.lua`: quién es el protagonista en cada momento, el dibujo en cada mitad, a quién persiguen y qué mods no descansan.
- `LXLH_Rhythm.lua`: un solo enganche para sus tareas, las luces, los textos y las imágenes que se sueltan.
- `LXLH_Scene.lua`: las escenas de a dos y LX_SplitAim.
- `LXLH_Pads.lua`: los mandos y el botón X del jugador 2.
- `LXLH_Mate.lua`: lo que le pasa al jugador 2 fuera de las escenas.
- `java-src`: suelta de la placa de video las imágenes de las escenas que ya terminaron y evita que los reflectores obliguen a recalcular la luz en todos los cuadros.
- `LXLH_Patch.lua`, `LXLH_Notice.lua`, `LXLH_Target.lua` y `Translate/*/UI.json` también son generados.

## Compilar y probar

Desde `_claude_work`:

    python scripts/gen_lasthospital_split.py
    bash scripts/build_javamod.sh LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL
    bash scripts/test_lasthospital_split.sh
    bash scripts/test_java_mod.sh LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL LastHospitalTest

La tercera corre también el original sin parches, donde los errores se tienen que reproducir, y compara la historia de un solo jugador con y sin el mod.

## Límites

- Probado solo fuera del juego. Falta verlo en partida: cámaras, animaciones, texturas y cuadros por segundo reales.
- Esconderse, la cobertura del puente y subir la escalera son del jugador 1.
- El original solo trae inglés y ruso.
