package com.vivo.camera.unlock;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Camera log dialog helpers: copy to clipboard and export as a text file. */
public final class LogHelper {
    private LogHelper() {}

    public static DialogInterface.OnClickListener copyListener(final Context ctx, final String text) {
        return new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialog, int which) {
                try {
                    ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(ClipData.newPlainText("vivo_camera_log", text == null ? "" : text));
                    Toast.makeText(ctx, "日志已复制到剪贴板", Toast.LENGTH_SHORT).show();
                } catch (Throwable t) {
                    Toast.makeText(ctx, "复制失败: " + t, Toast.LENGTH_LONG).show();
                }
            }
        };
    }

    public static DialogInterface.OnClickListener exportListener(final Context ctx, final String text) {
        return new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialog, int which) {
                try {
                    String result = export(ctx, text);
                    Toast.makeText(ctx, result, Toast.LENGTH_LONG).show();
                } catch (Throwable t) {
                    Toast.makeText(ctx, "导出失败: " + t, Toast.LENGTH_LONG).show();
                }
            }
        };
    }

    public static String export(Context ctx, String text) throws Exception {
        String safeText = text == null ? "" : text;
        byte[] data = safeText.getBytes(StandardCharsets.UTF_8);
        String name = "vivo相机日志_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".txt";

        if (Build.VERSION.SDK_INT >= 29) {
            Uri uri = null;
            try {
                ContentValues cv = new ContentValues();
                cv.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
                cv.put(MediaStore.MediaColumns.MIME_TYPE, "text/plain");
                cv.put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
                cv.put(MediaStore.MediaColumns.IS_PENDING, 1);
                ContentResolver r = ctx.getContentResolver();
                uri = r.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
                if (uri != null) {
                    OutputStream os = r.openOutputStream(uri);
                    if (os == null) throw new IllegalStateException("openOutputStream null");
                    try {
                        os.write(data);
                    } finally {
                        os.close();
                    }
                    ContentValues done = new ContentValues();
                    done.put(MediaStore.MediaColumns.IS_PENDING, 0);
                    r.update(uri, done, null, null);
                    return "已导出到 下载/" + name;
                }
            } catch (Throwable t) {
                if (uri != null) {
                    try {
                        ctx.getContentResolver().delete(uri, null, null);
                    } catch (Throwable ignored) {}
                }
                // fall through to app external dir
            }
        }

        File dir = ctx.getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS);
        if (dir == null) dir = ctx.getFilesDir();
        File f = new File(dir, name);
        FileOutputStream fos = new FileOutputStream(f);
        try {
            fos.write(data);
        } finally {
            fos.close();
        }
        return "已导出到 " + f.getAbsolutePath();
    }
}