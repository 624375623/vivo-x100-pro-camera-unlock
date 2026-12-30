package com.vivo.camera.unlock;

import android.content.Context;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * X100 portrait live-photo compatibility fixes:
 * 1) X100's image engine has no PolaroidParam.maskTexId. Redirect the polaroid render type (0x1a)
 *    to the long-supported LutMaskParam branch (type 0) so the motion clip gets a valid effect
 *    instead of crashing or producing an invalid motion photo.
 * 2) Styles that have no entry in PortraitStyleFilterType (e.g. nature) leave a null bean in the
 *    lookup-table list, which crashes VMCameraLookupTableEngine and corrupts the motion photo.
 *    Drop nulls so the clip falls back to an un-styled live photo instead of failing.
 */
public final class LivePhotoFix {
    private static final String TAG = "[VivoCamUnlock] ";
    private static boolean sInstalled = false;
    private static boolean sLoggedFix = false;
    private static boolean sLoggedNull = false;
    private static boolean sLoggedError = false;

    private LivePhotoFix() {}

    public static synchronized void install(final ClassLoader cl) {
        if (sInstalled) return;
        sInstalled = true;
        try {
            Class<?> conv = Class.forName(
                    "com.vivo.vmediakit.motioneffect.camera.bean.filter.FilterParamConverter", false, cl);
            Class<?> beanCls = Class.forName(
                    "com.vivo.vmediakit.motioneffect.camera.bean.filter.CameraLookupTableBean", false, cl);
            Method target = conv.getDeclaredMethod("updateEngineParam", Context.class, beanCls);
            XposedBridge.hookMethod(target, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (p.args == null || p.args.length < 2) return;
                        Object bean = p.args[1];
                        if (bean == null) return;
                        int filterType = HookUtil.getInt(bean, "cameraFilterType");
                        if (filterType != 0x1a) return; // only S60 polaroid styles
                        // 0x1a builds PolaroidParam with maskTexId, absent on X100.
                        // Type 0 uses LutMaskParam(0x8020), which X100's engine supports.
                        HookUtil.setInt(bean, "cameraFilterType", 0);
                        if (!sLoggedFix) {
                            sLoggedFix = true;
                            XposedBridge.log(TAG + "live photo polaroid redirected 0x1a -> lut mask");
                            Log.i("VivoCamUnlock", "live photo polaroid redirected 0x1a -> lut mask");
                        }
                    } catch (Throwable t) {
                        if (!sLoggedError) {
                            sLoggedError = true;
                            XposedBridge.log(TAG + "live photo polaroid redirect error: " + t);
                        }
                    }
                }
            });
            XposedBridge.log(TAG + "live photo polaroid fix installed (lut mask redirect)");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "live photo polaroid fix install error: " + t);
        }

        try {
            Class<?> addition = Class.forName(
                    "com.android.camera.addition.livephoto.LivePhotoAddition", false, cl);
            Method m = addition.getDeclaredMethod("getCameraLookupTableBean");
            m.setAccessible(true);
            XposedBridge.hookMethod(m, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (p.hasThrowable()) return;
                        Object res = p.getResult();
                        if (!(res instanceof List)) return;
                        List raw = (List) res;
                        boolean portrait = false;
                        try {
                            Object sm = HookUtil.getObject(p.thisObject, "mSettingManager");
                            Object mod = HookUtil.callNoArg(sm, "getCurrentModuleId");
                            portrait = "portrait".equals(String.valueOf(HookUtil.callNoArg(mod, "getModuleId")));
                        } catch (Throwable ignored) {
                        }
                        ArrayList out = new ArrayList(raw.size());
                        boolean removedNull = false;
                        boolean removedStyle = false;
                        for (Object o : raw) {
                            if (o == null) {
                                removedNull = true;
                                continue;
                            }
                            if (portrait) {
                                // Portrait live photo is unlocked by this module on X100; its
                                // live-photo effect engine cannot render portrait style LUTs
                                // (polaroid 0x8077 crashes, other style LUTs encode a corrupted
                                // motion clip). Keep the still photo styled, drop the motion
                                // clip effect so the clip encodes directly and stays valid.
                                removedStyle = true;
                                continue;
                            }
                            out.add(o);
                        }
                        if (removedNull || removedStyle) {
                            p.setResult(out);
                        }
                        if (portrait || removedNull || removedStyle) {
                            String msg = "live photo lut bean: portrait=" + portrait
                                    + " null=" + removedNull + " portraitStyle=" + removedStyle
                                    + " in=" + raw.size() + " out=" + out.size();
                            XposedBridge.log(TAG + msg);
                            Log.i("VivoCamUnlock", msg);
                        }
                    } catch (Throwable t) {
                        if (!sLoggedError) {
                            sLoggedError = true;
                            XposedBridge.log(TAG + "live photo null bean hook error: " + t);
                        }
                    }
                }
            });
            XposedBridge.log(TAG + "live photo null lut bean hook installed");
        } catch (Throwable t) {
            XposedBridge.log(TAG + "live photo null lut bean hook install error: " + t);
        }
    }
}
