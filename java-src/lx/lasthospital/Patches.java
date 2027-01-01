package lx.lasthospital;

import me.zed_0xff.zombie_buddy.Patch;

/** Parches de ZombieBuddy: leer imagenes y modelos del disco (Shrink, Meshes) y dibujar las escenas una sola vez (OneView). */
public final class Patches {
    private Patches() {}

    @Patch(className = "zombie.asset.FileTask_LoadImageData", methodName = "call")
    public static class Read {
        @Patch.OnExit
        public static void onExit(@Patch.This Object self, @Patch.Return(readOnly = false) Object result) {
            result = Shrink.read(self, result);
        }
    }

    /** Los modelos: lo mismo, solo al leerlos. */
    @Patch(className = "zombie.core.skinnedmodel.model.FileTask_LoadMesh", methodName = "loadFBX")
    public static class ReadMesh {
        @Patch.OnExit
        public static void onExit(@Patch.This Object self, @Patch.Return Object result) {
            Meshes.read(self, result);
        }
    }

    // ------------------------------------------------------------------ una sola vista (OneView)

    @Patch(className = "zombie.iso.IsoCamera", methodName = "getScreenWidth")
    public static class Width {
        @Patch.OnExit
        public static void onExit(@Patch.Argument(0) int player, @Patch.Return(readOnly = false) int result) {
            result = OneView.width(player, result);
        }
    }

    @Patch(className = "zombie.iso.IsoCamera", methodName = "getScreenHeight")
    public static class Height {
        @Patch.OnExit
        public static void onExit(@Patch.Argument(0) int player, @Patch.Return(readOnly = false) int result) {
            result = OneView.height(player, result);
        }
    }

    @Patch(className = "zombie.core.Core", methodName = "DoStartFrameStuffInternal")
    public static class Viewport {
        @Patch.OnExit
        public static void onExit(@Patch.Argument(0) int w, @Patch.Argument(1) int h, @Patch.Argument(2) float zoom, @Patch.Argument(3) int player,
                                  @Patch.Argument(4) boolean text, @Patch.Argument(5) boolean fx) {
            OneView.widen(w, h, zoom, player, text, fx);
        }
    }

    @Patch(className = "zombie.core.Core", methodName = "DoStartFrameNoZoom")
    public static class ViewportNoZoom {
        @Patch.OnExit
        public static void onExit(@Patch.Argument(0) int w, @Patch.Argument(1) int h, @Patch.Argument(2) float zoom, @Patch.Argument(3) int player,
                                  @Patch.Argument(4) boolean text, @Patch.Argument(5) boolean fx) {
            OneView.widen(w, h, 1.0F, player, text, fx);
        }
    }

    @Patch(className = "zombie.gameStates.IngameState", methodName = "renderInternal")
    public static class Frame {
        @Patch.OnEnter
        public static void onEnter() { OneView.frame(); }
    }

    @Patch(className = "zombie.core.Core", methodName = "StartFrame")
    public static class Start {
        @Patch.OnEnter(skipOn = true)
        public static boolean onEnter(@Patch.Argument(0) int player, @Patch.Argument(1) boolean clear) { return OneView.skip(player); }
    }

    @Patch(className = "zombie.gameStates.IngameState", methodName = "renderframe")
    public static class World {
        @Patch.OnEnter(skipOn = true)
        public static boolean onEnter(@Patch.Argument(0) int player) { return OneView.skip(player); }
    }

    @Patch(className = "zombie.core.Core", methodName = "StartFrameText")
    public static class StartText {
        @Patch.OnEnter(skipOn = true)
        public static boolean onEnter(@Patch.Argument(0) int player) { return OneView.skip(player); }
    }

    @Patch(className = "zombie.gameStates.IngameState", methodName = "renderframetext")
    public static class Text {
        @Patch.OnEnter(skipOn = true)
        public static boolean onEnter(@Patch.Argument(0) int player) { return OneView.skip(player); }
    }

    /** El borde oscuro de lo que no se ve se calcula para media pantalla: en una escena no se dibuja. */
    @Patch(className = "zombie.vispoly.VisibilityPolygon2", methodName = "renderMain")
    public static class Cone {
        @Patch.OnEnter(skipOn = true)
        public static boolean onEnter(@Patch.Argument(0) int player) { return OneView.isOn(); }
    }

    @Patch(className = "zombie.core.textures.MultiTextureFBO2", methodName = "render")
    public static class Compose {
        @Patch.OnEnter
        public static void onEnter() { OneView.compose(true); }

        @Patch.OnExit(onThrowable = Throwable.class)
        public static void onExit() { OneView.compose(false); }
    }
}
