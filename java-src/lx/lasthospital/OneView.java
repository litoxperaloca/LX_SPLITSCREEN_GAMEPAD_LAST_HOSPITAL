package lx.lasthospital;

import org.joml.Matrix4f;
import org.lwjgl.opengl.GL11;

import se.krka.kahlua.integration.annotations.LuaMethod;
import zombie.characters.IsoPlayer;
import zombie.core.Core;
import zombie.core.SpriteRenderer;
import zombie.iso.PlayerCamera;

/**
 * Las escenas, de a dos: el juego dibuja el mundo una vez por jugador y en una escena las dos mitades muestran lo mismo.
 * Mientras Lua lo pide, se dibuja solo la vista del jugador 1, a pantalla completa. Los jugadores, la interfaz y la partida
 * siguen igual: cambia cuanto mide esa vista y se saltean las demas.
 *
 * Cada parche avisa la primera vez que corre: si el juego cambio y alguno no entro, esto no se enciende nunca.
 */
public final class OneView {
    private OneView() {}

    static final int WIDTH = 1, HEIGHT = 2, VIEWPORT = 4, FRAME = 8, COMPOSE = 16;
    private static final int ALL = WIDTH | HEIGHT | VIEWPORT | FRAME | COMPOSE;
    private static final long TRUST = 1000; // ms: si Lua deja de pedirlo (un error, una partida cerrada), vuelve solo

    private static volatile int seen = 0;
    private static volatile long until = 0;
    private static volatile boolean on = false;
    private static boolean composing = false; // solo en el hilo del juego

    /** Lo pide Lua en cada cuadro de la escena. Devuelve si se puede. */
    @LuaMethod(name = "lxlh_oneView", global = true)
    public static boolean ask(boolean want) {
        until = want ? System.currentTimeMillis() + TRUST : 0;
        return seen == ALL;
    }

    @LuaMethod(name = "lxlh_isOneView", global = true)
    public static boolean isOn() { return on; }

    /** Al empezar a dibujar cada cuadro: dentro de un cuadro no cambia. */
    public static void frame() {
        if (seen != ALL) seen |= FRAME;
        on = seen == ALL && IsoPlayer.numPlayers > 1 && System.currentTimeMillis() < until;
    }

    /** La vista de un acompaniante no se dibuja. */
    public static boolean skip(int player) { return on && player > 0; }

    public static int width(int player, int was) {
        if (seen != ALL) seen |= WIDTH;
        if (!on) return was;
        if (player == 0) return Core.getInstance().getScreenWidth();
        return composing ? 0 : was; // al armar la pantalla, la parte de los demas ya esta puesta
    }

    public static int height(int player, int was) {
        if (seen != ALL) seen |= HEIGHT;
        if (!on) return was;
        if (player == 0) return Core.getInstance().getScreenHeight();
        return composing ? 0 : was;
    }

    public static void compose(boolean now) {
        if (seen != ALL) seen |= COMPOSE;
        composing = now;
    }

    /**
     * En el hilo de dibujo, despues de que el juego preparo la vista de un jugador: el calcula la mitad con la cantidad de
     * jugadores. Cuanto mide de verdad la vista de este cuadro lo dice su camara, guardada con el cuadro.
     */
    public static void widen(int w, int h, float zoom, int player, boolean text, boolean fx) {
        if (seen != ALL) { seen |= VIEWPORT; return; }
        if (player != 0 || IsoPlayer.numPlayers < 2) return;
        PlayerCamera camera = SpriteRenderer.instance.getRenderingPlayerCamera(0);
        int fullW = Core.getInstance().getScreenWidth(), fullH = Core.getInstance().getScreenHeight();
        if (camera == null || camera.width < fullW) return;
        if (!fx) {
            Matrix4f projection = Core.getInstance().projectionMatrixStack.peek();
            if (projection != null) projection.setOrtho2D(0.0F, text ? fullW : fullW * zoom, text ? fullH : fullH * zoom, 0.0F);
        }
        GL11.glViewport(0, 0, fullW, fullH);
        GL11.glScissor(0, 0, fullW, fullH);
    }
}
