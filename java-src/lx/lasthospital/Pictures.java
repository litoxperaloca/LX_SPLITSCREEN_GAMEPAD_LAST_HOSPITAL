package lx.lasthospital;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import se.krka.kahlua.integration.annotations.LuaMethod;
import zombie.core.Core;
import zombie.core.opengl.RenderThread;
import zombie.core.textures.Texture;
import zombie.core.textures.TextureID;
import zombie.core.textures.TextureIDAssetManager;

/**
 * Las imagenes de las escenas de Last Hospital, unas 6200, quedan en la placa de video hasta cerrar la partida: el juego
 * las guarda y no hay forma de soltarlas desde Lua. Aca se sueltan por carpeta cuando la escena termino y se vuelven a
 * leer del disco si hacen falta. Es la misma descarga que hace el motor (TextureIDAssetManager), en el hilo de dibujo.
 */
public final class Pictures {
    private Pictures() {}

    private static final String OURS = "media/textures/LH1993_";
    private static final Field TABLE = table();
    private static boolean told = false;

    private static Field table() {
        try {
            Field f = Texture.class.getDeclaredField("s_sharedTextureTable");
            f.setAccessible(true);
            return f;
        } catch (Throwable t) {
            System.err.println("[LX_LAST_HOSPITAL] cambio el juego y no se pueden liberar imagenes: " + t);
            return null;
        }
    }

    private static void tell(String what, Throwable t) {
        if (told) return;
        told = true;
        System.err.println("[LX_LAST_HOSPITAL] " + what + ": " + t);
    }

    @LuaMethod(name = "lxlh_isLoaded", global = true)
    public static boolean isLoaded() { return TABLE != null; }

    /** Suelta hasta most imagenes de esa carpeta (LH1993_Cine, ...). Devuelve cuantas solto; 0: no queda ninguna. */
    @LuaMethod(name = "lxlh_sleep", global = true)
    public static int sleep(String folder, int most) {
        if (TABLE == null || folder == null || !folder.startsWith("LH1993_")) return 0;
        try {
            List<TextureID> batch = new ArrayList<>();
            String prefix = "media/textures/" + folder + "/";
            for (Map.Entry<?, ?> e : ((Map<?, ?>) TABLE.get(null)).entrySet()) {
                if (batch.size() >= most) break;
                String name = (String) e.getKey();
                if (!name.startsWith(prefix) || name.contains("/fire/") || !(e.getValue() instanceof Texture picture)) continue;
                TextureID id = picture.getTextureId();
                if (own(id) && id.isReady() && !id.isDestroyed()) batch.add(id);
            }
            if (batch.isEmpty()) return 0;
            RenderThread.invokeOnRenderContext(() -> {
                for (TextureID id : batch) TextureIDAssetManager.instance.unloadWithoutDeref(id);
            });
            return batch.size();
        } catch (Throwable t) {
            tell("no se pudieron liberar imagenes", t);
            return 0;
        }
    }

    /** Vuelve a leer del disco una imagen que se habia soltado. true si hizo falta. */
    @LuaMethod(name = "lxlh_wake", global = true)
    public static boolean wake(Texture picture) {
        try {
            TextureID id = picture == null ? null : picture.getTextureId();
            if (!own(id) || !id.isEmpty()) return false;
            TextureIDAssetManager.instance.load(id.getPath(), id.assetParams); // con sus parametros: si no, vuelve sin comprimir
            return true;
        } catch (Throwable t) {
            tell("no se pudo volver a leer una imagen", t);
            return false;
        }
    }

    /** Un archivo suelto de Last Hospital: nunca algo del juego, de otro mod o de un paquete de imagenes. */
    private static boolean own(TextureID id) {
        if (id == null || id.getPath() == null || id.getPath().getPath() == null) return false;
        String path = id.getPath().getPath().replace('\\', '/');
        return !path.startsWith("@pack") && path.contains(OURS);
    }

    /**
     * Cada luz que se agrega o se saca suma uno a dirtyGlobalLightsCount, y el juego descuenta uno por cuadro. Los
     * reflectores suman mas rapido de lo que se descuenta, asi que la iluminacion se recalculaba entera en todos los
     * cuadros. Una sola vuelta ya toma todos los cambios.
     */
    @LuaMethod(name = "lxlh_calmLights", global = true)
    public static int calmLights() {
        int before = Core.dirtyGlobalLightsCount;
        if (before > 2) Core.dirtyGlobalLightsCount = 2;
        return before;
    }

    /** Cuantas vueltas de iluminacion hay pedidas: para el medidor. */
    @LuaMethod(name = "lxlh_lightJobs", global = true)
    public static int lightJobs() { return Core.dirtyGlobalLightsCount; }

    /** El modo liviano: las imagenes que se lean desde ahora entran mas chicas (ver Shrink). */
    @LuaMethod(name = "lxlh_shrink", global = true)
    public static void shrink(boolean lite) { Shrink.set(lite); }
}
