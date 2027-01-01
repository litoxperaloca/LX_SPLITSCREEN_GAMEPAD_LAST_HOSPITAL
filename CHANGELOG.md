# Cambios

## 0.2.0 (2027-01-01)

Modo liviano, encendido de fábrica, después de la primera partida de verdad: 19 a 24 cuadros por segundo en una GT 610 y luces que se prendían y apagaban. Se apaga en Opciones → MODS.

- **Luces fijas.** Los 13 reflectores se movían sin parar, las lámparas parpadeaban y la claridad subía y bajaba. Cada cambio obliga al juego a redibujar pedazos del mapa. La 0.1.0 lo empeoraba: movía los reflectores a saltos y los apagaba si nadie los miraba.
- **El camino al objetivo son puntos en la pantalla.** Antes se ponían y sacaban pedazos de piso a cada paso. De paso desaparece el error `Index 2 out of bounds` del dibujo.
- **Las imágenes de las escenas entran más chicas a la placa:** las 6200 bajan de unos 6 GB a unos 2 GB sin comprimir.
- **Escenas a pantalla completa de a dos.** Las dos mitades mostraban lo mismo y el mundo se dibujaba dos veces; ahora una sola, en toda la pantalla. Tiene su opción. Si el juego cambia y algo no engancha, quedan las dos mitades de antes.
- **Detrás de una escena que tapa toda la pantalla el mundo no se dibuja.**
- **El agua que sube** rehacía el mapa en todos los cuadros; ahora avanza cada 3 segundos. Se dibujan menos llamas.
- **Vehículos del ejército.** Un blindado tenía 86.000 triángulos con sus ruedas y un camión 66.000; un auto del juego, menos de 1.000. Se simplifican al leerlos del disco, cerca de un veinteavo, sin tocar el archivo del autor.
- **Menos zombis y soldados,** con su propia opción: 20 a 37 zombis por piso en vez de 62 a 112, y la mitad de los soldados, que es un ajuste que ya trae el original. Llegan de a pocos al entrar a un piso. También hace la noche más fácil.
- **La ronda de la mañana** revisaba 300 casillas del mapa en cada cuadro; ahora 40.
- **Cada casilla que se carga** pasaba por siete funciones del original; ahora por una, que descarta las de afuera del hospital.
- **Avisos en pantalla dividida.** En media pantalla los logros tapaban los consejos y la tarjeta de la hora tapaba las tareas; ahora van uno debajo del otro. El recorte de cada mitad se pone solo si hay algo para dibujar.
- **Un solo cartel por botón.** El jugador 2 veía dos carteles para la misma X. Ahora uno dice qué tarea es y que la hace el jugador 1, o por qué no se puede todavía.
- **El jugador 2 ya no interrumpe al 1** si está apuntando, pegando o en medio de una acción. Cuando lo llama, el 1 lee por qué se movió.
- Un mando sin jugador asignado ya no saltea la presentación.
- **Buscar el camino** se detiene al llegar al jugador, en vez de recorrer todo el hospital durante 4 segundos.
- La noche es más clara y pareja, adentro y afuera.
- Un medidor escribe una línea por minuto en `console.txt` mientras dura la historia.
- Probado también con teclado y mouse para el jugador 1 y mando para el 2.

## 0.1.0 (2026-12-30)

Primera versión, sobre Last Hospital 1.2.1. Probada solo fuera del juego.

- El jugador 1 es siempre el protagonista. El original preguntaba con `getPlayer()`, que en pantalla partida suele ser el jugador 2.
- Escenas de a dos: misma cámara en las dos mitades, los dos protegidos y los dos mandos activos.
- El jugador 2 llama al 1 a un objetivo con X y vuelve con él manteniendo X. No se queda atrás cuando la historia cambia de lugar y no muere antes de tiempo.
- Tareas, consejos, cuenta regresiva y miras en la mitad de cada uno.
- Soldados, francotiradores, muertos y fuego tienen en cuenta a los dos.
- LX_SplitAim, LX_CoopFixes y los demás LX de pantalla partida no se duermen durante la historia.
- Rendimiento: reflectores con menos pasos y solo si alguien los ve, imágenes de las escenas que se sueltan de la placa de video y textos cortados una sola vez.
- Portada, ícono y ficha del Workshop en inglés, español y ruso.
