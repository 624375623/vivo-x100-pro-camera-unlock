.class public final Lcom/vivo/camera/unlock/AutoMark;
.super Ljava/lang/Object;
.source "AutoMark.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.vivo.camera.unlock.ACTION_AUTO_MARK_LOG"

.field public static final EXTRA_FILE:Ljava/lang/String; = "file"

.field public static final EXTRA_TOKEN:Ljava/lang/String; = "token"

.field private static final TAG:Ljava/lang/String; = "VivoCamAutoMark"

.field public static final TOKEN:Ljava/lang/String; = "vcu-auto-log-9c4f2e7a"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static markFromReceiver(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 46
    invoke-static {p1}, Lcom/vivo/camera/unlock/AutoMark;->sanitizeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "export PATH=/system/bin:/system/xbin:/vendor/bin:/data/adb/ksu/bin:${PATH}; SQL=/system/bin/sqlite3; I=\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'; B=\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'; if [ -z \"$B\" ]; then B=$(basename \"$(ls -t /sdcard/DCIM/Camera/*.mp4 2>/dev/null | head -1)\"); fi; am force-stop com.vivo.gallery 2>/dev/null; sleep 1; n=0; while [ \"$n\" -lt 6 ]; do if [ -z \"$B\" ] || [ ! -f \"/sdcard/DCIM/Camera/$B\" ]; then B=$(basename \"$(ls -t /sdcard/DCIM/Camera/*.mp4 2>/dev/null | head -1)\"); fi; if [ -z \"$B\" ]; then echo AUTO_MARK_NOVIDEO; exit 0; fi; M=$($SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"select count(*) from gallery_media where _display_name=\'$B\';\" 2>/dev/null); X=$($SQL /data/data/com.vivo.gallery/databases/gallery-mediaextra.db \"select count(*) from MediaExtraTable where _data like \'%/$B\';\" 2>/dev/null); if [ -n \"$M\" ] && [ \"$M\" != \"0\" ] && [ -n \"$X\" ] && [ \"$X\" != \"0\" ]; then am force-stop com.vivo.gallery 2>/dev/null; sleep 1; $SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"PRAGMA busy_timeout=3000; update gallery_media set media_special=4 where _display_name=\'$B\';\" >/dev/null 2>&1; $SQL /data/data/com.vivo.gallery/databases/gallery-mediaextra.db \"PRAGMA busy_timeout=3000; update MediaExtraTable set media_special=4 where _data like \'%/$B\';\" >/dev/null 2>&1; U=$(stat -c %u /data/data/com.vivo.gallery); chown -R $U:$U /data/data/com.vivo.gallery/databases/gallery_media.db* /data/data/com.vivo.gallery/databases/gallery-mediaextra.db*; restorecon -R /data/data/com.vivo.gallery/databases/ 2>/dev/null; R=$($SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"select media_special from gallery_media where _display_name=\'$B\';\" 2>/dev/null); S=$($SQL /data/data/com.vivo.gallery/databases/gallery-mediaextra.db \"select media_special from MediaExtraTable where _data like \'%/$B\';\" 2>/dev/null); if [ \"$R\" = \"4\" ] && [ \"$S\" = \"4\" ]; then echo AUTO_MARKED:$B; exit 0; fi; fi; n=$((n+1)); sleep 1; done; echo AUTO_MARK_FAILED:$B:$M:$X:$R:$S:in=$I:uid=$(id -u):sql=$(command -v $SQL):am=$(command -v am):stat=$(command -v stat):chown=$(command -v chown):q=$($SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"select count(*) from gallery_media;\" 2>&1 | head -1):su=$(command -v su):ns=$(readlink /proc/self/ns/mnt 2>&1):ctx=$(cat /proc/self/attr/current 2>&1 | tr -d \'\\000\'):g=$(ls -ld /data/data/com.vivo.gallery 2>&1)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/AutoMark;->runInInitNamespace(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    const-string p1, "AUTO_MARKED:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 73
    :cond_0
    const-string p1, "VivoCamAutoMark"

    if-eqz v0, :cond_1

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "auto-mark ok: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 76
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "auto-mark failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return v0
.end method

.method public static runInInitNamespace(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 86
    const-string v0, "\'"

    .line 0
    const-string v1, "/system/bin/nsenter -t 1 -m -- /system/bin/sh \'"

    const-string v2, "error: "

    if-nez p0, :cond_0

    .line 87
    const-string p0, "error: no context"

    goto :goto_1

    .line 89
    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "vcu_mark_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ".sh"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 94
    :try_start_1
    const-string v4, "UTF-8"

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 96
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 98
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-string p1, "\'\\\'\'"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 99
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/ConfigSync;->runSuCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 96
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 97
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    .line 101
    :try_start_3
    const-string p1, "VivoCamAutoMark"

    const-string v0, "auto-mark exception"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 105
    :goto_0
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :goto_1
    return-object p0

    :catchall_2
    move-exception p0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 106
    throw p0
.end method

.method public static sanitizeFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 25
    const-string v0, ""

    if-eqz p0, :cond_2

    .line 28
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2f

    .line 29
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 31
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 33
    :cond_0
    const-string v1, ".tmp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".mp4"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 36
    :cond_1
    const-string v1, "[A-Za-z0-9_.-]+\\.mp4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0
.end method
