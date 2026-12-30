package com.vivo.camera.unlock;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

final class HookUtil {
    private HookUtil() {}

    static Field findField(Class<?> c, String name) throws NoSuchFieldException {
        for (Class<?> k = c; k != null; k = k.getSuperclass()) {
            try {
                Field f = k.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException ignored) {
            }
        }
        throw new NoSuchFieldException(name);
    }

    static Object getObject(Object o, String name) throws Exception {
        return findField(o.getClass(), name).get(o);
    }

    static int getInt(Object o, String name) throws Exception {
        return findField(o.getClass(), name).getInt(o);
    }

    static float getFloat(Object o, String name) throws Exception {
        return findField(o.getClass(), name).getFloat(o);
    }

    static void setInt(Object o, String name, int value) throws Exception {
        findField(o.getClass(), name).setInt(o, value);
    }

    static void setFloat(Object o, String name, float value) throws Exception {
        findField(o.getClass(), name).setFloat(o, value);
    }

    static Method findMethod(Class<?> c, String name, int paramCount) throws NoSuchMethodException {
        for (Class<?> k = c; k != null; k = k.getSuperclass()) {
            for (Method m : k.getDeclaredMethods()) {
                if (m.getName().equals(name) && m.getParameterTypes().length == paramCount) {
                    return m;
                }
            }
        }
        throw new NoSuchMethodException(name);
    }

    static Object callNoArg(Object o, String name) throws Exception {
        Method m = findMethod(o.getClass(), name, 0);
        m.setAccessible(true);
        return m.invoke(o);
    }

    static Object callOneArg(Object o, String name, Object arg) throws Exception {
        Method m = findMethod(o.getClass(), name, 1);
        m.setAccessible(true);
        return m.invoke(o, arg);
    }

    static Object callTwoArgs(Object o, String name, Object a, Object b) throws Exception {
        for (Class<?> k = o.getClass(); k != null; k = k.getSuperclass()) {
            for (Method m : k.getDeclaredMethods()) {
                if (m.getName().equals(name) && m.getParameterTypes().length == 2) {
                    m.setAccessible(true);
                    return m.invoke(o, a, b);
                }
            }
        }
        throw new NoSuchMethodException(name);
    }
}