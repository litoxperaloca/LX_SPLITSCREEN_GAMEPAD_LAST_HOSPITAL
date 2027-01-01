package lx.lasthospital;

import me.zed_0xff.zombie_buddy.Patch;

/** Parches de ZombieBuddy. Ninguno corre por cuadro: solo cuando se lee una imagen o un modelo del disco. */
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
}
