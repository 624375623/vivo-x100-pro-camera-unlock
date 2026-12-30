.class Lcom/vivo/camera/unlock/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/MainActivity;->markLatestLog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/MainActivity;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/MainActivity;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$10;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 476
    const-string v0, "MARKED:"

    .line 0
    const-string v1, "\u6807\u8bb0\u7ed3\u679c: "

    .line 476
    :try_start_0
    const-string v2, "export PATH=/system/bin:/system/xbin:/vendor/bin:/data/adb/ksu/bin:${PATH}; SQL=/system/bin/sqlite3; N=$(ls -t /sdcard/DCIM/Camera/*.mp4 2>/dev/null | head -1); if [ -z \"$N\" ]; then echo NOVIDEO; exit 0; fi; B=$(basename \"$N\"); am force-stop com.vivo.gallery 2>/dev/null; M=$($SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"select count(*) from gallery_media where _display_name=\'$B\';\" 2>/dev/null); X=$($SQL /data/data/com.vivo.gallery/databases/gallery-mediaextra.db \"select count(*) from MediaExtraTable where _data like \'%/$B\';\" 2>/dev/null); if [ \"$M\" = \"0\" ] && [ \"$X\" = \"0\" ]; then echo NOINDEX; exit 0; fi; $SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"update gallery_media set media_special=4, video_extra_metadata=json_set(coalesce(video_extra_metadata,\'{}\'),\'\\$.LOGVersion\',\'1\') where _display_name=\'$B\';\"; $SQL /data/data/com.vivo.gallery/databases/gallery-mediaextra.db \"update MediaExtraTable set media_special=4, video_extra_metadata=json_set(coalesce(video_extra_metadata,\'{}\'),\'\\$.LOGVersion\',\'1\') where _data like \'%/$B\';\"; U=$(stat -c %u /data/data/com.vivo.gallery); chown -R $U:$U /data/data/com.vivo.gallery/databases/gallery_media.db* /data/data/com.vivo.gallery/databases/gallery-mediaextra.db*; restorecon -R /data/data/com.vivo.gallery/databases/ 2>/dev/null; R=$($SQL /data/data/com.vivo.gallery/databases/gallery_media.db \"select media_special from gallery_media where _display_name=\'$B\';\" 2>/dev/null); S=$($SQL /data/data/com.vivo.gallery/databases/gallery-mediaextra.db \"select media_special from MediaExtraTable where _data like \'%/$B\';\" 2>/dev/null); if [ \"$R\" = \"4\" ] && [ \"$S\" = \"4\" ]; then echo MARKED:$B; else echo MARKFAIL:$B:$R:$S; fi"

    .line 492
    iget-object v3, p0, Lcom/vivo/camera/unlock/MainActivity$10;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {v3, v2}, Lcom/vivo/camera/unlock/AutoMark;->runInInitNamespace(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 493
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 495
    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    const/4 v4, 0x0

    move-object v5, v3

    :goto_0
    if-ge v4, v2, :cond_1

    :try_start_1
    aget-object v6, v1, v4

    .line 496
    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v5, 0x7

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 498
    :cond_1
    const-string v0, "\\s*\\(exit=\\d+\\)$"

    invoke-virtual {v5, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 499
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u6807\u8bb0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u4e3a Log\uff08\u76f8\u518c\u8fd8\u539f\u7528\uff09\uff0c\u91cd\u65b0\u6253\u5f00\u76f8\u518c\u5373\u53ef\u770b\u5230 Log \u8fd8\u539f\u3002"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 500
    :cond_2
    const-string v0, "NOROOT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 501
    const-string v0, "\u6ca1\u6709 Root \u6743\u9650\uff0c\u65e0\u6cd5\u6807\u8bb0"

    goto :goto_1

    .line 502
    :cond_3
    const-string v0, "NOINDEX"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 503
    const-string v0, "\u76f8\u518c\u8fd8\u6ca1\u7d22\u5f15\u5230\u6700\u65b0\u89c6\u9891\uff0c\u8bf7\u5148\u6253\u5f00\u4e00\u6b21\u76f8\u518c\u518d\u6807\u8bb0"

    goto :goto_1

    .line 504
    :cond_4
    const-string v0, "NOVIDEO"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 505
    const-string v0, "\u6ca1\u627e\u5230\u89c6\u9891\u6587\u4ef6"

    goto :goto_1

    .line 506
    :cond_5
    const-string v0, "MARKFAIL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 507
    const-string v0, "\u6807\u8bb0\u5931\u8d25\uff1a\u76f8\u518c\u6570\u636e\u5e93\u6ca1\u6709\u5199\u5165\u6210\u529f"

    goto :goto_1

    .line 509
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 512
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6807\u8bb0\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 515
    :goto_1
    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$10;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    new-instance v2, Lcom/vivo/camera/unlock/MainActivity$10$1;

    invoke-direct {v2, p0, v0}, Lcom/vivo/camera/unlock/MainActivity$10$1;-><init>(Lcom/vivo/camera/unlock/MainActivity$10;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/vivo/camera/unlock/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
