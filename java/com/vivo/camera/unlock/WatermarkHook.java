package com.vivo.camera.unlock;

import android.content.Context;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.LinkedHashSet;
import java.util.Map;

/**
 * X100 Pro (V2324A / camera 13.0.50.313) V6 watermark unlock.
 * - Exposes every template already bundled in the local mm.j template pool (32 photo + 2 video IDs).
 * - Injects missing templates into WatermarkJSON.coreMap and forces show=true.
 * - Optionally replaces the watermark model name only (ro.vivo.market.name / EXIF untouched).
 */
public final class WatermarkHook {
    private static final String TAG = "VivoCamUnlock";
    private static final String BRAND = "vivo";
    /**
     * Camera 13.0.50.313 was resource-shrunk for X100 Pro and lacks several optional
     * watermark drawables (Sanrio/Polaroid backgrounds, paper borders). Its own
     * getResourceId() returns 0 for those names while callers compare against -1,
     * causing WatermarkBGTexture to open raw resource #0 and crash. Normalize the
     * miss to -1 so the built-in no-background path is used instead.
     */
    private static boolean sInstalled;
    private static boolean sEnabled;
    private static String sModel = "";
    private static ClassLoader sCl;
    private static volatile int sFallbackDrawableId;
    private static boolean sFallbackLogged;
    private static volatile String sModulePath = "";
    private static final java.util.HashMap<Integer, byte[]> sThemeCache = new java.util.HashMap<Integer, byte[]>();
    private static final String[] THEME_ASSETS = {
        "watermark_sanrio_item_image_family.webp",
        "watermark_sanrio_item_image_hello_kitty.webp",
        "watermark_sanrio_item_image_melody.webp",
        "watermark_sanrio_item_image_kuromi.webp",
        "watermark_sanrio_item_image_big_eared_dog.webp",
        "watermark_sanrio_item_image_pudding_dog.webp",
        "watermark_ppmt_item_image_wonderworld.webp",
        "watermark_ppmt_item_image_clouds.webp",
        "watermark_ppmt_item_image_sandcastles.webp",
        "watermark_ppmt_item_image_night.webp"
    };

    private static volatile Map<?, ?> sPool;
    private static boolean sPoolFailed;
    private static boolean sSupportLogged;
    private static boolean sInjectLogged;
    private static boolean sModelLogged;

    private static Method sClone;
    private static Method sSetShow;
    private static Method sSetSelected;

    private WatermarkHook() {}

    public static synchronized void install(ClassLoader cl, boolean all, String model) {
        if (sInstalled) return;
        sInstalled = true;
        sCl = cl;
        sEnabled = all;
        sModel = model == null ? "" : model.trim();
        Log.i(TAG, "watermark hook install: all=" + sEnabled + " model=" + sModel);

        if (sEnabled) installUnlock(cl);
        if (!sModel.isEmpty()) installModel(cl, sModel);
    }

    private static void installUnlock(final ClassLoader cl) {
        hookSupportArray(cl, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324", "supportWatermarkTmpl");
        hookSupportArray(cl, "com.android.camera.utils.watermark.WatermarkUtils", "supportAllWatermarkTmpl");
        installSanrioClickBypass(cl);
        installMissingResourceFallback(cl);
        try {
            Class<?> json = Class.forName("com.android.camera.featureconfig.configuration.watermark.WatermarkJSON", false, cl);
            int hooked = 0;
            for (Constructor<?> c : json.getDeclaredConstructors()) {
                Class<?>[] pt = c.getParameterTypes();
                if (pt.length == 1 && pt[0] == String.class) {
                    XposedBridge.hookMethod(c, new XC_MethodHook() {
                        @Override
                        protected void afterHookedMethod(MethodHookParam p) {
                            if (p.hasThrowable()) return;
                            try {
                                if (p.thisObject != null) enrichCoreMap(p.thisObject);
                            } catch (Throwable t) {
                                Log.w(TAG, "watermark coreMap inject failed: " + t);
                            }
                        }
                    });
                    hooked++;
                }
            }
            Log.i(TAG, "watermark JSON constructors hooked: " + hooked);
        } catch (Throwable t) {
            Log.w(TAG, "watermark JSON hook failed: " + t);
        }
    }

    /**
     * Sanrio items 1..5 normally enter the online-download gate in
     * yk.l.beforeOnItemClick(): it either swallows the click while the download
     * icon is hidden or launches a network download that never selects the
     * style. Force the gate open so the generic adapter click path selects every
     * card and writes key_water_mark_sanrio_mode_selection just like item 0.
     */
    private static void installSanrioClickBypass(ClassLoader cl) {
        try {
            Class<?> adapter = Class.forName("yk.l", false, cl);
            Method before = adapter.getDeclaredMethod("beforeOnItemClick", int.class);
            XposedBridge.hookMethod(before, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    Log.i(TAG, "sanrio item click bypass pos=" + (p.args.length > 0 ? p.args[0] : "?"));
                    p.setResult(Boolean.FALSE);
                }
            });
            Log.i(TAG, "sanrio click bypass installed");
        } catch (Throwable t) {
            Log.w(TAG, "sanrio click hook failed: " + t);
        }
    }

    private static void hookSupportArray(ClassLoader cl, String className, String methodName) {
        try {
            Class<?> cls = Class.forName(className, false, cl);
            int hooked = 0;
            for (Method m : cls.getDeclaredMethods()) {
                if (m.getName().equals(methodName) && m.getParameterCount() == 0
                        && m.getReturnType() == String[].class) {
                    XposedBridge.hookMethod(m, new XC_MethodHook() {
                        @Override
                        protected void afterHookedMethod(MethodHookParam p) {
                            if (p.hasThrowable()) return;
                            try {
                                Object r = p.getResult();
                                String[] orig = r instanceof String[] ? (String[]) r : new String[0];
                                String[] merged = mergeWithPool(orig);
                                if (merged != orig) p.setResult(merged);
                            } catch (Throwable t) {
                                Log.w(TAG, "watermark support merge failed: " + t);
                            }
                        }
                    });
                    hooked++;
                }
            }
            Log.i(TAG, "watermark support hooked: " + className + "." + methodName + "=" + hooked);
        } catch (Throwable t) {
            Log.w(TAG, "watermark support hook skipped " + className + "." + methodName + ": " + t);
        }
    }

    public static void setModulePath(String path) {
        if (path != null && !path.isEmpty()) sModulePath = path;
    }

    public static void setModulePathFromParam(Object param) {
        if (param == null) return;
        try {
            Field f = param.getClass().getField("modulePath");
            Object v = f.get(param);
            if (v instanceof String && !((String) v).isEmpty()) {
                sModulePath = (String) v;
            }
        } catch (Throwable t) {
            Log.w(TAG, "modulePath reflect failed: " + t);
        }
        Log.i(TAG, "modulePath=" + sModulePath);
    }

    private static boolean isThemeId(int id) {
        return (id & 0xff000000) == 0x7e000000;
    }

    private static int themeStyle(String name) {
        // Sanrio
        if (name.contains("hello_kitty") || name.contains("hello_kity")) return 1;
        if (name.contains("melody")) return 2;
        if (name.contains("kuromi")) return 3;
        if (name.contains("big_eared_dog") || name.contains("cinanmoroll")) return 4;
        if (name.contains("pudding_dog") || name.contains("ponpon")) return 5;
        if (name.contains("family") || name.endsWith("_all") || name.contains("sanrio_bg_all")) return 0;
        // Zsiga / PPMT
        if (name.contains("wonderworld")) return 6;
        if (name.contains("clouds")) return 7;
        if (name.contains("sandcastles")) return 8;
        if (name.contains("night")) return 9;
        return -1;
    }

    private static int themeVariant(String name) {
        String tail = name;
        int ratio = -1;
        String[] tokens = {"full_screen", "16_9", "4_3", "1_1", "movie"};
        for (int i = 0; i < tokens.length; i++) {
            int k = name.indexOf(tokens[i]);
            if (k >= 0) {
                ratio = i;
                tail = name.substring(k + tokens[i].length());
                break;
            }
        }
        boolean landscape = tail.contains("_h");
        if (ratio == 0) return landscape ? 5 : 2;      // full_screen
        if (ratio == 1) return landscape ? 4 : 1;      // 16:9
        if (ratio == 2) return landscape ? 5 : 0;      // 4:3
        if (ratio == 3) return 3;                      // 1:1
        if (ratio == 4) return 6;                      // movie
        return 0;                                      // polaroid default portrait
    }

    private static int[] themeSize(int variant) {
        // The camera renderer (WatermarkUtils.drawBGMirror via WMBitmapWrap.attachAsCropBG)
        // scales the background to the output width, bottom-aligns it, and mirror-tiles the
        // remainder.  Supplying a bitmap that is taller than the final watermark frame keeps
        // the top border clean instead of mirroring the bottom Sanrio artwork strip onto it.
        switch (variant) {
            case 1: return new int[] {1080, 2250};
            case 2: return new int[] {1080, 2700};
            case 3: return new int[] {1080, 1500};
            case 4: return new int[] {1920, 1750};
            case 5: return new int[] {1440, 1600};
            case 6: return new int[] {2400, 2000};
            default: return new int[] {1080, 1800};
        }
    }

    /** Approximate full watermarked frame height (in source pixels) for logo placement. */
    private static int themeFrameHeight(int variant, int W) {
        switch (variant) {
            case 1: return Math.round(W * 1.978f); // 16:9 portrait
            case 2: return Math.round(W * 2.364f); // full_screen portrait
            case 3: return Math.round(W * 1.302f); // 1:1
            case 4: return Math.round(W * 0.833f); // 16:9 landscape
            case 5: return Math.round(W * 0.996f); // 4:3 landscape
            case 6: return Math.round(W * 0.735f); // movie
            default: return Math.round(W * 1.592f); // 4:3 portrait (1440x2292 frame)
        }
    }

    private static String deviceModelForFrame() {
        if (sModel != null && !sModel.isEmpty()) return sModel;
        String best = "";
        try {
            Class<?> sp = Class.forName("android.os.SystemProperties");
            Method get = sp.getMethod("get", String.class);
            String[] props = {"ro.vivo.market.name", "ro.product.marketname", "ro.vivo.product.model", "ro.product.model"};
            for (String prop : props) {
                Object v = get.invoke(null, prop);
                if (v instanceof String && !((String) v).trim().isEmpty()) {
                    String cand = ((String) v).trim();
                    if (cand.toLowerCase().contains("vivo") || cand.toLowerCase().contains("x100")) {
                        best = cand;
                        break;
                    }
                    if (best.isEmpty()) best = cand;
                }
            }
        } catch (Throwable ignored) {
        }
        if (best.isEmpty()) best = android.os.Build.MODEL == null ? "X100 Pro" : android.os.Build.MODEL;
        return best;
    }

    private static int themeSentinelFor(String name) {
        if (!name.startsWith("R.drawable.")) return 0;
        boolean themed = name.startsWith("R.drawable.watermark_sanrio_big_image_")
                || name.startsWith("R.drawable.watermark_ppmt_big_image_")
                || name.startsWith("R.drawable.wm_polaroid_sanrio_bg_")
                || name.startsWith("R.drawable.wm_polaroid_ppmt_bg_");
        if (!themed) return 0;
        int style = themeStyle(name);
        if (style < 0) return 0;
        return 0x7e000000 | (style << 4) | (themeVariant(name) & 0xf);
    }

    private static int themeSentinelForPath(String path) {
        if (path == null) return 0;
        int slash = path.lastIndexOf('/');
        String name = slash >= 0 ? path.substring(slash + 1) : path;
        int dot = name.lastIndexOf('.');
        if (dot > 0) name = name.substring(0, dot);
        if (name.startsWith("watermark_sanrio_big_image_")
                || name.startsWith("watermark_ppmt_big_image_")
                || name.startsWith("wm_polaroid_sanrio_bg_")
                || name.startsWith("wm_polaroid_ppmt_bg_")) {
            return themeSentinelFor("R.drawable." + name);
        }
        return 0;
    }

    private static byte[] readZipEntry(java.util.zip.ZipFile zf, String entry) {
        try {
            java.util.zip.ZipEntry ze = zf.getEntry(entry);
            if (ze == null) return null;
            java.io.InputStream is = zf.getInputStream(ze);
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
            is.close();
            return bos.toByteArray();
        } catch (Throwable t) {
            return null;
        }
    }

    private static java.io.InputStream openThemeAsset(Context ctx, String entry) {
        String path = sModulePath;
        if (path != null && !path.isEmpty()) {
            java.util.zip.ZipFile zf = null;
            try {
                zf = new java.util.zip.ZipFile(path);
                byte[] data = readZipEntry(zf, "assets/" + entry);
                if (data != null && data.length > 0) return new java.io.ByteArrayInputStream(data);
            } catch (Throwable t) {
                Log.w(TAG, "open theme asset from modulePath failed: " + t);
            } finally {
                try { if (zf != null) zf.close(); } catch (Throwable ignored) {}
            }
        }
        if (ctx != null) {
            try {
                Context mc = ctx.createPackageContext("com.vivo.camera.unlock", Context.CONTEXT_IGNORE_SECURITY);
                java.io.InputStream is = mc.getAssets().open(entry);
                java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int n;
                while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
                is.close();
                return new java.io.ByteArrayInputStream(bos.toByteArray());
            } catch (Throwable t) {
                Log.w(TAG, "open theme asset from package ctx failed: " + t);
            }
            try {
                android.content.pm.ApplicationInfo ai = ctx.getPackageManager()
                        .getApplicationInfo("com.vivo.camera.unlock", 0);
                java.util.zip.ZipFile zf = new java.util.zip.ZipFile(ai.sourceDir);
                byte[] data = readZipEntry(zf, "assets/" + entry);
                zf.close();
                if (data != null && data.length > 0) return new java.io.ByteArrayInputStream(data);
            } catch (Throwable t) {
                Log.w(TAG, "open theme asset from appInfo failed: " + t);
            }
        }
        return null;
    }

    private static byte[] buildThemeBytes(Context ctx, int id) {
        synchronized (sThemeCache) {
            byte[] cached = sThemeCache.get(id);
            if (cached != null) return cached;
        }
        int style = (id >> 4) & 0xf;
        int variant = id & 0xf;
        if (style < 0 || style >= THEME_ASSETS.length) return null;
        int[] sz = themeSize(variant);
        int W = sz[0], H = sz[1];
        java.io.InputStream in = null;
        try {
            in = openThemeAsset(ctx, "wmfb/" + THEME_ASSETS[style]);
            if (in == null) {
                Log.w(TAG, "theme asset stream null: " + THEME_ASSETS[style] + " path=" + sModulePath);
                return null;
            }
            android.graphics.Bitmap strip = android.graphics.BitmapFactory.decodeStream(in);
            if (strip == null) return null;
            int sw = strip.getWidth(), sh = strip.getHeight();
            android.graphics.Bitmap out = android.graphics.Bitmap.createBitmap(W, H, android.graphics.Bitmap.Config.ARGB_8888);
            android.graphics.Canvas cv = new android.graphics.Canvas(out);
            boolean wide = W > H;
            boolean square = W == H || variant == 3;
            int bandH = Math.round(W / 3.0f * ((wide || square) ? 0.70f : 1.0f));
            if (bandH > H * 2 / 5) bandH = H * 2 / 5;
            android.graphics.Paint paint = new android.graphics.Paint(android.graphics.Paint.FILTER_BITMAP_FLAG);
            // sample the theme's top background color and paint a smooth vertical gradient above the art band
            int y0 = 0;
            int y1 = Math.min(sh, 8);
            long sr = 0, sg = 0, sb = 0, n = 0;
            for (int y = y0; y < y1; y += 2) {
                for (int x = 0; x < sw; x += 4) {
                    int px = strip.getPixel(x, y);
                    int a = (px >>> 24) & 0xff;
                    if (a < 128) continue;
                    sr += (px >> 16) & 0xff;
                    sg += (px >> 8) & 0xff;
                    sb += px & 0xff;
                    n++;
                }
            }
            int baseR = n > 0 ? (int) (sr / n) : 244;
            int baseG = n > 0 ? (int) (sg / n) : 200;
            int baseB = n > 0 ? (int) (sb / n) : 210;
            int topR = baseR + (255 - baseR) / 6;
            int topG = baseG + (255 - baseG) / 6;
            int topB = baseB + (255 - baseB) / 6;
            int seamY = Math.max(1, H - bandH + 12);
            paint.setShader(new android.graphics.LinearGradient(0, 0, 0, seamY,
                    0xff000000 | (topR << 16) | (topG << 8) | topB,
                    0xff000000 | (baseR << 16) | (baseG << 8) | baseB,
                    android.graphics.Shader.TileMode.CLAMP));
            cv.drawRect(0, 0, W, seamY, paint);
            paint.setShader(null);
            android.graphics.Rect src = new android.graphics.Rect(0, 0, sw, sh);
            android.graphics.Rect dst = new android.graphics.Rect(0, H - bandH, W, H);
            cv.drawBitmap(strip, src, dst, paint);
            // The official Sanrio/PPMT frame carries the model wordmark in the cream
            // top band.  The camera's template has no dynamic logo element for it, so
            // paint it into the synthesized background (matching the preview banner).
            try {
                String modelName = deviceModelForFrame().trim();
                if (modelName.toLowerCase(java.util.Locale.ROOT).startsWith("vivo")) {
                    modelName = modelName.substring(4).trim();
                    if (modelName.isEmpty()) modelName = "X100 Pro";
                }
                String logoText = BRAND + " " + modelName;
                android.graphics.Paint tp = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                tp.setColor(0xff861f72);
                tp.setTextAlign(android.graphics.Paint.Align.CENTER);
                tp.setFakeBoldText(true);
                tp.setTypeface(android.graphics.Typeface.create("sans-serif", android.graphics.Typeface.BOLD));
                float textSize = W * 0.050f;
                tp.setTextSize(textSize);
                float frameH = themeFrameHeight(variant, W);
                float centerY = (H - frameH) + W * 0.055f;
                if (centerY < textSize * 1.2f) centerY = textSize * 1.2f;
                if (centerY > H - bandH - textSize) centerY = H - bandH - textSize;
                cv.drawText(logoText, W / 2.0f, centerY + textSize * 0.35f, tp);
            } catch (Throwable ignored) {
            }
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            out.compress(android.graphics.Bitmap.CompressFormat.JPEG, 90, bos);
            out.recycle();
            strip.recycle();
            byte[] bytes = bos.toByteArray();
            synchronized (sThemeCache) {
                sThemeCache.put(id, bytes);
            }
            return bytes;
        } catch (Throwable t) {
            Log.w(TAG, "build theme background failed: " + t);
            return null;
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) {}
        }
    }

    private static int fallbackDrawable(Context ctx) {
        if (ctx == null) return 0;
        int id = sFallbackDrawableId;
        if (id != 0) return id;
        try {
            id = ctx.getResources().getIdentifier("wm_texture_matrial_gold", "drawable", ctx.getPackageName());
            if (id == 0) {
                id = ctx.getResources().getIdentifier("wm_matrial_aigc_default_bg_3", "drawable", ctx.getPackageName());
            }
            if (id != 0) sFallbackDrawableId = id;
        } catch (Throwable ignored) {
        }
        return id;
    }

    private static void installMissingResourceFallback(ClassLoader cl) {
        try {
            Class<?> wm = Class.forName("com.android.camera.utils.watermark.WatermarkUtils", false, cl);
            Method getRes = wm.getDeclaredMethod("getResourceId", Context.class, String.class);
            XposedBridge.hookMethod(getRes, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    if (p.hasThrowable()) return;
                    Object r = p.getResult();
                    if (r instanceof Integer && ((Integer) r).intValue() == 0) {
                        Object nameObj = p.args.length > 1 ? p.args[1] : null;
                        String name = nameObj instanceof String ? (String) nameObj : "";
                        int theme = themeSentinelFor(name);
                        if (theme != 0) {
                            p.setResult(theme);
                            if (!sFallbackLogged) {
                                sFallbackLogged = true;
                                Log.i(TAG, "watermark theme background synthesized: " + name);
                            }
                            return;
                        }
                        int fallback = 0;
                        if (name.startsWith("R.drawable.") && p.args[0] instanceof Context) {
                            fallback = fallbackDrawable((Context) p.args[0]);
                        }
                        if (fallback != 0) {
                            p.setResult(fallback);
                            if (!sFallbackLogged) {
                                sFallbackLogged = true;
                                Log.i(TAG, "watermark missing drawable -> fallback texture: " + name);
                            }
                        } else {
                            p.setResult(-1);
                        }
                    }
                }
            });
            Class<?> utils = Class.forName("com.android.camera.utils.Utils", false, cl);
            Method getFile = utils.getDeclaredMethod("getFileContent", Context.class, int.class);
            XposedBridge.hookMethod(getFile, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    if (p.args[1] instanceof Integer) {
                        int id = ((Integer) p.args[1]).intValue();
                        if (isThemeId(id)) {
                            p.setResult(buildThemeBytes((Context) p.args[0], id));
                            return;
                        }
                        if (id <= 0) p.setResult(null);
                    }
                }
            });
            Class<?> bitmap = Class.forName("com.android.camera.utils.BitmapUtil", false, cl);
            Method dims = bitmap.getDeclaredMethod("getImageDimensions", Context.class, int.class);
            XposedBridge.hookMethod(dims, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    if (p.args[1] instanceof Integer) {
                        int id = ((Integer) p.args[1]).intValue();
                        if (isThemeId(id)) {
                            int[] sz = themeSize(id & 0xf);
                            p.setResult(new android.util.Size(sz[0], sz[1]));
                            return;
                        }
                        if (id <= 0) p.setResult(new android.util.Size(0, 0));
                    }
                }
            });

            // --- Sanrio online-style support (items 1..5 after selection) ---
            // ql.i.F only keeps key_water_mark_sanrio_mode_selection when the per-style
            // directory returned by getWmSanrioFilePath() exists; create it on demand.
            Method sanrioDir = wm.getDeclaredMethod("getWmSanrioFilePath", Context.class, String.class, int.class);
            XposedBridge.hookMethod(sanrioDir, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    if (p.hasThrowable()) return;
                    Object r = p.getResult();
                    if (!(r instanceof String)) return;
                    String path = (String) r;
                    int slash = path.lastIndexOf('/');
                    String leaf = slash >= 0 ? path.substring(slash + 1) : path;
                    if (!leaf.startsWith("sanrio_") || "sanrio_null".equals(leaf) || "null".equals(leaf)) return;
                    try {
                        java.io.File dir = new java.io.File(path);
                        if (!dir.exists()) {
                            boolean ok = dir.mkdirs();
                            Log.i(TAG, "sanrio dir ready=" + ok + " " + path);
                        }
                    } catch (Throwable t) {
                        Log.w(TAG, "sanrio dir create failed: " + t);
                    }
                }
            });

            // The online background path is /sanrio_download/<style>/<basename>.png,
            // read through Utils.getFileContent(Context,String) and
            // BitmapUtil.getImageDimensions(Context,String).  Serve synthesized bytes
            // for the selected style without requiring a real network download.
            Method getFileStr = utils.getDeclaredMethod("getFileContent", Context.class, String.class);
            XposedBridge.hookMethod(getFileStr, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    if (p.args.length > 1 && p.args[1] instanceof String) {
                        int id = themeSentinelForPath((String) p.args[1]);
                        if (id != 0) {
                            Log.i(TAG, "sanrio file background synthesized: " + p.args[1] + " id=" + Integer.toHexString(id));
                            p.setResult(buildThemeBytes((Context) p.args[0], id));
                        }
                    }
                }
            });
            Method dimsStr = bitmap.getDeclaredMethod("getImageDimensions", Context.class, String.class);
            XposedBridge.hookMethod(dimsStr, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    if (p.args.length > 1 && p.args[1] instanceof String) {
                        int id = themeSentinelForPath((String) p.args[1]);
                        if (id != 0) {
                            int[] sz = themeSize(id & 0xf);
                            p.setResult(new android.util.Size(sz[0], sz[1]));
                        }
                    }
                }
            });
            Log.i(TAG, "watermark missing-resource fallback installed");
        } catch (Throwable t) {
            Log.w(TAG, "watermark resource fallback failed: " + t);
        }
    }

    private static Map<?, ?> poolMap() {
        Map<?, ?> cached = sPool;
        if (cached != null) return cached;
        if (sPoolFailed || sCl == null) return null;
        try {
            Class<?> cls = Class.forName("mm.j", true, sCl);
            Field f = null;
            try {
                f = cls.getDeclaredField("c");
            } catch (NoSuchFieldException ignored) {
                for (Field cand : cls.getDeclaredFields()) {
                    if (Modifier.isStatic(cand.getModifiers()) && Map.class.isAssignableFrom(cand.getType())) {
                        f = cand;
                        break;
                    }
                }
            }
            if (f == null) {
                sPoolFailed = true;
                Log.w(TAG, "watermark pool field c not found");
                return null;
            }
            f.setAccessible(true);
            Object v = f.get(null);
            if (v instanceof Map) {
                Map<?, ?> map = (Map<?, ?>) v;
                if (!map.isEmpty()) {
                    sPool = map;
                    return map;
                }
            }
        } catch (Throwable t) {
            sPoolFailed = true;
            Log.w(TAG, "watermark pool unavailable: " + t);
        }
        return null;
    }

    private static boolean isSafe(String id) {
        return id != null && !id.isEmpty();
    }

    private static String[] mergeWithPool(String[] orig) {
        Map<?, ?> pool = poolMap();
        if (pool == null || pool.isEmpty()) return orig;
        LinkedHashSet<String> ids = new LinkedHashSet<>();
        if (orig != null) {
            for (String s : orig) {
                if (s != null && !s.isEmpty()) ids.add(s);
            }
        }
        int before = ids.size();
        for (Object k : pool.keySet()) {
            if (k instanceof String && isSafe((String) k)) ids.add((String) k);
        }
        if (ids.size() == before) return orig;
        String[] out = ids.toArray(new String[0]);
        if (!sSupportLogged) {
            sSupportLogged = true;
            Log.i(TAG, "watermark templates unlocked: " + before + " -> " + out.length);
        }
        return out;
    }

    private static void initTemplateMethods(Object tpl) throws Exception {
        if (sClone != null && sSetShow != null && sSetSelected != null) return;
        Class<?> cls = tpl.getClass();
        sClone = cls.getMethod("clone");
        sSetShow = cls.getMethod("setShow", boolean.class);
        sSetSelected = cls.getMethod("setSelected", boolean.class);
    }

    @SuppressWarnings("unchecked")
    private static void enrichCoreMap(Object jsonObj) throws Exception {
        Map<?, ?> pool = poolMap();
        if (pool == null || pool.isEmpty()) return;
        Field coreField = jsonObj.getClass().getDeclaredField("coreMap");
        coreField.setAccessible(true);
        Object coreObj = coreField.get(jsonObj);
        if (!(coreObj instanceof Map)) return;
        Map<Object, Object> core = (Map<Object, Object>) coreObj;
        int removed = 0;
        java.util.Iterator<Map.Entry<Object, Object>> it = core.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry<Object, Object> e = it.next();
            Object k = e.getKey();
            if (!(k instanceof String) || !isSafe((String) k)) {
                it.remove();
                removed++;
            }
        }
        int added = 0;
        int shown = 0;
        for (Map.Entry<?, ?> pe : pool.entrySet()) {
            Object key = pe.getKey();
            Object poolTpl = pe.getValue();
            if (!(key instanceof String) || poolTpl == null || !isSafe((String) key)) continue;
            String id = (String) key;
            initTemplateMethods(poolTpl);
            Object existing = core.get(id);
            if (existing == null) {
                Object copy = sClone.invoke(poolTpl);
                if (copy == null) continue;
                sSetShow.invoke(copy, Boolean.TRUE);
                sSetSelected.invoke(copy, Boolean.FALSE);
                core.put(id, copy);
                added++;
            } else {
                sSetShow.invoke(existing, Boolean.TRUE);
                shown++;
            }
        }
        if (!sInjectLogged || added > 0 || removed > 0) {
            sInjectLogged = true;
            Log.i(TAG, "watermark coreMap added=" + added + " removed=" + removed
                    + " shown=" + shown + " total=" + core.size());
        }
    }

    private static boolean isBranded(String model) {
        return model.regionMatches(true, 0, BRAND + " ", 0, BRAND.length() + 1);
    }

    private static void installModel(ClassLoader cl, final String model) {
        try {
            Class<?> utils = Class.forName("com.android.camera.utils.watermark.WatermarkUtils", false, cl);
            Class<?> logoCls = Class.forName("com.android.camera.utils.watermark.WMLogo", false, cl);
            final Constructor<?> logoCtor = logoCls.getConstructor(String.class);
            final Field title = logoCls.getDeclaredField("title");
            final Field product = logoCls.getDeclaredField("product");
            title.setAccessible(true);
            product.setAccessible(true);
            final boolean branded = isBranded(model);
            final String limited = model.length() >= 16 ? model.substring(0, 15) : model;

            Method text = utils.getDeclaredMethod("generateLogoText", boolean.class);
            XposedBridge.hookMethod(text, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) throws Throwable {
                    try {
                        Object parts = logoCtor.newInstance(model);
                        if (!branded) {
                            title.set(parts, BRAND);
                            product.set(parts, model);
                        }
                        p.setResult(parts);
                    } catch (Throwable t) {
                        Log.w(TAG, "watermark logo build failed: " + t);
                    }
                }
            });
            Method limitedMethod = utils.getDeclaredMethod("getLogoLimitName");
            XposedBridge.hookMethod(limitedMethod, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    p.setResult(limited);
                }
            });
            if (!sModelLogged) {
                sModelLogged = true;
                Log.i(TAG, "watermark model text = " + model);
            }
        } catch (Throwable t) {
            Log.w(TAG, "watermark model hook failed: " + t);
        }
    }
}