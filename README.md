# LX Last Hospital Split-Screen + Gamepad

![LX Last Hospital Split-Screen + Gamepad](42/poster.png)

`Project Zomboid B42.21+` · `v0.1.0` · `CC0`

[English](#english) · [Español](#español) · [Русский](#русский)

## English

Splitscreen / split screen / local couch co-op and controller / gamepad patch for Last Hospital, on Project Zomboid Build 42 (B42). Two players, one PC, a controller each.

Last Hospital tells its story to one player. In split-screen it kept mixing up who the hero was, and player 2 was left out of the scenes.

### What it does

- **Scenes for both** — Both halves show the same scene, both players are protected while it lasts, and both controllers work in dialogues and small games.
- **Player 1 leads, player 2 helps** — Player 2 presses X on a goal to call player 1, or holds X to go back to player 1.
- **Player 2 stays in the story** — Never left behind when the story moves, and comes round next to player 1 instead of dying before the ending.
- **Everything on your own half** — Tasks, tips, the countdown and the sights.
- **Danger counts both** — Soldiers and snipers go for the more exposed player.
- **Less work per frame** — Searchlights recalculate the light less often, and pictures of finished scenes leave video memory.
- **LX Split Aim and LX Co-op Fixes keep working** — The original puts other mods to sleep during the story. These stay awake.

**Early version:** tested outside the game so far. If something breaks, tell me in which scene. Hiding, taking cover on the bridge and climbing the ladder are for player 1 only.

**Requires:** [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853). **Load it AFTER** Last Hospital and ZombieBuddy.

First launch: ZombieBuddy asks you to approve this mod's JAR by its SHA-256 before loading it. That is normal.

**Install:** Subscribe, enable it under Mods and start a NEW game in Last Hospital. Add player 2 when the first scene in the hall ends.

Nothing of Last Hospital is redistributed: its files are read from your installed copy and patched in memory. With one player the story is the original one.

**License:** CC0 1.0 - public domain.

## Español

Parche de [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405) para dos jugadores en la misma PC, con un mando cada uno. Necesita ese mod y ZombieBuddy, y va después de ellos. No se redistribuye nada del original: sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

### De a dos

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

### Con otros mods

El original duerme las tareas de los demás mods mientras cuenta la historia. Siguen despiertos los LX que arreglan pantalla partida, mandos o rendimiento: LX_SplitAim, LX_CoopFixes, LX_BetterPerformanceOnLowPCs, LX_LogFixes, LX_GunworksSplit, LX_RasBodySplit, LX_HeliPackSplit, LX_SPLITSCREEN_*. Los que traen gente o necesidades (Amy, Bandits, taxi, Lifestyle) descansan, como quiere el autor. En las escenas la ayuda de puntería de LX_SplitAim se apaga, porque el stick derecho es la mano, y después vuelve a como estaba.

### Cómo está hecho

- `42/media/lua/**/LH1993_*.lua`: parches de texto sobre los archivos del original. Son generados; no se editan a mano.
- `LXLH_Core.lua`: quién es el protagonista en cada momento, el dibujo en cada mitad, a quién persiguen y qué mods no descansan.
- `LXLH_Rhythm.lua`: un solo enganche para sus tareas, las luces, los textos y las imágenes que se sueltan.
- `LXLH_Scene.lua`: las escenas de a dos y LX_SplitAim.
- `LXLH_Pads.lua`: los mandos y el botón X del jugador 2.
- `LXLH_Mate.lua`: lo que le pasa al jugador 2 fuera de las escenas.
- `java-src`: suelta de la placa de video las imágenes de las escenas que ya terminaron y evita que los reflectores obliguen a recalcular la luz en todos los cuadros.
- `LXLH_Patch.lua`, `LXLH_Notice.lua`, `LXLH_Target.lua` y `Translate/*/UI.json` también son generados.

### Límites

- Probado solo fuera del juego. Falta verlo en partida: cámaras, animaciones, texturas y cuadros por segundo reales.
- Esconderse, la cobertura del puente y subir la escalera son del jugador 1.
- El original solo trae inglés y ruso.

## Русский

Патч разделённого экрана (splitscreen, split screen, локальный кооп) и геймпадов для Last Hospital, Project Zomboid Build 42 (B42). Два игрока, один ПК, у каждого свой геймпад.

Last Hospital рассказывает историю одному игроку. На разделённом экране мод путал, кто главный герой, а второй игрок не участвовал в сценах.

### Что делает

- **Сцены для двоих** — Одна сцена на обеих половинах, оба игрока защищены, работают оба геймпада.
- **Первый ведёт, второй помогает** — X у цели зовёт первого игрока, удержание X возвращает к нему.
- **Второй остаётся в истории** — Не отстаёт и не погибает до финала, а приходит в себя рядом с первым.
- **Всё на своей половине** — Задачи, подсказки, обратный отсчёт и прицелы.
- **Опасность для обоих** — Солдаты и снайперы выбирают более открытого игрока.
- **Меньше работы на кадр** — Свет пересчитывается реже, картинки прошедших сцен выгружаются из видеопамяти.
- **LX Split Aim и LX Co-op Fixes работают** — Оригинал усыпляет другие моды на время истории, эти остаются включены.

**Ранняя версия:** проверена пока только вне игры. Прятаться, укрываться на мосту и лезть по лестнице может только первый игрок.

**Требует:** [Last Hospital](https://steamcommunity.com/sharedfiles/filedetails/?id=3862656405), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853). **Загружать ПОСЛЕ** Last Hospital и ZombieBuddy.

Первый запуск: ZombieBuddy попросит одобрить JAR этого мода по его SHA-256. Это нормально.

**Установка:** Подпишитесь, включите мод и начните НОВУЮ игру в Last Hospital. Второго игрока добавьте после первой сцены в холле.

Файлы Last Hospital не распространяются: они читаются из вашей копии и меняются в памяти.

**Лицензия:** CC0 1.0 - общественное достояние.
