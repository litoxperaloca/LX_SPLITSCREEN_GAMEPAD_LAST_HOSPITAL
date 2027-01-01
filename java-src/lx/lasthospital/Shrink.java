package lx.lasthospital;

import java.lang.reflect.Field;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

import zombie.core.textures.ImageData;

/**
 * Las escenas de Last Hospital son unas 6200 imagenes, varias de 2560x1440: casi 6 GB sin comprimir. Con una placa de 1 GB
 * cada una que entra es un tiron. Aca se achican en el hilo que las lee del disco, antes de llegar a la placa. Se
 * dibujan del mismo tamanio en la pantalla: el original siempre dice cuanto tienen que medir.
 */
public final class Shrink {
    private Shrink() {}

    private static final String OURS = "media/textures/LH1993_";
    /** Carpetas que no se tocan: el original dibuja estas con la medida del archivo, o hay que poder leerlas. */
    private static final String[] WHOLE = { "Film/", "Eve/h_", "Map/", "Medals/", "Ends/" };
    /** Cuadros de una animacion: pasan rapido y son cientos. */
    private static final String[] MOVING = { "Climb/", "Spy/", "Convoy/", "Hunt/", "Fall/" };
    private static final int STILL_SIDE = 800, MOVING_SIDE = 500;

    private static final Field FILE = file();
    private static final AtomicInteger COUNT = new AtomicInteger();
    private static final AtomicLong BEFORE = new AtomicLong(), AFTER = new AtomicLong();
    private static volatile boolean on = true, told = false;

    private static Field file() {
        try {
            Field f = Class.forName("zombie.asset.FileTask_LoadImageData").getDeclaredField("imageName");
            f.setAccessible(true);
            return f;
        } catch (Throwable t) {
            failed(t);
            return null;
        }
    }

    /** El modo liviano, desde las opciones (Pictures). */
    static void set(boolean lite) { on = lite; }
    static boolean on() { return on; }

    /** Cuantas veces se parte a la mitad una imagen de Last Hospital de ese tamanio; 0: queda como esta. */
    public static int steps(String path, int width, int height) {
        if (path == null) return 0;
        String name = path.replace('\\', '/');
        int at = name.indexOf(OURS);
        if (at < 0) return 0;
        name = name.substring(at + OURS.length());
        for (String folder : WHOLE) if (name.startsWith(folder)) return 0;
        int most = STILL_SIDE, steps = 0;
        for (String folder : MOVING) if (name.startsWith(folder)) most = MOVING_SIDE;
        while (Math.max(width, height) >> steps > most) steps++;
        return steps;
    }

    /** Hilo de carga: la imagen recien leida. Devuelve la que tiene que recibir el juego. */
    public static Object read(Object task, Object result) {
        if (!on || FILE == null || !(result instanceof ImageData data)) return result;
        try {
            int steps = steps((String) FILE.get(task), data.getWidth(), data.getHeight());
            if (steps == 0) return result;
            long before = 4L * data.getWidthHW() * data.getHeightHW();
            ImageData small = Smaller.of(data, steps);
            if (small != data) tell(before, 4L * small.getWidthHW() * small.getHeightHW());
            return small;
        } catch (Throwable t) {
            failed(t);
            return result;
        }
    }

    private static void tell(long before, long after) {
        long was = BEFORE.addAndGet(before), is = AFTER.addAndGet(after);
        int n = COUNT.incrementAndGet();
        if (n == 1 || n % 100 == 0)
            System.out.println("[LX_LAST_HOSPITAL] " + n + " imagenes de escenas achicadas: de " + (was >> 20) + " MB a " + (is >> 20) + " MB sin comprimir");
    }

    private static void failed(Throwable t) {
        if (told) return;
        told = true;
        System.err.println("[LX_LAST_HOSPITAL] las imagenes entran enteras: " + t);
    }
}
