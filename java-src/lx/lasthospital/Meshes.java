package lx.lasthospital;

import java.lang.reflect.Field;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

import zombie.core.skinnedmodel.model.VertexBufferObject.VertexArray;

/**
 * Los vehiculos del ejercito de Last Hospital tienen 86.000 y 66.000 triangulos cada uno; un auto del juego, menos
 * de mil, y se ven casi del mismo tamanio. Aca se simplifican al leerlos, en el hilo de carga: los vertices que caen en la misma celda de una
 * grilla se juntan en uno y los triangulos que se quedan sin superficie desaparecen. El archivo del autor no se toca.
 */
public final class Meshes {
    private Meshes() {}

    private static final String OURS = "lh1993_";
    private static final int BODY = 3000, WHEEL = 500; // triangulos, como mucho
    private static volatile boolean told = false;

    private static Field scene, vertices, elements, file;

    private static Field field(Class<?> c, String name) throws NoSuchFieldException {
        for (; c != null; c = c.getSuperclass()) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException e) { /* en la clase de arriba */ }
        }
        throw new NoSuchFieldException(name);
    }

    /** Hilo de carga: el modelo recien leido. task es FileTask_LoadMesh; result, ProcessedAiScene. */
    public static void read(Object task, Object result) {
        if (!Shrink.on() || result == null) return;
        try {
            if (file == null) file = field(task.getClass(), "fileName");
            String name = (String) file.get(task);
            if (name == null) return;
            name = name.replace('\\', '/').toLowerCase();
            name = name.substring(name.lastIndexOf('/') + 1);
            if (!name.startsWith(OURS)) return;
            if (scene == null) scene = field(result.getClass(), "staticMeshes");
            for (Object mesh : (List<?>) scene.get(result)) {
                if (vertices == null) { vertices = field(mesh.getClass(), "verticesUnskinned"); elements = field(mesh.getClass(), "elements"); }
                VertexArray from = (VertexArray) vertices.get(mesh);
                int[] faces = (int[]) elements.get(mesh);
                Simple to = simplify(from, faces, name.contains("wheel") ? WHEEL : BODY);
                if (to == null) continue;
                vertices.set(mesh, to.vertices);
                elements.set(mesh, to.elements);
                System.out.println("[LX_LAST_HOSPITAL] " + name + ": de " + faces.length / 3 + " a " + to.elements.length / 3 + " triangulos");
            }
        } catch (Throwable t) {
            if (told) return;
            told = true;
            System.err.println("[LX_LAST_HOSPITAL] los vehiculos quedan como son: " + t);
        }
    }

    public record Simple(VertexArray vertices, int[] elements) { }

    /** La malla con no mas de most triangulos, o null si ya los tiene. Prueba grillas cada vez mas gruesas. */
    public static Simple simplify(VertexArray from, int[] faces, int most) {
        if (faces.length / 3 <= most) return null;
        int[] island = islands(from, faces);
        int low = 4, high = 160;
        Simple best = null;
        while (low <= high) { // la grilla mas fina que entra
            int cells = (low + high) >>> 1;
            Simple s = cluster(from, faces, island, cells);
            if (s.elements.length / 3 <= most) { best = s; low = cells + 1; } else high = cells - 1;
        }
        return best == null || best.elements.length == 0 ? null : best;
    }

    /** Las piezas de la textura: vertices unidos por triangulos. Juntar los de piezas distintas mezclaria sus dibujos. */
    private static int[] islands(VertexArray v, int[] faces) {
        int[] up = new int[v.numVertices];
        for (int i = 0; i < up.length; i++) up[i] = i;
        // los que solo se diferencian en la normal (bordes duros) son la misma pieza
        Map<Long, Integer> same = new HashMap<>(up.length * 2);
        for (int i = 0; i < up.length; i++) {
            long k = key(v, i, 0, 3);
            if (v.format.getNumElements() > 2) k = k * 1000003L + key(v, i, 2, 2);
            Integer j = same.putIfAbsent(k, i);
            if (j != null) join(up, i, j);
        }
        for (int f = 0; f < faces.length; f += 3) { join(up, faces[f], faces[f + 1]); join(up, faces[f], faces[f + 2]); }
        for (int i = 0; i < up.length; i++) up[i] = root(up, i);
        return up;
    }
    private static long key(VertexArray v, int i, int element, int n) {
        long k = 17;
        for (int c = 0; c < n; c++) k = k * 2000003L + Math.round(v.getElementFloat(i, element, c) * 8192F);
        return k;
    }
    private static int root(int[] up, int i) { while (up[i] != i) { up[i] = up[up[i]]; i = up[i]; } return i; }
    private static void join(int[] up, int a, int b) { a = root(up, a); b = root(up, b); if (a != b) up[a] = b; }

    private static Simple cluster(VertexArray v, int[] faces, int[] island, int cells) {
        int n = v.numVertices, stride = v.format.getStride();
        float[] min = { Float.MAX_VALUE, Float.MAX_VALUE, Float.MAX_VALUE }, max = { -Float.MAX_VALUE, -Float.MAX_VALUE, -Float.MAX_VALUE };
        for (int i = 0; i < n; i++) for (int c = 0; c < 3; c++) { float p = v.getElementFloat(i, 0, c); min[c] = Math.min(min[c], p); max[c] = Math.max(max[c], p); }
        float size = Math.max(max[0] - min[0], Math.max(max[1] - min[1], max[2] - min[2])) / cells;
        if (!(size > 0)) size = 1;

        Map<Long, Integer> places = new HashMap<>(); // celda: el lugar es el mismo para todas las piezas, asi no quedan grietas
        int[] place = new int[n];
        List<double[]> sums = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            long k = 0;
            for (int c = 0; c < 3; c++) k = k * 4096 + (long) ((v.getElementFloat(i, 0, c) - min[c]) / size);
            Integer at = places.get(k);
            if (at == null) { places.put(k, at = sums.size()); sums.add(new double[4]); }
            place[i] = at;
            double[] s = sums.get(at);
            for (int c = 0; c < 3; c++) s[c] += v.getElementFloat(i, 0, c);
            s[3]++;
        }
        for (double[] s : sums) for (int c = 0; c < 3; c++) s[c] /= s[3];

        // un vertice por celda, pieza de la textura y lado hacia el que mira
        Map<String, Integer> heads = new HashMap<>();
        int[] head = new int[n];
        List<int[]> keeps = new ArrayList<>(); // { vertice que presta la textura, celda }
        List<double[]> normals = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            float nx = v.getElementFloat(i, 1, 0), ny = v.getElementFloat(i, 1, 1), nz = v.getElementFloat(i, 1, 2);
            float ax = Math.abs(nx), ay = Math.abs(ny), az = Math.abs(nz);
            int side = ax >= ay && ax >= az ? (nx > 0 ? 0 : 1) : ay >= az ? (ny > 0 ? 2 : 3) : nz > 0 ? 4 : 5;
            String k = place[i] + "," + island[i] + "," + side;
            Integer at = heads.get(k);
            if (at == null) { heads.put(k, at = keeps.size()); keeps.add(new int[] { i, place[i] }); normals.add(new double[3]); }
            else if (away(v, i, sums.get(place[i])) < away(v, keeps.get(at)[0], sums.get(place[i]))) keeps.get(at)[0] = i;
            head[i] = at;
            double[] s = normals.get(at);
            s[0] += nx; s[1] += ny; s[2] += nz;
        }

        int[] out = new int[faces.length];
        int size3 = 0;
        HashSet<Long> seen = new HashSet<>();
        for (int f = 0; f < faces.length; f += 3) {
            int a = faces[f], b = faces[f + 1], c = faces[f + 2];
            int pa = place[a], pb = place[b], pc = place[c];
            if (pa == pb || pb == pc || pa == pc) continue;
            int lo = Math.min(pa, Math.min(pb, pc)); // el mismo triangulo, empezando por el mismo lugar y girando para el mismo lado
            long k = lo == pa ? pack(pa, pb, pc) : lo == pb ? pack(pb, pc, pa) : pack(pc, pa, pb);
            if (!seen.add(k)) continue;
            out[size3++] = head[a]; out[size3++] = head[b]; out[size3++] = head[c];
        }
        out = Arrays.copyOf(out, size3);

        // solo los vertices que quedaron en uso
        int[] number = new int[keeps.size()];
        Arrays.fill(number, -1);
        int used = 0;
        for (int i = 0; i < out.length; i++) { if (number[out[i]] < 0) number[out[i]] = used++; out[i] = number[out[i]]; }
        VertexArray to = new VertexArray(v.format, used);
        ByteBuffer src = v.buffer, dst = to.buffer;
        for (int h = 0; h < number.length; h++) {
            int at = number[h];
            if (at < 0) continue;
            int i = keeps.get(h)[0];
            for (int b = 0; b < stride; b++) dst.put(at * stride + b, src.get(i * stride + b));
            double[] p = sums.get(keeps.get(h)[1]), q = normals.get(h);
            double l = Math.sqrt(q[0] * q[0] + q[1] * q[1] + q[2] * q[2]);
            to.setElement(at, 0, (float) p[0], (float) p[1], (float) p[2]);
            if (l > 1e-6) to.setElement(at, 1, (float) (q[0] / l), (float) (q[1] / l), (float) (q[2] / l));
        }
        return new Simple(to, out);
    }
    private static double away(VertexArray v, int i, double[] p) {
        double d = 0;
        for (int c = 0; c < 3; c++) { double e = v.getElementFloat(i, 0, c) - p[c]; d += e * e; }
        return d;
    }
    private static long pack(long a, long b, long c) { return a << 42 | b << 21 | c; }
}
