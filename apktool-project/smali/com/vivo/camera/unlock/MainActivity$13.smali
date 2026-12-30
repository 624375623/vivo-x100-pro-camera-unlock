.class Lcom/vivo/camera/unlock/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/MainActivity;->installLutPatch()V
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

    .line 572
    iput-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 576
    const-string v0, "UTF-8"

    const-string v1, "movieicons"

    const-string v2, "movieluts"

    const-string v3, "icons"

    :try_start_0
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v5}, Lcom/vivo/camera/unlock/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "x90pslut"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 577
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 578
    iget-object v5, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v5}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "luts"

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_a

    .line 579
    array-length v6, v5

    if-eqz v6, :cond_a

    .line 582
    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    const/16 v9, 0x2000

    if-ge v8, v6, :cond_1

    aget-object v10, v5, v8

    .line 583
    iget-object v11, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v11}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "luts/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v11

    .line 584
    new-instance v12, Ljava/io/FileOutputStream;

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v12, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 585
    new-array v9, v9, [B

    .line 587
    :goto_1
    invoke-virtual {v11, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_0

    .line 588
    invoke-virtual {v12, v9, v7, v10}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 590
    :cond_0
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    .line 591
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 593
    :cond_1
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 594
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 595
    iget-object v6, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v6}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 597
    array-length v6, v3

    move v8, v7

    :goto_2
    if-ge v8, v6, :cond_3

    aget-object v10, v3, v8

    .line 598
    iget-object v11, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v11}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "icons/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v11

    .line 599
    new-instance v12, Ljava/io/FileOutputStream;

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v12, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 600
    new-array v10, v9, [B

    .line 602
    :goto_3
    invoke-virtual {v11, v10}, Ljava/io/InputStream;->read([B)I

    move-result v13

    if-lez v13, :cond_2

    .line 603
    invoke-virtual {v12, v10, v7, v13}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_3

    .line 605
    :cond_2
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    .line 606
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 609
    :cond_3
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 610
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 611
    iget-object v5, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v5}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 613
    array-length v5, v2

    move v6, v7

    :goto_4
    if-ge v6, v5, :cond_5

    aget-object v8, v2, v6

    .line 614
    iget-object v10, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v10}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "movieluts/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    .line 615
    new-instance v11, Ljava/io/FileOutputStream;

    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v11, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 616
    new-array v8, v9, [B

    .line 618
    :goto_5
    invoke-virtual {v10, v8}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-lez v12, :cond_4

    .line 619
    invoke-virtual {v11, v8, v7, v12}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_5

    .line 621
    :cond_4
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 622
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 625
    :cond_5
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 626
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 627
    iget-object v3, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v3}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 629
    array-length v3, v1

    move v5, v7

    :goto_6
    if-ge v5, v3, :cond_7

    aget-object v6, v1, v5

    .line 630
    iget-object v8, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-virtual {v8}, Lcom/vivo/camera/unlock/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "movieicons/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    .line 631
    new-instance v10, Ljava/io/FileOutputStream;

    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 632
    new-array v6, v9, [B

    .line 634
    :goto_7
    invoke-virtual {v8, v6}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_6

    .line 635
    invoke-virtual {v10, v6, v7, v11}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_7

    .line 637
    :cond_6
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 638
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 641
    :cond_7
    const-string v1, "id=x90_pslut\nname=X100Pro \u76f8\u673a\u6ee4\u955c LUT \u8865\u5145\nversion=v1.4\nversionCode=5\nauthor=DSH\ndescription=\u7ed9 HAL pslut \u8865\u5145\u62cd\u7167/\u4eba\u6587\u6ee4\u955c LUT\uff08\u542b X300U 13 \u6b3e\uff1bX100 Pro \u8def\u5f84\u81ea\u52a8\u63a2\u6d4b\uff09\n"

    .line 647
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    const-string v5, "module.prop"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 648
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 649
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 650
    const-string v1, "#!/system/bin/sh\nMODDIR=${0%/*}\nLOG=/data/local/tmp/x90_pslut.log\necho \"$(date) boot bind start\" > $LOG 2>&1\nT=\"\"\nfor d in /vendor/camera3rd/*/pslut /vendor/camera3rd/pslut; do [ -d \"$d\" ] && T=\"$d\" && break; done\n[ -z \"$T\" ] && T=/vendor/camera3rd/nti/pslut\necho \"target=$T\" >> $LOG\nmount --bind \"$MODDIR/pslut\" \"$T\" >> $LOG 2>&1\nif [ $? -eq 0 ]; then echo \"bind ok -> $T\" >> $LOG; else echo \"bind failed -> $T\" >> $LOG; fi\n"

    .line 656
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    const-string v5, "post-fs-data.sh"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 657
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 658
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 659
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 660
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "M=/data/adb/modules/x90_pslut; mkdir -p $M; if [ ! -d $M/pslut ]; then S=\"\"; for d in /vendor/camera3rd/*/pslut /vendor/camera3rd/pslut; do [ -d \"$d\" ] && S=\"$d\" && break; done; [ -z \"$S\" ] && S=/vendor/camera3rd/nti/pslut; cp -a \"$S\" $M/pslut; fi; for f in \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'/*.png; do [ \"${f##*/}\" = \"filter_201.png\" ] || cp \"$f\" $M/pslut/; done; chmod 644 $M/pslut/*.png; chcon -R u:object_r:vendor_file:s0 $M/pslut 2>/dev/null; mkdir -p /sdcard/Download/DSH-Go/X300LUTs; for n in 200 201 202 235 2230 2231 2232 2233 2234 2235 2236 2242 2334 5207 5219; do cp \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'/filter_$n.png /sdcard/Download/DSH-Go/X300LUTs/; done; touch /sdcard/Download/DSH-Go/.nomedia /sdcard/Download/DSH-Go/X300LUTs/.nomedia /sdcard/Download/DSH-Go/X300Icons/.nomedia; chmod 644 /sdcard/Download/DSH-Go/X300LUTs/*.png; mkdir -p /sdcard/Download/DSH-Go/X300Icons; cp \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/icons/\'*.png /sdcard/Download/DSH-Go/X300Icons/; chmod 644 /sdcard/Download/DSH-Go/X300Icons/*.png; mkdir -p /sdcard/Download/DSH-Go/X500MovieLUTs; cp \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/movieluts/\'* /sdcard/Download/DSH-Go/X500MovieLUTs/; chmod 644 /sdcard/Download/DSH-Go/X500MovieLUTs/*; mkdir -p /sdcard/Download/DSH-Go/X500MovieLUTIcons; cp \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/movieicons/\'* /sdcard/Download/DSH-Go/X500MovieLUTIcons/; chmod 644 /sdcard/Download/DSH-Go/X500MovieLUTIcons/*; touch /sdcard/Download/DSH-Go/X500MovieLUTs/.nomedia /sdcard/Download/DSH-Go/X500MovieLUTIcons/.nomedia; cp \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/module.prop\' $M/module.prop; cp \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/post-fs-data.sh\' $M/post-fs-data.sh; chmod 755 $M/post-fs-data.sh; echo PATCH_OK"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 677
    invoke-static {v0}, Lcom/vivo/camera/unlock/ConfigSync;->runSuCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 678
    const-string v1, "PATCH_OK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 679
    const-string v0, "\u6ee4\u955c\u8865\u4e01\u5b89\u88c5\u6210\u529f\uff0c\u8bf7\u91cd\u542f\u624b\u673a\u540e\u751f\u6548\u3002"

    goto :goto_8

    .line 680
    :cond_8
    const-string v1, "NOROOT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 681
    const-string v0, "\u6ca1\u6709 Root \u6743\u9650\uff0c\u65e0\u6cd5\u5b89\u88c5 LUT \u8865\u4e01"

    goto :goto_8

    .line 683
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5b89\u88c5\u7ed3\u679c: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 580
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "APK \u5185\u6ca1\u6709 luts \u8d44\u6e90"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 686
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5b89\u88c5\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 689
    :goto_8
    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$13;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    new-instance v2, Lcom/vivo/camera/unlock/MainActivity$13$1;

    invoke-direct {v2, p0, v0}, Lcom/vivo/camera/unlock/MainActivity$13$1;-><init>(Lcom/vivo/camera/unlock/MainActivity$13;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/vivo/camera/unlock/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
