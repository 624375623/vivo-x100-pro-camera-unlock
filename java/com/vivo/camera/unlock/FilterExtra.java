package com.vivo.camera.unlock;

import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

/** Appends X100-native configured but hidden filters to camera filter lists. */
public final class FilterExtra {
    private static final String TAG = "[VivoCamUnlock] ";
    private static boolean sApplied = false;

    private static final String[] EXTRA = new String[] {
        "stylecolor_nature",
        "morocco",
        "shinjuku",
        "blackgold_city",
        "cyberpunk",
        "clearsky",
        "bubble",
        "high_contrast_black_white"
    };

    private FilterExtra() {}

    public static synchronized void apply(ClassLoader cl) {
        if (sApplied) return;
        sApplied = true;
        try {
            Class<?> db = Class.forName("com.android.camera.featureconfig.configuration.database.FilterDataBase", true, cl);
            String[] fields = new String[] {
                "movie10_filter_names_string",
                "movie14_filter_names_string_x100"
            };
            for (String fn : fields) {
                try {
                    Field f = db.getField(fn);
                    Object val = f.get(null);
                    if (!(val instanceof List)) {
                        XposedBridge.log(TAG + "filter extra field not list: " + fn);
                        continue;
                    }
                    @SuppressWarnings("unchecked")
                    List<Object> src = (List<Object>) val;
                    ArrayList<Object> out = new ArrayList<Object>(src.size() + EXTRA.length);
                    out.addAll(src);
                    int added = 0;
                    for (String id : EXTRA) {
                        if (!out.contains(id)) {
                            out.add(id);
                            added++;
                        }
                    }
                    f.set(null, out);
                    XposedBridge.log(TAG + "filter extra " + fn + " added=" + added + " total=" + out.size());
                } catch (Throwable t) {
                    XposedBridge.log(TAG + "filter extra " + fn + " err=" + t);
                }
            }
        } catch (Throwable t) {
            XposedBridge.log(TAG + "filter extra error: " + t);
        }
    }
}
