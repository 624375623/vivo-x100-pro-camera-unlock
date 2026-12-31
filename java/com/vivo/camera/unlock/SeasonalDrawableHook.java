package com.vivo.camera.unlock;

import android.app.Application;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.widget.ImageView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;

public final class SeasonalDrawableHook extends XC_MethodHook {
    private static final String TAG = "VivoCamUnlock";
    private static final String[] THEME_ASSETS = new String[]{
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

    private static final Map<Integer, String[]> entries = new HashMap<Integer, String[]>();
    private static final Map<String, byte[]> cache = new HashMap<String, byte[]>();
    private static boolean installed = false;

    private static synchronized void loadIndex() {
        if (!entries.isEmpty()) return;
        InputStream in = null;
        BufferedReader br = null;
        try {
            in = WatermarkHook.openThemeAsset(null, "seasonal/index.txt");
            if (in == null) {
                Log.w(TAG, "seasonal drawable index unavailable");
                return;
            }
            br = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            String line;
            while ((line = br.readLine()) != null) {
                line = line.trim();
                if (line.isEmpty() || line.charAt(0) == '#') continue;
                String[] parts = line.replace("\r", "").split("\\s+");
                if (parts.length < 3) continue;
                int id;
                try {
                    String hex = parts[0];
                    if (hex.startsWith("0x") || hex.startsWith("0X")) hex = hex.substring(2);
                    id = (int) Long.parseLong(hex, 16);
                } catch (Throwable t) {
                    continue;
                }
                entries.put(Integer.valueOf(id), new String[]{parts[0], parts[1], parts.length > 2 ? parts[2] : "0", parts.length > 3 ? parts[3] : "0"});
            }
        } catch (Throwable t) {
            Log.w(TAG, "seasonal drawable index failed", t);
        } finally {
            try { if (br != null) br.close(); } catch (Throwable ignored) {}
            try { if (in != null) in.close(); } catch (Throwable ignored) {}
        }
    }

    private static synchronized byte[] loadPath(String path, String cacheKey) {
        byte[] cached = cache.get(cacheKey);
        if (cached != null) return cached;
        InputStream in = null;
        try {
            in = WatermarkHook.openThemeAsset(null, path);
            if (in == null) return null;
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            byte[] data = out.toByteArray();
            cache.put(cacheKey, data);
            return data;
        } catch (Throwable t) {
            Log.w(TAG, "seasonal drawable load failed " + path, t);
            return null;
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) {}
        }
    }

    private static Drawable handleThemeSentinel(Resources res, int id) {
        if ((id & 0xFF000000) != 0x7E000000) return null;
        int style = (id >> 4) & 0xF;
        if (style < 0 || style >= THEME_ASSETS.length) return null;
        String path = "wmfb/" + THEME_ASSETS[style];
        byte[] data = loadPath(path, path);
        if (data == null || data.length == 0) return null;
        Bitmap bm = BitmapFactory.decodeByteArray(data, 0, data.length);
        if (bm == null) return null;
        Log.i(TAG, "theme banner drawable replaced style=" + style + " " + bm.getWidth() + "x" + bm.getHeight());
        return new BitmapDrawable(res, bm);
    }

    public static Drawable getSeasonalDrawable(Resources res, int id) {
        try {
            if (res == null) return null;
            Drawable sentinel = handleThemeSentinel(res, id);
            if (sentinel != null) return sentinel;
            String[] entry = entries.get(Integer.valueOf(id));
            if (entry == null) return null;
            if (!entry[1].equals(res.getResourceEntryName(id))) return null;
            if (!"com.android.camera".equals(res.getResourcePackageName(id))) return null;
            byte[] data = loadPath("seasonal/" + entry[1], "seasonal/" + entry[1]);
            if (data == null || data.length == 0) return null;
            Bitmap bm = BitmapFactory.decodeByteArray(data, 0, data.length);
            if (bm == null) return null;
            Log.i(TAG, "seasonal drawable replaced " + entry[1] + " " + bm.getWidth() + "x" + bm.getHeight());
            return new BitmapDrawable(res, bm);
        } catch (Throwable t) {
            Log.w(TAG, "seasonal drawable build error id=0x" + Integer.toHexString(id), t);
            return null;
        }
    }

    private static boolean isMappedId(int id) {
        return (id & 0xFF000000) == 0x7E000000 || entries.containsKey(Integer.valueOf(id));
    }

    @Override
    protected void beforeHookedMethod(MethodHookParam param) throws Throwable {
        try {
            Object[] args = param.args;
            if (args == null || args.length < 1 || !(args[0] instanceof Integer)) return;
            int id = ((Integer) args[0]).intValue();
            if (!(param.thisObject instanceof Resources)) return;
            if (!isMappedId(id)) return;
            Drawable d = getSeasonalDrawable((Resources) param.thisObject, id);
            if (d != null) param.setResult(d);
        } catch (Throwable t) {
            Log.w(TAG, "seasonal drawable hook error", t);
        }
    }

    private static final class GlideLoadHook extends XC_MethodHook {
        private final Field contextField;
        private final Method loadDrawable;

        GlideLoadHook(Field contextField, Method loadDrawable) {
            this.contextField = contextField;
            this.loadDrawable = loadDrawable;
        }

        @Override
        protected void beforeHookedMethod(MethodHookParam param) throws Throwable {
            try {
                Object[] args = param.args;
                if (args == null || args.length < 1 || !(args[0] instanceof Integer)) return;
                int id = ((Integer) args[0]).intValue();
                if (!isMappedId(id)) return;
                Context ctx = (Context) contextField.get(param.thisObject);
                if (ctx == null) return;
                Drawable d = getSeasonalDrawable(ctx.getResources(), id);
                if (d == null) return;
                Object builder = loadDrawable.invoke(param.thisObject, d);
                if (builder != null) {
                    param.setResult(builder);
                    Log.i(TAG, "glide seasonal bypass id=0x" + Integer.toHexString(id));
                }
            } catch (Throwable t) {
                Log.w(TAG, "glide seasonal bypass error", t);
            }
        }
    }

    private static final class BannerLoadHook extends XC_MethodHook {
        @Override
        protected void beforeHookedMethod(MethodHookParam param) throws Throwable {
            try {
                Object[] args = param.args;
                if (args == null || args.length != 2) return;
                if (!(args[0] instanceof ImageView) || !(args[1] instanceof Integer)) return;
                int id = ((Integer) args[1]).intValue();
                if (!isMappedId(id)) return;
                ImageView iv = (ImageView) args[0];
                Drawable d = getSeasonalDrawable(iv.getContext().getResources(), id);
                if (d == null) return;
                iv.setImageDrawable(d);
                param.setResult(null);
                Log.i(TAG, "banner seasonal bypass id=0x" + Integer.toHexString(id));
            } catch (Throwable t) {
                Log.w(TAG, "banner seasonal bypass error", t);
            }
        }
    }

    private static final String GLIDE_CACHE_MARKER = ".vivo_cam_unlock_glide_1752";

    private static void deleteChildren(File dir) {
        if (dir == null || !dir.exists()) return;
        File[] children = dir.listFiles();
        if (children == null) return;
        for (File child : children) deleteTree(child);
    }

    private static void deleteTree(File f) {
        if (f == null || !f.exists()) return;
        if (f.isDirectory()) {
            File[] children = f.listFiles();
            if (children != null) {
                for (File child : children) deleteTree(child);
            }
        }
        try { f.delete(); } catch (Throwable ignored) {}
    }

    private static synchronized void clearOldGlideCache(Context context) {
        if (context == null) return;
        try {
            File marker = new File(context.getFilesDir(), GLIDE_CACHE_MARKER);
            if (marker.exists()) return;
            File cacheDir = context.getCacheDir();
            if (cacheDir != null) {
                deleteTree(new File(cacheDir, "image_manager_disk_cache"));
            }
            try {
                File external = context.getExternalCacheDir();
                if (external != null) deleteTree(new File(external, "image_manager_disk_cache"));
            } catch (Throwable ignored) {}
            try { marker.createNewFile(); } catch (Throwable ignored) {}
            Log.i(TAG, "glide disk cache cleared for updated seasonal assets");
        } catch (Throwable t) {
            Log.w(TAG, "glide disk cache clear failed", t);
        }
    }

    private static void hookGlide(ClassLoader cl) {
        try {
            Class<?> rm = cl.loadClass("com.bumptech.glide.RequestManager");
            Field f = rm.getDeclaredField("context");
            f.setAccessible(true);
            Method loadInt = rm.getDeclaredMethod("load", Integer.class);
            Method loadDrawable = rm.getDeclaredMethod("load", Drawable.class);
            XposedBridge.hookMethod(loadInt, new GlideLoadHook(f, loadDrawable));
            Log.i(TAG, "glide RequestManager.load(Integer) hooked");
        } catch (Throwable t) {
            Log.w(TAG, "glide RequestManager hook failed", t);
        }
        try {
            Class<?> rb = cl.loadClass("com.bumptech.glide.RequestBuilder");
            Field f = rb.getDeclaredField("context");
            f.setAccessible(true);
            Method loadInt = rb.getDeclaredMethod("load", Integer.class);
            Method loadDrawable = rb.getDeclaredMethod("load", Drawable.class);
            XposedBridge.hookMethod(loadInt, new GlideLoadHook(f, loadDrawable));
            Log.i(TAG, "glide RequestBuilder.load(Integer) hooked");
        } catch (Throwable t) {
            Log.w(TAG, "glide RequestBuilder hook failed", t);
        }
    }

    private static void hookBanner(ClassLoader cl) {
        try {
            Class<?> banner = cl.loadClass("com.android.camera.ui.settingsui.watermarkview.WatermarkBanner");
            int count = 0;
            for (Method m : banner.getDeclaredMethods()) {
                if (!"b0".equals(m.getName()) && !"c0".equals(m.getName())) continue;
                Class<?>[] ps = m.getParameterTypes();
                if (ps.length == 2 && ps[0] == ImageView.class && ps[1] == Integer.TYPE) {
                    try { m.setAccessible(true); } catch (Throwable ignored) {}
                    XposedBridge.hookMethod(m, new BannerLoadHook());
                    count++;
                }
            }
            Log.i(TAG, "banner image bypass hooks=" + count);
        } catch (Throwable t) {
            Log.w(TAG, "banner image bypass failed", t);
        }
    }

    private static void hookAppStart() {
        try {
            XposedBridge.hookAllMethods(Application.class, "onCreate", new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam param) throws Throwable {
                    try {
                        if (param.thisObject instanceof Context) {
                            clearOldGlideCache((Context) param.thisObject);
                        }
                    } catch (Throwable t) {
                        Log.w(TAG, "app start cache clear error", t);
                    }
                }
            });
            Log.i(TAG, "application start hook installed");
        } catch (Throwable t) {
            Log.w(TAG, "application start hook failed", t);
        }
    }

    public static synchronized void install(ClassLoader cl) {
        if (installed) return;
        installed = true;
        try {
            loadIndex();
            SeasonalDrawableHook hook = new SeasonalDrawableHook();
            java.lang.reflect.Method m = Resources.class.getDeclaredMethod("getDrawable", new Class[]{Integer.TYPE, Resources.Theme.class});
            XposedBridge.hookMethod(m, hook);
            try {
                java.lang.reflect.Method m1 = Resources.class.getDeclaredMethod("getDrawable", new Class[]{Integer.TYPE});
                XposedBridge.hookMethod(m1, hook);
            } catch (Throwable ignored) {}
            try {
                java.lang.reflect.Method m2 = Resources.class.getDeclaredMethod("getDrawableForDensity", new Class[]{Integer.TYPE, Integer.TYPE, Resources.Theme.class});
                XposedBridge.hookMethod(m2, hook);
            } catch (Throwable ignored) {}
            try {
                java.lang.reflect.Method m3 = Resources.class.getDeclaredMethod("getDrawableForDensity", new Class[]{Integer.TYPE, Integer.TYPE});
                XposedBridge.hookMethod(m3, hook);
            } catch (Throwable ignored) {}
            hookGlide(cl);
            hookBanner(cl);
            hookAppStart();
            Log.i(TAG, "seasonal drawable hook installed entries=" + entries.size());
        } catch (Throwable t) {
            Log.w(TAG, "seasonal drawable hook not installed", t);
        }
    }
}
