package com.vivo.camera.unlock;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Adds S60 portrait styles and ZEISS nature scenery style on X100 Pro. */
public final class StyleHook {
    private static final String TAG = "[VivoCamUnlock] ";
    private static boolean sInstalled = false;
    private static final Set<String> sLoggedModes = new HashSet<String>();
    private static Context sCtx;

    private static final String[] PORTRAIT_REAR = new String[] {
        "new_texture_for_polaroid_fs_v4",
        "new_texture_for_polaroid_fs_v40",
        "new_texture_for_polaroid_fr",
        "new_texture_for_polaroid_bll",
        "holiday_v2",
        "ricoh_gr_blue",
        "hanabi_filter",
        "ricoh_gr_green",
        "french_impression",
        "ccd_vintage_rear",
        "back_low_light_portrait",
        "stylecolor_nature"
    };

    private static final String[] PORTRAIT_FRONT = new String[] {
        "new_texture_for_polaroid_fs_v4_front",
        "new_texture_for_polaroid_fs_v40_front",
        "new_texture_for_polaroid_fr_front",
        "new_texture_for_polaroid_bll_front",
        "warm_sun",
        "hanabi_filter",
        "ricoh_gr_green",
        "ccd_vintage_front",
        "front_low_light_portrait",
        "stylecolor_nature"
    };

    private static final String[] SCENERY = new String[] {
        "stylecolor_nature"
    };

    private StyleHook() {}

    public static synchronized void install(ClassLoader cl) {
        if (sInstalled) return;
        sInstalled = true;
        try {
            sCtx = getAppContext();
            String[] classNames = new String[] {
                "com.android.camera.featureconfig.FeatureConfig_meat_PD2324",
                "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT",
                "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX",
                "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT",
                "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC",
                "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC$$MEAT"
            };
            XC_MethodHook hook = new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) throws Throwable {
                    if (p.hasThrowable()) return;
                    Object res = p.getResult();
                    if (!(res instanceof ArrayList) || p.args == null || p.args.length < 2) return;
                    String mode = String.valueOf(p.args[0]);
                    boolean front = Boolean.TRUE.equals(p.args[1]);
                    Object[] extraArgs = p.args.length > 3 && p.args[3] instanceof Object[]
                            ? (Object[]) p.args[3] : null;
                    if (extraArgs != null && extraArgs.length > 0 && extraArgs[0] instanceof Integer) {
                        int variant = ((Integer) extraArgs[0]).intValue();
                        if ("portrait".equalsIgnoreCase(mode) && variant == 5) return; // high-res portrait
                        if ("scenery".equalsIgnoreCase(mode) && variant == 4) return; // remosaic scenery
                    }
                    String[] add = null;
                    String key = null;
                    if ("portrait".equalsIgnoreCase(mode)) {
                        add = front ? PORTRAIT_FRONT : PORTRAIT_REAR;
                        key = front ? "portrait_front" : "portrait_rear";
                    } else if ("scenery".equalsIgnoreCase(mode) && !front) {
                        add = SCENERY;
                        key = "scenery_rear";
                    }
                    if (add == null) return;
                    List src = (List) res;
                    ArrayList out = new ArrayList(src.size() + add.length);
                    out.addAll(src);
                    int appended = 0;
                    for (String id : add) {
                        if (out.contains(id)) continue;
                        if (!isStyleAvailable(id)) {
                            logOnce("skip_unavailable_" + id, TAG + "style missing resource: " + id);
                            continue;
                        }
                        out.add(id);
                        appended++;
                    }
                    if (appended > 0) {
                        p.setResult(out);
                        logOnce("mode_" + key, TAG + "style hook " + key + " appended=" + appended + " total=" + out.size());
                    }
                }
            };
            int installed = 0;
            for (String cn : classNames) {
                try {
                    Class<?> c = Class.forName(cn, false, cl);
                    boolean found = false;
                    for (Method m : c.getDeclaredMethods()) {
                        if ("getStyleVersion".equals(m.getName()) && m.getParameterTypes().length == 4) {
                            XposedBridge.hookMethod(m, hook);
                            installed++;
                            found = true;
                            break;
                        }
                    }
                    XposedBridge.log(TAG + "style hook class " + cn + " found=" + found);
                } catch (Throwable t) {
                    XposedBridge.log(TAG + "style hook class " + cn + " err=" + t);
                }
            }
            XposedBridge.log(TAG + "style hook installed=" + installed);
            // Portrait live photo support was reverted: X100's live-photo engine cannot
            // encode portrait motion photos; do not force isSupportLivePhoto("portrait")
            // and do not install portrait live-photo compatibility hooks.
            installStyleSupportHook(cl);
            // v1.7.28: pre-reset injection polluted the module support map with unfiltered
            // preference objects (e.g. pref_video_style_blur_level) and crashed startup.
            installFrontFlashGuardHook(cl);
            installPortraitFrontStyleHook(cl);
            installPortraitFrontStyleClickHook(cl);
            installPortraitFrontStyleDiagHook(cl);
            installPortraitCameraTypeGuardHook(cl);
            installZoomUiCrashGuardHook(cl);
        } catch (Throwable t) {
            XposedBridge.log(TAG + "style hook install error: " + t);
        }
    }

    /**
     * X100's support table marks pref_custom_style_key unsupported for front portrait, so
     * FilterPortraitManager.initMenuData() leaves the style menu empty and StyleSideButton
     * hides itself. Force that setting supported for portrait front so resetStyleData()
     * populates the front style list and the "风格" button is shown.
     */
    private static void installStyleSupportHook(final ClassLoader cl) {
        try {
            Class<?> mgr = Class.forName("com.android.camera.setting.SettingManager", false, cl);
            Method m = mgr.getDeclaredMethod("isSupportSetting", String.class);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (p.hasThrowable() || p.args == null || p.args.length < 1) return;
                        if (!"pref_custom_style_key".equals(String.valueOf(p.args[0]))) return;
                        Object r = p.getResult();
                        if (r instanceof Boolean && ((Boolean) r).booleanValue()) return;
                        Object self = p.thisObject;
                        Object moduleObj = HookUtil.callNoArg(self, "getCurrentModuleId");
                        Object moduleId = HookUtil.callNoArg(moduleObj, "getModuleId");
                        if (!"portrait".equals(String.valueOf(moduleId))) return;
                        Object cameraObj = HookUtil.callNoArg(self, "getCurrentCameraId");
                        Object frontObj = HookUtil.callNoArg(cameraObj, "isFront");
                        if (!Boolean.TRUE.equals(frontObj)) return;
                        p.setResult(Boolean.TRUE);
                        logOnce("portrait_front_style_support",
                                TAG + "portrait front style support forced -> true");
                    } catch (Throwable t) {
                        logOnce("portrait_front_style_support_err",
                                TAG + "portrait front style support error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait front style support hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front style support hook install error: " + t);
        }

        // The per-module support map is what PreferenceList.isSupport() consults. The
        // isSupportSetting() override alone only fixes the menu; StyleAddition still ignores
        // setting changes because its PreferenceList lacks pref_custom_style_key. Add the real
        // preference object into the map after it is rebuilt for portrait + front.
        try {
            Class<?> ctxCls = Class.forName(
                    "com.android.camera.setting.SettingBusinessContext", false, cl);
            Method m = ctxCls.getDeclaredMethod("setModuleSupportPreference",
                    boolean.class, boolean.class, boolean.class, boolean.class);
            m.setAccessible(true);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        Object self = p.thisObject;
                        Object cam = HookUtil.getObject(self, "mCurrentCamera");
                        Object mod = HookUtil.getObject(self, "mCurrentModule");
                        if (cam == null || mod == null) return;
                        if (!"portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")))) return;
                        if (!Boolean.TRUE.equals(HookUtil.callNoArg(cam, "isFront"))) return;
                        Object all = HookUtil.getObject(self, "mAllPreference");
                        Object sup = HookUtil.getObject(self, "mModuleSupportPreference");
                        if (!(all instanceof java.util.Map) || !(sup instanceof java.util.Map)) return;
                        java.util.Map allMap = (java.util.Map) all;
                        java.util.Map supMap = (java.util.Map) sup;
                        int added = 0;
                        for (Object k : allMap.keySet()) {
                            String ks = String.valueOf(k);
                            if (!("pref_custom_style_key".equals(ks)
                                    || "pref_custom_style_parmeter_key".equals(ks)
                                    || "pref_style_child_params_key".equals(ks))) continue;
                            if (!supMap.containsKey(ks) && allMap.get(k) != null) {
                                supMap.put(ks, allMap.get(k));
                                added++;
                            }
                        }
                        if (added > 0) {
                            logOnce("portrait_front_style_map",
                                    TAG + "portrait front style prefs injected into support map: " + added);
                            Log.i("VivoCamUnlock", "portrait front style prefs injected into support map: " + added);
                        }
                    } catch (Throwable t) {
                        logOnce("portrait_front_style_map_err",
                                TAG + "portrait front style map inject error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait front style support map hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front style support map hook install error: " + t);
        }

        try {
            Class<?> add = Class.forName("com.android.camera.addition.style.StyleAddition", false, cl);
            Method m = add.getDeclaredMethod("configPreviewParam",
                    Class.forName("com.android.camera.utils.cameradevice.param.CameraParam", false, cl),
                    Class.forName("com.android.camera.cameradevice.api.param.PreviewParam", false, cl));
            m.setAccessible(true);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        Object self = p.thisObject;
                        Object sm = HookUtil.getObject(self, "mSettingManager");
                        Object mod = HookUtil.callNoArg(sm, "getCurrentModuleId");
                        if (!"portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")))) return;
                        Object cam = HookUtil.callNoArg(sm, "getCurrentCameraId");
                        if (!Boolean.TRUE.equals(HookUtil.callNoArg(cam, "isFront"))) return;
                        Object pref = HookUtil.callOneArg(sm, "findCameraPreferenceFromKey", "pref_custom_style_key");
                        Object cur = HookUtil.callNoArg(pref, "getCurrentData");
                        String id = cur == null ? "null" : String.valueOf(HookUtil.getObject(cur, "id"));
                        Object sp = null;
                        try { sp = HookUtil.getObject(self, "styleParameter"); } catch (Throwable ignored) {}
                        if (sLoggedModes.add("preview_" + id)) {
                            String msg = TAG + "portrait front preview style=" + id + " param=" + sp;
                            XposedBridge.log(msg);
                            Log.i("VivoCamUnlock", "portrait front preview style=" + id + " param=" + sp);
                        }
                    } catch (Throwable t) {
                        logOnce("style_preview_diag_err", TAG + "style preview diag error: " + t);
                        Log.i("VivoCamUnlock", "style preview diag error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait front style preview diag hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front style preview diag install error: " + t);
        }

        try {
            Class<?> mgr = Class.forName("com.android.camera.setting.SettingManager", false, cl);
            Method m = mgr.getDeclaredMethod("changeSetting", String.class, String.class);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (p.args == null || p.args.length < 2) return;
                        String k = String.valueOf(p.args[0]);
                        if (!k.startsWith("pref_style_") && !"pref_custom_style_key".equals(k)) return;
                        if (sLoggedModes.add("set_" + k + "_" + p.args[1])) {
                            String msg = TAG + "style setting changed " + k + "=" + p.args[1]
                                    + " throw=" + p.getThrowable();
                            XposedBridge.log(msg);
                            Log.i("VivoCamUnlock", "style setting changed " + k + "=" + p.args[1]);
                        }
                    } catch (Throwable ignored) {
                    }
                }
            });
            XposedBridge.log(TAG + "style setting change log hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "style setting change log hook error: " + t);
        }
    }

    /**
     * Inject style preferences into the support map inside filterSettingForModule(), i.e.
     * BEFORE resetValuesForModule()/filterCurrentModuleGroup() run. The earlier after-hook on
     * setModuleSupportPreference() ran too late: resetValuesForModule() had already reset the
     * front preference data and built PreferenceList without-style data, so changeSetting()
     * could not resolve appended front style ids and StyleAddition never updated the preview.
     */
    private static void installPortraitFrontPreResetHook(final ClassLoader cl) {
        try {
            Class<?> ssm = Class.forName(
                    "com.android.camera.setting.SettingSupportManager", false, cl);
            Method target = null;
            for (Method mm : ssm.getDeclaredMethods()) {
                if ("filterSettingForModule".equals(mm.getName())
                        && mm.getParameterTypes().length == 5
                        && java.util.Map.class.isAssignableFrom(mm.getParameterTypes()[0])) {
                    target = mm;
                    break;
                }
            }
            if (target == null) {
                XposedBridge.log(TAG + "portrait front pre-reset hook target not found");
                return;
            }
            target.setAccessible(true);
            XposedBridge.hookMethod(target, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (p.args == null || p.args.length < 1 || !(p.args[0] instanceof java.util.Map)) return;
                        Object self = p.thisObject;
                        Object sm = HookUtil.getObject(self, "mSetting");
                        if (sm == null) return;
                        Object mod = HookUtil.callNoArg(sm, "getCurrentModuleId");
                        if (!"portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")))) return;
                        Object cam = HookUtil.callNoArg(sm, "getCurrentCameraId");
                        if (!Boolean.TRUE.equals(HookUtil.callNoArg(cam, "isFront"))) return;
                        Object ctx = HookUtil.callNoArg(sm, "context");
                        if (ctx == null) return;
                        Object all = HookUtil.getObject(ctx, "mAllPreference");
                        if (!(all instanceof java.util.Map)) return;
                        java.util.Map allMap = (java.util.Map) all;
                        java.util.Map sup = (java.util.Map) p.args[0];
                        int added = 0;
                        for (Object k : allMap.keySet()) {
                            String ks = String.valueOf(k);
                            if (!("pref_custom_style_key".equals(ks)
                                    || "pref_custom_style_parmeter_key".equals(ks)
                                    || "pref_style_child_params_key".equals(ks))) continue;
                            if (!sup.containsKey(ks) && allMap.get(k) != null) {
                                sup.put(ks, allMap.get(k));
                                added++;
                            }
                        }
                        if (added > 0) {
                            logOnce("portrait_front_pre_reset_" + added,
                                    TAG + "portrait front style prefs injected before reset: " + added);
                            Log.i("VivoCamUnlock",
                                    "portrait front style prefs injected before reset: " + added);
                        }
                    } catch (Throwable t) {
                        logOnce("portrait_front_pre_reset_err",
                                TAG + "portrait front pre-reset inject error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait front pre-reset support map hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front pre-reset hook install error: " + t);
        }
    }

    /**
     * Some style mutex entries (e.g. ccd_vintage_front / front_low_light_portrait) try to set
     * pref_camera_flashmode_key=3, but the front portrait flash preference has no value 3 and
     * UIListPreference.setValue() throws IllegalArgumentException, aborting the whole style
     * change. Skip that non-applicable flash value for front portrait instead of throwing.
     */
    private static void installFrontFlashGuardHook(final ClassLoader cl) {
        try {
            Class<?> prefCls = Class.forName(
                    "com.android.camera.setting.preference.UIListPreference", false, cl);
            XC_MethodHook hook = new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (p.args == null || p.args.length < 1 || !(p.args[0] instanceof String)) return;
                        Object self = p.thisObject;
                        String value = String.valueOf(p.args[0]);
                        Object has = HookUtil.callOneArg(self, "hasDataItemValue", value);
                        if (Boolean.TRUE.equals(has)) return;
                        String key = "?";
                        try { key = String.valueOf(HookUtil.getObject(self, "mKey")); } catch (Throwable ignored) {}
                        // Returning false avoids UIListPreference's IllegalArgumentException and
                        // keeps the current valid value (fixes front flash 3 and style blur 80).
                        p.setResult(Boolean.FALSE);
                        if (sLoggedModes.add("skip_invalid_" + key + "_" + value)) {
                            String msg = TAG + "UIListPreference invalid value skipped key=" + key
                                    + " value=" + value;
                            XposedBridge.log(msg);
                            Log.i("VivoCamUnlock", msg);
                        }
                    } catch (Throwable t) {
                        logOnce("front_flash_guard_err", TAG + "front flash guard error: " + t);
                    }
                }
            };
            int n = 0;
            for (Method mm : prefCls.getDeclaredMethods()) {
                String name = mm.getName();
                if (("setValue".equals(name) || "setOverrideValue".equals(name))
                        && mm.getParameterTypes().length == 2
                        && mm.getParameterTypes()[0] == String.class) {
                    mm.setAccessible(true);
                    XposedBridge.hookMethod(mm, hook);
                    n++;
                }
            }
            XposedBridge.log(TAG + "front flash guard hooks installed=" + n);
        } catch (Throwable t) {
            XposedBridge.log(TAG + "front flash guard install error: " + t);
        }
    }

    /** Diagnostic: log StyleAddition.onSettingChanged result for front portrait. */
    private static void installPortraitFrontStyleDiagHook(final ClassLoader cl) {
        try {
            Class<?> add = Class.forName("com.android.camera.addition.style.StyleAddition", false, cl);
            Class<?> pl = Class.forName("com.android.camera.setting.api.PreferenceList", false, cl);
            Method m = add.getDeclaredMethod("onSettingChanged", pl);
            m.setAccessible(true);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        Object self = p.thisObject;
                        Object sm = HookUtil.getObject(self, "mSettingManager");
                        if (sm == null) return;
                        Object mod = HookUtil.callNoArg(sm, "getCurrentModuleId");
                        if (!"portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")))) return;
                        Object cam = HookUtil.callNoArg(sm, "getCurrentCameraId");
                        if (!Boolean.TRUE.equals(HookUtil.callNoArg(cam, "isFront"))) return;
                        Object pref = HookUtil.callOneArg(sm, "findCameraPreferenceFromKey", "pref_custom_style_key");
                        Object cur = pref == null ? null : HookUtil.callNoArg(pref, "getCurrentData");
                        String id = cur == null ? "null" : String.valueOf(HookUtil.getObject(cur, "id"));
                        Object sp = null;
                        try { sp = HookUtil.getObject(self, "styleParameter"); } catch (Throwable ignored) {}
                        String msg = TAG + "portrait front onSettingChanged style=" + id + " param=" + sp;
                        if (sLoggedModes.add("onset_" + id + "_" + sp)) {
                            XposedBridge.log(msg);
                            Log.i("VivoCamUnlock", msg);
                        }
                    } catch (Throwable t) {
                        logOnce("style_onset_diag_err", TAG + "style onset diag error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait front style onset diag hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front style onset diag install error: " + t);
        }
    }

    /**
     * PortraitSettingController.doCheckChangeCameraType() returns "Master" when the selected
     * style is not present in its built-in support style config list (which happens for the
     * extra styles injected by this module). The module then stays in portrait with a Master
     * camera id while ZoomUIController still has portrait's Bokeh ZoomConfig, and
     * ZoomUIController.k2() throws "cameraType error cameraType=Master". Keep the current
     * valid portrait camera type instead of switching to Master.
     */
    private static void installPortraitCameraTypeGuardHook(final ClassLoader cl) {
        try {
            Class<?> cls = Class.forName("com.android.camera.portrait.setting.a", false, cl);
            Class<?> pl = Class.forName("com.android.camera.setting.api.PreferenceList", false, cl);
            final Method target;
            try {
                target = cls.getDeclaredMethod("doCheckChangeCameraType", String.class,
                        java.util.List.class, boolean.class, String.class, pl);
            } catch (NoSuchMethodException e) {
                XposedBridge.log(TAG + "portrait camera type guard target not found: " + e);
                return;
            }
            target.setAccessible(true);
            XposedBridge.hookMethod(target, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        Object result = p.getResult();
                        if (!(result instanceof String)) return;
                        Object self = p.thisObject;
                        Object sm = HookUtil.getObject(self, "mSettingManager");
                        if (sm == null) return;
                        Object mod = HookUtil.callNoArg(sm, "getCurrentModuleId");
                        if (!"portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")))) return;
                        Object cam = HookUtil.callNoArg(sm, "getCurrentCameraId");
                        String curType = String.valueOf(HookUtil.getObject(cam, "mCameraType"));
                        Object zm = HookUtil.callNoArg(sm, "getZoomManager");
                        Object cfg = HookUtil.callNoArg(zm, "getZoomConfig");
                        Object mapObj = HookUtil.getObject(cfg, "cameraTypeZoomScale");
                        if (!(mapObj instanceof java.util.Map)) return;
                        java.util.Map map = (java.util.Map) mapObj;
                        String res = String.valueOf(result);
                        if (map.containsKey(res)) return;
                        if (!map.containsKey(curType)) return;
                        p.setResult(curType);
                        if (sLoggedModes.add("ctguard_" + res + "_" + curType)) {
                            String msg = TAG + "portrait cameraType guard: " + res
                                    + " not in zoomConfig -> keep " + curType;
                            XposedBridge.log(msg);
                            Log.i("VivoCamUnlock", msg);
                        }
                    } catch (Throwable t) {
                        logOnce("ctguard_err", TAG + "portrait camera type guard error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait camera type guard hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait camera type guard install error: " + t);
        }
    }

    /** Last-resort guard: skip ZoomUIController.flush when cameraType has no ZoomConfig. */
    private static void installZoomUiCrashGuardHook(final ClassLoader cl) {
        try {
            Class<?> cls = Class.forName("ii.k", false, cl);
            Method m = cls.getDeclaredMethod("k2");
            m.setAccessible(true);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        Object self = p.thisObject;
                        Object sm = HookUtil.getObject(self, "m");
                        if (sm == null) return;
                        Object cam = HookUtil.callNoArg(sm, "getCurrentCameraId");
                        String curType = String.valueOf(HookUtil.getObject(cam, "mCameraType"));
                        Object zm = HookUtil.callNoArg(sm, "getZoomManager");
                        Object cfg = HookUtil.callNoArg(zm, "getZoomConfig");
                        Object mapObj = HookUtil.getObject(cfg, "cameraTypeZoomScale");
                        if (!(mapObj instanceof java.util.Map)) return;
                        java.util.Map map = (java.util.Map) mapObj;
                        if (!map.containsKey(curType)) {
                            p.setResult(null);
                            if (sLoggedModes.add("zoomguard_" + curType)) {
                                String msg = TAG + "zoom flush skipped: cameraType=" + curType
                                        + " not in " + map.keySet();
                                XposedBridge.log(msg);
                                Log.i("VivoCamUnlock", msg);
                            }
                        }
                    } catch (Throwable t) {
                        logOnce("zoomguard_err", TAG + "zoom ui crash guard error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "zoom ui crash guard hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "zoom ui crash guard install error: " + t);
        }
    }

    /**
     * Front portrait style cards with adjustType != 1 are routed to c0.u() (makeup only)
     * instead of c0.p() (which writes pref_custom_style_key), and c0.m2()'s lookup of the
     * selected value in the front preference data can also miss appended styles. Commit the
     * clicked style id directly for portrait + front so selecting any front style updates
     * the setting and StyleAddition can rebuild the preview StyleParameter.
     */
    private static void installPortraitFrontStyleClickHook(final ClassLoader cl) {
        try {
            Class<?> uiCls = Class.forName(
                    "com.android.camera.ui.moduleui.additionui.styleui.c0", false, cl);
            Class<?> entityCls = Class.forName("com.android.camera.entity.StyleDataEntity", false, cl);
            XC_MethodHook hook = new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (p.args == null || p.args.length < 1 || !(p.args[0] instanceof Object)) return;
                        Object self = p.thisObject;
                        Object core = HookUtil.getObject(self, "m");
                        if (core == null) return;
                        Object sm = HookUtil.callNoArg(core, "getSettingsManager");
                        if (sm == null) return;
                        Object mod = HookUtil.callNoArg(sm, "getCurrentModuleId");
                        if (!"portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")))) return;
                        Object cam = HookUtil.callNoArg(sm, "getCurrentCameraId");
                        if (!Boolean.TRUE.equals(HookUtil.callNoArg(cam, "isFront"))) return;
                        Object ent = p.args[0];
                        Object idObj = HookUtil.getObject(ent, "id");
                        String id = idObj == null ? null : String.valueOf(idObj);
                        if (id == null || id.length() == 0) return;
                        HookUtil.callTwoArgs(sm, "changeSetting", "pref_custom_style_key", id);
                        if (sLoggedModes.add("front_click_" + id)) {
                            String msg = TAG + "portrait front style click -> " + id;
                            XposedBridge.log(msg);
                            Log.i("VivoCamUnlock", "portrait front style click -> " + id);
                        }
                        // c0.p() would call changeSetting again with a value resolved from the
                        // front preference list; skip it to avoid overwriting with a stale id.
                        // c0.u() only applies makeup, so let it continue.
                        if (p.method != null && "p".equals(p.method.getName())) {
                            p.setResult(null);
                        }
                    } catch (Throwable t) {
                        logOnce("front_click_err", TAG + "portrait front style click error: " + t);
                    }
                }
            };
            int n = 0;
            for (java.lang.reflect.Method m : uiCls.getDeclaredMethods()) {
                String name = m.getName();
                if (("p".equals(name) || "u".equals(name))
                        && m.getParameterTypes().length == 2
                        && entityCls.isAssignableFrom(m.getParameterTypes()[0])) {
                    m.setAccessible(true);
                    XposedBridge.hookMethod(m, hook);
                    n++;
                }
            }
            XposedBridge.log(TAG + "portrait front style click hooks installed=" + n);
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front style click hook install error: " + t);
        }
    }

    /**
     * X100's StyleDataBase treats "ccd_vintage_front" as shadow style, which makes
     * BaseMenuManager.isTwoTabStyleMenuOption() return true for front portrait. That branch builds
     * an internal menuTextList without STYLE, so no "风格" side button is created. Return false for
     * front portrait so the original initMenuData() takes the normal single STYLE path.
     */
    private static void installPortraitFrontStyleHook(final ClassLoader cl) {
        try {
            Class<?> mgr = Class.forName(
                    "com.android.camera.ui.moduleui.additionui.menuoption.BaseMenuManager", false, cl);
            Method m = mgr.getDeclaredMethod("isTwoTabStyleMenuOption");
            m.setAccessible(true);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (p.thisObject == null) return;
                        Object self = p.thisObject;
                        Object settings = HookUtil.getObject(self, "mSettingManager");
                        if (settings == null) return;
                        Object moduleObj = HookUtil.callNoArg(settings, "getCurrentModuleId");
                        Object moduleId = HookUtil.callNoArg(moduleObj, "getModuleId");
                        if (!"portrait".equals(String.valueOf(moduleId))) return;
                        Object cameraObj = HookUtil.callNoArg(settings, "getCurrentCameraId");
                        Object frontObj = HookUtil.callNoArg(cameraObj, "isFront");
                        if (!Boolean.TRUE.equals(frontObj)) return;
                        p.setResult(Boolean.FALSE);
                        logOnce("portrait_front_two_tab_bypass",
                                TAG + "portrait front two-tab style bypass -> false (STYLE menu enabled)");
                        Log.i("VivoCamUnlock", "portrait front two-tab style bypass -> false");
                    } catch (Throwable t) {
                        logOnce("portrait_front_two_tab_err",
                                TAG + "portrait front two-tab bypass error: " + t);
                    }
                }
            });
            XposedBridge.log(TAG + "portrait front style menu hook installed (two-tab bypass)");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "portrait front style menu hook install error: " + t);
        }
    }

    /** Enable the Live Photo (动态照片) entry in portrait mode, front and rear. */
    private static void installLivePhotoHook(ClassLoader cl) {
        String[] classNames = new String[] {
            "com.android.camera.featureconfig.FeatureConfig_common",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC$$MEAT",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324HA$$MEAT"
        };
        XC_MethodHook hook = new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam p) {
                if (p.hasThrowable() || p.args == null || p.args.length < 1) return;
                if (!"portrait".equalsIgnoreCase(String.valueOf(p.args[0]))) return;
                Object r = p.getResult();
                if (!(r instanceof Boolean) || !((Boolean) r).booleanValue()) {
                    p.setResult(Boolean.TRUE);
                    logOnce("live_photo_portrait", TAG + "live photo portrait support -> true");
                }
            }
        };
        int installed = 0;
        for (String cn : classNames) {
            try {
                Class<?> c = Class.forName(cn, false, cl);
                for (Method m : c.getDeclaredMethods()) {
                    if ("isSupportLivePhoto".equals(m.getName()) && m.getParameterTypes().length == 1) {
                        XposedBridge.hookMethod(m, hook);
                        installed++;
                        break;
                    }
                }
            } catch (Throwable t) {
                XposedBridge.log(TAG + "live photo hook class " + cn + " err=" + t);
            }
        }
        XposedBridge.log(TAG + "portrait live photo hooks installed=" + installed);
    }

    /** Expose the filter entry (top-bar filter button) in portrait mode, including front camera. */
    private static void installFilterCollectionHook(ClassLoader cl) {
        String[] classNames = new String[] {
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC$$MEAT",
            "com.android.camera.featureconfig.FeatureConfig_meat_PD2324HA$$MEAT"
        };
        XC_MethodHook hook = new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam p) {
                if (p.hasThrowable() || p.args == null || p.args.length < 2) return;
                if (!"portrait".equalsIgnoreCase(String.valueOf(p.args[1]))) return;
                Object r = p.getResult();
                int orig = r instanceof Number ? ((Number) r).intValue() : -1;
                if (orig != 44) {
                    p.setResult(Integer.valueOf(44));
                    logOnce("filter_collection_portrait_" + orig + "_" + p.args[0],
                            TAG + "portrait filter collection type " + orig + " -> 44 front=" + p.args[0]);
                }
            }
        };
        int installed = 0;
        for (String cn : classNames) {
            try {
                Class<?> c = Class.forName(cn, false, cl);
                for (Method m : c.getDeclaredMethods()) {
                    if ("getFilterCollectionType".equals(m.getName()) && m.getParameterTypes().length == 3) {
                        XposedBridge.hookMethod(m, hook);
                        installed++;
                        break;
                    }
                }
            } catch (Throwable t) {
                XposedBridge.log(TAG + "filter collection hook class " + cn + " err=" + t);
            }
        }
        XposedBridge.log(TAG + "portrait filter collection hooks installed=" + installed);
    }

    private static void logOnce(String key, String msg) {
        if (sLoggedModes.add(key)) XposedBridge.log(msg);
    }

    private static Context getAppContext() {
        try {
            Class<?> helper = Class.forName("android.app.AndroidAppHelper");
            Method m = helper.getDeclaredMethod("currentApplication");
            m.setAccessible(true);
            Object ctx = m.invoke(null);
            return ctx instanceof Context ? (Context) ctx : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean isStyleAvailable(String styleId) {
        Context ctx = sCtx;
        if (ctx == null) return true; // known valid ids; let camera try if context unavailable
        try {
            Resources res = ctx.getResources();
            int resId = res.getIdentifier("cfg_style_" + styleId, "array", ctx.getPackageName());
            if (resId == 0) return false;
            TypedArray ta = res.obtainTypedArray(resId);
            boolean ok = ta.length() > 0;
            ta.recycle();
            return ok;
        } catch (Throwable t) {
            return true;
        }
    }
}
