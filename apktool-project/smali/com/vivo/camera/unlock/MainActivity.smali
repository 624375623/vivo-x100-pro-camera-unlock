.class public Lcom/vivo/camera/unlock/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"
# static fields
.field private static final PREF:Ljava/lang/String; = "config_x90v1"
# instance fields
.field private cbBackFlash:Landroid/widget/CheckBox;
.field private cbBlurCoverAnim:Landroid/widget/CheckBox;
.field private cbCameraSense:Landroid/widget/CheckBox;
.field private cbColorMerge:Landroid/widget/CheckBox;
.field private cbDebug:Landroid/widget/CheckBox;
.field private cbForce144:Landroid/widget/CheckBox;
.field private cbForce4k:Landroid/widget/CheckBox;
.field private cbFrontAlgo:Landroid/widget/CheckBox;
.field private cbHumanFilm:Landroid/widget/CheckBox;
.field private cbLive4k60:Landroid/widget/CheckBox;
.field private cbLiveInPhoto:Landroid/widget/CheckBox;
.field private cbLivePhotoFilter:Landroid/widget/CheckBox;
.field private cbLivePhotoP3:Landroid/widget/CheckBox;
.field private cbLog30Lut:Landroid/widget/CheckBox;
.field private cbLowBatteryFlashV2:Landroid/widget/CheckBox;
.field private cbMiniVlogAI:Landroid/widget/CheckBox;
.field private cbMotionTrack4k60:Landroid/widget/CheckBox;
.field private cbMovieBlur4k:Landroid/widget/CheckBox;
.field private cbMovieLutExt:Landroid/widget/CheckBox;
.field private cbMovieLutImport:Landroid/widget/CheckBox;
.field private cbNativePalette:Landroid/widget/CheckBox;
.field private cbPhotoFilter:Landroid/widget/CheckBox;
.field private cbPolaroid:Landroid/widget/CheckBox;
.field private cbPortraitHidden:Landroid/widget/CheckBox;
.field private cbSysAppHidden:Landroid/widget/CheckBox;
.field private cbSysArtpp:Landroid/widget/CheckBox;
.field private cbSysAudioExt:Landroid/widget/CheckBox;
.field private cbSysEq:Landroid/widget/CheckBox;
.field private cbSysHifi:Landroid/widget/CheckBox;
.field private cbSysHolo:Landroid/widget/CheckBox;
.field private cbSysSla:Landroid/widget/CheckBox;
.field private cbSysSpatial:Landroid/widget/CheckBox;
.field private cbVideoPro:Landroid/widget/CheckBox;
.field private cbWheel:Landroid/widget/CheckBox;
.field private cbX300Filters:Landroid/widget/CheckBox;
.field private cbXdrFullScene:Landroid/widget/CheckBox;
.field private cbWatermarkAll:Landroid/widget/CheckBox;
.field private etWatermarkModel:Landroid/widget/EditText;
.field private sp:Landroid/content/SharedPreferences;
.field private tvStatus:Landroid/widget/TextView;
# direct methods
.method public constructor <init>()V
    .locals 0
    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method
.method static synthetic access$000(Lcom/vivo/camera/unlock/MainActivity;)V
    .locals 0
    .line 21
    invoke-direct {p0}, Lcom/vivo/camera/unlock/MainActivity;->installLutPatch()V
    return-void
.end method
.method static synthetic access$100(Lcom/vivo/camera/unlock/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .line 21
    invoke-direct {p0, p1, p2}, Lcom/vivo/camera/unlock/MainActivity;->openSystemPage(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
.method static synthetic access$200(Lcom/vivo/camera/unlock/MainActivity;)V
    .locals 0
    .line 21
    invoke-direct {p0}, Lcom/vivo/camera/unlock/MainActivity;->markLatestLog()V
    return-void
.end method
.method static synthetic access$300(Lcom/vivo/camera/unlock/MainActivity;)V
    .locals 0
    .line 21
    invoke-direct {p0}, Lcom/vivo/camera/unlock/MainActivity;->viewLog()V
    return-void
.end method
.method static synthetic access$400(Lcom/vivo/camera/unlock/MainActivity;)V
    .locals 0
    .line 21
    invoke-direct {p0}, Lcom/vivo/camera/unlock/MainActivity;->saveConfig()V
    return-void
.end method
.method static synthetic access$500(Lcom/vivo/camera/unlock/MainActivity;)Landroid/widget/TextView;
    .locals 0
    .line 21
    iget-object p0, p0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    return-object p0
.end method
.method static synthetic access$600(Lcom/vivo/camera/unlock/MainActivity;I)I
    .locals 0
    .line 21
    invoke-direct {p0, p1}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result p0
    return p0
.end method
.method private addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    .locals 2
    .line 383
    new-instance v0, Landroid/widget/CheckBox;
    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    .line 384
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setSaveEnabled(Z)V
    .line 385
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
    const/4 p3, 0x2
    const/high16 v1, 0x41600000    # 14.0f
    .line 386
    invoke-virtual {v0, p3, v1}, Landroid/widget/CheckBox;->setTextSize(IF)V
    const/high16 p3, -0x1000000
    .line 387
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setTextColor(I)V
    .line 388
    iget-object p3, p0, Lcom/vivo/camera/unlock/MainActivity;->sp:Landroid/content/SharedPreferences;
    invoke-interface {p3, p2, p4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p3
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setChecked(Z)V
    .line 389
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V
    .line 390
    new-instance p2, Lcom/vivo/camera/unlock/MainActivity$9;
    invoke-direct {p2, p0}, Lcom/vivo/camera/unlock/MainActivity$9;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .line 397
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-object v0
.end method
.method private addFeatureOverview(Landroid/widget/LinearLayout;)V
    .locals 5
    .line 331
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    .line 332
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0xc
    .line 333
    invoke-direct {p0, v1}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v2
    const/16 v3, 0xa
    invoke-direct {p0, v3}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v4
    invoke-direct {p0, v1}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v1
    invoke-direct {p0, v3}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v3
    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const v1, -0x110812
    .line 334
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    .line 335
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 337
    new-instance p1, Landroid/widget/TextView;
    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    .line 340
    :try_start_0
    invoke-virtual {p0}, Lcom/vivo/camera/unlock/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    invoke-virtual {p0}, Lcom/vivo/camera/unlock/MainActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v2
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :goto_0
    .line 341
    :catchall_0
    const-string v2, ""
    .line 343
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "v"
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, " \u5df2\u5b9e\u73b0\u529f\u80fd"
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v2, 0x41600000    # 14.0f
    const/4 v3, 0x2
    .line 344
    invoke-virtual {p1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    const v2, -0xdd99cd
    .line 345
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    .line 346
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    .line 347
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 349
    new-instance p1, Landroid/widget/TextView;
    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 350
    const-string v2, "X100 Pro \u9002\u914d\u7248\uff08v1.7.12\uff09\uff1a\u9002\u914d X100 Pro \u76f8\u673a 13.0.50.313\u3002\n\n\u672c\u7248\u66f4\u65b0\uff1a\u4fee\u590d\u6a21\u5757\u5165\u53e3\u52a0\u8f7d\u5931\u8d25\uff1b\u89e3\u9501\u672c\u673a\u5168\u90e8 44 \u6b3e\u6c34\u5370\uff1b\u8054\u540d/\u4e09\u4e3d\u9e25/Zsiga \u8fb9\u6846\u4f7f\u7528\u76f8\u673a\u5185\u7f6e\u8fb9\u6846\u56fe\u6848\u5408\u6210\u4e3b\u9898\u80cc\u666f\uff0c\u4fee\u590d\u95ea\u9000\u5e76\u907f\u514d\u91d1\u8272\u9ed8\u8ba4\u7eb9\u7406\u3002\n\n\u529f\u80fd\u603b\u89c8\uff1a\n\u2022 \u62cd\u7167\uff1a42 \u9879\u6ee4\u955c / 16 \u6b3e\u4eba\u6587\u98ce\u683c\n\u2022 \u6c34\u5370\uff1a\u89e3\u9501\u672c\u673a\u5168\u90e8\u6c34\u5370 + \u81ea\u5b9a\u4e49\u6c34\u5370\u673a\u578b\n\u2022 \u5f55\u50cf\uff1a25 \u6b3e X500/X300 \u7535\u5f71 LUT\u3001\u81ea\u5b9a\u4e49 LUT \u5bfc\u5165/\u5220\u9664\n\u2022 \u666e\u901a\u5f55\u50cf 4K30 \u7535\u5f71\u865a\u5316\uff1b4K30 LUT/\u6ee4\u955c/\u865a\u5316\u7684\u9884\u89c8\u4e0e\u6210\u7247\u5c3a\u5bf8\u4fee\u590d\n\u2022 \u4e0d\u652f\u6301\uff1a4K60 \u591a\u6444/\u5168\u7126\u6bb5\u30014K60 LUT\u30018K LUT"
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v2, 0x41300000    # 11.0f
    .line 357
    invoke-virtual {p1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    const v2, -0xccaacd
    .line 358
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v2, 0x4
    .line 359
    invoke-direct {p0, v2}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result p0
    invoke-virtual {p1, v1, p0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 360
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method
.method private addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 2
    .line 374
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 375
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 p2, 0x2
    const/high16 v1, 0x41400000    # 12.0f
    .line 376
    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V
    const p2, -0x99999a
    .line 377
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 p2, 0x6
    .line 378
    invoke-direct {p0, p2}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result p0
    const/4 p2, 0x0
    invoke-virtual {v0, p2, p2, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 379
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method
.method private addSection(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 2
    .line 364
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 365
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 p2, 0x2
    const/high16 v1, 0x41600000    # 14.0f
    .line 366
    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V
    const p2, -0xff9934
    .line 367
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V
    .line 368
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 p2, 0x10
    .line 369
    invoke-direct {p0, p2}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result p2
    const/4 v1, 0x4
    invoke-direct {p0, v1}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result p0
    const/4 v1, 0x0
    invoke-virtual {v0, v1, p2, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 370
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method
.method private dp(I)I
    .locals 1
    int-to-float p1, p1
    .line 562
    invoke-virtual {p0}, Lcom/vivo/camera/unlock/MainActivity;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    const/4 v0, 0x1
    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p0
    invoke-static {p0}, Ljava/lang/Math;->round(F)I
    move-result p0
    return p0
.end method
.method private installLutPatch()V
    .locals 2
    .line 571
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const-string v1, "\u6b63\u5728\u5b89\u88c5 LUT \u8865\u4e01\u2026"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    .line 572
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/vivo/camera/unlock/MainActivity$13;
    invoke-direct {v1, p0}, Lcom/vivo/camera/unlock/MainActivity$13;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    .line 696
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method
.method private markLatestLog()V
    .locals 2
    .line 471
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const-string v1, "\u6b63\u5728\u6807\u8bb0\u6700\u65b0\u89c6\u9891\u2026"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    .line 472
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/vivo/camera/unlock/MainActivity$10;
    invoke-direct {v1, p0}, Lcom/vivo/camera/unlock/MainActivity$10;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    .line 522
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method
.method private openSystemPage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .line 526
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "\u6b63\u5728\u6253\u5f00 "
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    .line 527
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/vivo/camera/unlock/MainActivity$11;
    invoke-direct {v1, p0, p1, p2}, Lcom/vivo/camera/unlock/MainActivity$11;-><init>(Lcom/vivo/camera/unlock/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    .line 536
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method
.method private saveConfig()V
    .locals 6

    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity;->sp:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbPhotoFilter:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "photo_classic_movie"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbX300Filters:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "x300_filters"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbFrontAlgo:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "front_algo_off"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbBackFlash:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "back_portrait_flash"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbNativePalette:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "native_palette"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbCameraSense:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "camera_sense"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbWatermarkAll:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "watermark_all"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->etWatermarkModel:Landroid/widget/EditText;
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    const-string v2, "watermark_model"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbMovieLutExt:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "movie_lut_ext"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbMovieBlur4k:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "movie_blur_4k"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbLivePhotoP3:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "livephoto_video_p3"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbXdrFullScene:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "xdr_full_scene"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbBlurCoverAnim:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "blur_cover_animation"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbDebug:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "debug_log"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->cbPortraitHidden:Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v1
    const-string v2, "portrait_hidden"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    const-string v2, "force_144"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "humanities_film_style"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "livephoto_in_photo"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "wheel_zoom"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "livephoto_filter"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "video_pro"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "force_4k_lut"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "log_30_lut"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "sys_app_hidden"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "sys_sla"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "sys_artpp"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "sys_spatial"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "sys_holo"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "sys_audioext"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "force_4k120"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "force_4k60_lut"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "force_zoom_4k60"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "log_mode"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "humanities"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "super_panorama"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "livephoto_all_zoom"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v2, "ai_200mp"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v1

    invoke-static {p0}, Lcom/vivo/camera/unlock/Rms144;->release(Landroid/content/Context;)Z

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity;->sp:Landroid/content/SharedPreferences;
    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/ConfigSync;->sync(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v1

    const-string v2, "OK"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_0
    const-string v1, "\u5df2\u4fdd\u5b58\u5e76\u540c\u6b65\u3002\u76f8\u673a\u529f\u80fd\uff1a\u628a\u76f8\u673a\u5212\u6389\u91cd\u5f00\u3002"
    goto :goto_0

    :cond_0
    const-string v2, "NOROOT"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_1
    const-string v1, "\u5df2\u4fdd\u5b58\u672c\u673a\u914d\u7f6e\uff0c\u4f46 root \u540c\u6b65\u5931\u8d25\uff08\u76f8\u673a\u53ef\u80fd\u8bfb\u4e0d\u5230\uff09\u3002\u8bf7\u786e\u8ba4\u5df2\u6388\u4e88\u672c\u6a21\u5757 Root \u6743\u9650\u3002"
    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "\u5df2\u4fdd\u5b58\uff0c\u540c\u6b65\u7ed3\u679c: "
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1

    :goto_0
    iget-object v2, p0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, 0x1
    invoke-static {p0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object p0
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    return-void
.end method
.method private viewLog()V
    .locals 2
    .line 540
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const-string v1, "\u6b63\u5728\u8bfb\u53d6\u65e5\u5fd7\u2026"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    .line 541
    invoke-static {}, Lcom/vivo/camera/unlock/ConfigSync;->readCameraLog()Ljava/lang/String;
    move-result-object v0
    .line 542
    new-instance v1, Lcom/vivo/camera/unlock/MainActivity$12;
    invoke-direct {v1, p0, v0}, Lcom/vivo/camera/unlock/MainActivity$12;-><init>(Lcom/vivo/camera/unlock/MainActivity;Ljava/lang/String;)V
    invoke-virtual {p0, v1}, Lcom/vivo/camera/unlock/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16
    move-object/from16 v0, p0
    .line 61
    const-string v1, ""
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    const/4 v2, 0x1
    .line 62
    invoke-virtual {v0, v2}, Lcom/vivo/camera/unlock/MainActivity;->requestWindowFeature(I)Z
    .line 63
    const-string v3, "config_x90v1"
    const/4 v4, 0x0
    invoke-virtual {v0, v3, v4}, Lcom/vivo/camera/unlock/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v3
    iput-object v3, v0, Lcom/vivo/camera/unlock/MainActivity;->sp:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/vivo/camera/unlock/Rms144;->release(Landroid/content/Context;)Z
    const/16 v3, 0x12
    .line 72
    invoke-direct {v0, v3}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v3
    .line 74
    new-instance v7, Landroid/widget/LinearLayout;
    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    .line 75
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    .line 77
    new-instance v8, Landroid/widget/ScrollView;
    invoke-direct {v8, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    .line 78
    new-instance v9, Landroid/widget/LinearLayout;
    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    .line 79
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v10, 0x8
    .line 80
    invoke-direct {v0, v10}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v11
    invoke-virtual {v9, v3, v3, v3, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    .line 81
    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    .line 82
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v12, 0x3f800000    # 1.0f
    const/4 v13, -0x1
    invoke-direct {v11, v13, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v7, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 84
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 85
    const-string v11, "vivo X100 Pro \u76f8\u673a\u589e\u5f3a"
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v11, 0x41b00000    # 22.0f
    const/4 v12, 0x2
    .line 86
    invoke-virtual {v8, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V
    const/high16 v11, -0x1000000
    .line 87
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V
    .line 88
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    .line 89
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 93
    :try_start_0
    invoke-virtual {v0}, Lcom/vivo/camera/unlock/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v8
    invoke-virtual {v0}, Lcom/vivo/camera/unlock/MainActivity;->getPackageName()Ljava/lang/String;
    move-result-object v11
    invoke-virtual {v8, v11, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v8
    iget-object v8, v8, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :goto_0
    :catchall_0
    move-object v8, v1
    .line 96
    :goto_0
    new-instance v11, Landroid/widget/TextView;
    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 97
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-static {v0}, Lcom/vivo/camera/unlock/DevInfo;->label(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v15
    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v15
    if-lez v15, :cond_2
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v15, " \u00b7 v"
    invoke-direct {v1, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    :cond_2
    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x41400000    # 12.0f
    .line 98
    invoke-virtual {v11, v12, v1}, Landroid/widget/TextView;->setTextSize(IF)V
    const v8, -0x99999a
    .line 99
    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v14, 0x4
    .line 100
    invoke-direct {v0, v14}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v15
    const/16 v8, 0xa
    invoke-direct {v0, v8}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v1
    invoke-virtual {v11, v4, v15, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 101
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 103
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    .line 104
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v11, 0xc
    .line 105
    invoke-direct {v0, v11}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v15
    invoke-direct {v0, v8}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v10
    invoke-direct {v0, v11}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v11
    invoke-direct {v0, v8}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v2
    invoke-virtual {v1, v15, v10, v11, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const v2, -0xe0905
    .line 106
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    .line 107
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, -0x2
    invoke-direct {v2, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 109
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 110
    const-string v11, "\u65b0\u624b\u4e09\u6b65"
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v11, 0x41600000    # 14.0f
    .line 111
    invoke-virtual {v2, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V
    const v11, -0xe0b187
    .line 112
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V
    .line 113
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    .line 114
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 116
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 117
    const-string v11, "1. LSPosed \u542f\u7528\u5e76\u52fe\u9009\uff1a\u76f8\u673a\n2. \u66f4\u65b0 LUT \u8865\u4e01\uff08\u9996\u6b21\u5fc5\u505a\uff0c\u7136\u540e\u91cd\u542f\u624b\u673a\uff09\n3. \u9009\u529f\u80fd \u2192 \u4fdd\u5b58\u5e76\u751f\u6548 \u2192 \u91cd\u5f00\u76f8\u673a"
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v11, 0x41500000    # 13.0f
    .line 120
    invoke-virtual {v2, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V
    const v11, -0xbbbbbc
    .line 121
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v15, 0x6
    .line 122
    invoke-direct {v0, v15}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v11
    invoke-direct {v0, v14}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v15
    invoke-virtual {v2, v4, v11, v4, v15}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 123
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 125
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    .line 126
    const-string v11, "\u66f4\u65b0 LUT \u8865\u4e01\uff08\u9996\u6b21\u5fc5\u505a\uff09"
    invoke-virtual {v2, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    .line 127
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setAllCaps(Z)V
    .line 128
    new-instance v11, Lcom/vivo/camera/unlock/MainActivity$1;
    invoke-direct {v11, v0}, Lcom/vivo/camera/unlock/MainActivity$1;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-virtual {v2, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    .line 133
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v11, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 135
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 136
    const-string v11, "\u8865\u4e01\u4f1a\u51c6\u5907\u62cd\u7167\u6ee4\u955c\u300125\u6b3e\u7535\u5f71 LUT \u548c\u56fe\u6807\uff1b\u66f4\u65b0\u4e00\u6b21\u5373\u53ef\uff0c\u76f8\u673a\u5347\u7ea7\u540e\u9700\u8981\u91cd\u65b0\u66f4\u65b0\u3002"
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v11, 0x41300000    # 11.0f
    .line 137
    invoke-virtual {v2, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V
    const v15, -0x888889
    .line 138
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextColor(I)V
    .line 139
    invoke-direct {v0, v14}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v15
    invoke-virtual {v2, v4, v15, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 140
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 142
    invoke-direct {v0, v9}, Lcom/vivo/camera/unlock/MainActivity;->addFeatureOverview(Landroid/widget/LinearLayout;)V
    .line 144
    const-string v1, "\u6ee4\u955c"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addSection(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 145
    const-string v1, "\u5efa\u8bae\u5168\u5f00\uff1b\u65b0\u6b3e\u6ee4\u955c\u9700\u8981\u5148\u66f4\u65b0\u4e0a\u9762\u7684\u6ee4\u955c\u8865\u4e01\u3002"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 146
    const-string v1, "photo_classic_movie"
    const-string v2, "\u89e3\u9501\u66f4\u591a\u62cd\u7167\u6ee4\u955c"
    const/4 v15, 0x1
    invoke-direct {v0, v9, v1, v2, v15}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbPhotoFilter:Landroid/widget/CheckBox;
    .line 148
    const-string v1, "x300_filters"
    const-string v2, "\u89e3\u9501\u65b0\u6b3e\u6ee4\u955c\u548c\u4eba\u6587\u98ce\u683c"
    invoke-direct {v0, v9, v1, v2, v15}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbX300Filters:Landroid/widget/CheckBox;
    .line 153
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    .line 154
    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V
    .line 155
    invoke-direct {v0, v8}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v2
    const/16 v15, 0x8
    invoke-direct {v0, v15}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v14
    invoke-direct {v0, v8}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v8
    invoke-direct {v0, v15}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v4
    invoke-virtual {v1, v2, v14, v8, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const v2, -0x80809
    .line 156
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    .line 157
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v2, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 159
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 160
    const-string v4, "\u65b0\u6ee4\u955c\u6765\u81ea\u54ea\u53f0\u624b\u673a\uff1f"
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41400000    # 12.0f
    .line 161
    invoke-virtual {v2, v12, v4}, Landroid/widget/TextView;->setTextSize(IF)V
    const v14, -0xbbbbbc
    .line 162
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextColor(I)V
    .line 163
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    .line 164
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 166
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    .line 167
    const-string v4, "X300 Ultra + X500 Pro Max\uff08\u6548\u679c\u76f8\u540c\uff09\uff1a\u4eba\u6587\u751f\u6d3b\u3001\u4eba\u6587\u8096\u50cf\u3001\u4eba\u6587\u8857\u5934\u3001\u6696\u5149\u3001\u51b7\u5f71\u3001\u6674\u5929\u3001\u8ffd\u5149\u3001\u6495\u62c9\u7247\n\u4e24\u673a\u90fd\u6709\uff0c\u7528 X500 Pro Max \u7248\uff1a\u6d53\u90c1\u3001\u51b7\u767d\n\u4ec5 X300 Ultra \u6709\uff1a\u5f53\u4ee3\u7535\u5f71\u3001\u67d4\u7070\u3001\u6d53\u5f69"
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    .line 170
    invoke-virtual {v2, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V
    const v4, -0x99999a
    .line 171
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v4, 0x3
    .line 172
    invoke-direct {v0, v4}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v4
    const/4 v8, 0x0
    invoke-virtual {v2, v8, v4, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 173
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 175
    const-string v1, "\u62cd\u7167\u529f\u80fd"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addSection(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 176
    const-string v1, "\u6309\u9700\u5f00\u5173\uff0c\u9ed8\u8ba4\u5373\u53ef\u3002"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    const/4 v11, 0x1
    .line 182
    const-string v1, "back_portrait_flash"
    const-string v2, "\u4eba\u50cf\u6a21\u5f0f\u540e\u7f6e\u95ea\u5149\u706f"
    invoke-direct {v0, v9, v1, v2, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbBackFlash:Landroid/widget/CheckBox;
    const/4 v11, 0x1
    const-string v1, "native_palette"
    const-string v2, "\u539f\u751f\u8c03\u8272\u76d8\uff08BlueImageTone\uff09"
    invoke-direct {v0, v9, v1, v2, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbNativePalette:Landroid/widget/CheckBox;
    const-string v1, "camera_sense"
    const-string v2, "\u539f\u751f\u5149\u5f71\uff08\u4ec5\u5f00\u5173\u65e0\u7b97\u6cd5\uff09"
    invoke-direct {v0, v9, v1, v2, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbCameraSense:Landroid/widget/CheckBox;
    const-string v1, "\u5907\u6ce8\uff1a\u539f\u751f\u5149\u5f71\u4ec5\u89e3\u9501\u76f8\u673a\u5f00\u5173\uff0cX100 Pro \u6ca1\u6709\u5e95\u5c42\u7b97\u6cd5\uff0c\u5f00\u542f\u65e0\u5b9e\u9645\u6548\u679c\uff0c\u4e14\u53ef\u80fd\u4e0e HDR \u4e92\u65a5\u3002"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 184
    const-string v1, "\u6c34\u5370"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addSection(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 185
    const-string v1, "\u89e3\u9501\u672c\u673a\u5168\u90e8\u9690\u85cf\u6c34\u5370\uff0c\u5e76\u53ef\u81ea\u5b9a\u4e49\u6c34\u5370\u673a\u578b\u3002"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 186
    const-string v1, "watermark_all"
    const-string v2, "\u89e3\u9501\u672c\u673a\u5168\u90e8\u6c34\u5370\uff0844 \u6b3e\uff09"
    const/4 v15, 0x1
    invoke-direct {v0, v9, v1, v2, v15}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbWatermarkAll:Landroid/widget/CheckBox;
    .line 187
    const-string v1, "\u6c34\u5370\u673a\u578b\uff08\u7559\u7a7a = \u9ed8\u8ba4\uff0c\u4e0d\u8d85\u8fc7 15 \u5b57\uff09"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 188
    new-instance v1, Landroid/widget/EditText;
    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    const-string v2, "\u4f8b\uff1avivo X500 Pro Max / vivo X300 Ultra"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V
    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/high16 v2, 0x41400000    # 12.0f
    invoke-virtual {v1, v12, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    iget-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->sp:Landroid/content/SharedPreferences;
    const-string v15, "watermark_model"
    const-string v14, ""
    invoke-interface {v2, v15, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v15, 0xc
    invoke-direct {v0, v15}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v14
    const/16 v15, 0x8
    invoke-direct {v0, v15}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v15
    invoke-virtual {v1, v14, v15, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->etWatermarkModel:Landroid/widget/EditText;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, -0x2
    invoke-direct {v2, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 189
    const-string v1, "\u5f55\u50cf\u6269\u5c55"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addSection(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 190
    const-string v1, "\u5df2\u5408\u5e76\u539f\u300c\u5f55\u50cf LUT \u6269\u5c55\u300d\uff1b\u9ed8\u8ba4\u5f00\u542f\uff0c\u4fee\u6539\u540e\u8bf7\u4fdd\u5b58\u5e76\u91cd\u5f00\u76f8\u673a\u3002"
    invoke-direct {v0, v9, v1}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 191
    const-string v1, "movie_lut_ext"
    const-string v2, "25 \u6b3e X500/X300 \u7535\u5f71 LUT + \u81ea\u5b9a\u4e49\u5bfc\u5165/\u5220\u9664"
    invoke-direct {v0, v9, v1, v2, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbMovieLutExt:Landroid/widget/CheckBox;
    .line 193
    const-string v1, "movie_blur_4k"
    const-string v2, "4K30 \u7535\u5f71\u865a\u5316\uff08\u666e\u901a\u5f55\u50cf\uff0c\u4fdd\u6301\u7535\u5f71\u753b\u5e45\uff09"
    invoke-direct {v0, v9, v1, v2, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v1
    iput-object v1, v0, Lcom/vivo/camera/unlock/MainActivity;->cbMovieBlur4k:Landroid/widget/CheckBox;
    .line 249
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v11, 0x1
    .line 250
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v8, 0x0
    .line 265
    const-string v2, "\u5b9e\u9a8c / \u6392\u969c\u529f\u80fd\uff0c\u4e0d\u786e\u5b9a\u5c31\u4fdd\u6301\u9ed8\u8ba4\u3002"
    invoke-direct {v0, v1, v2}, Lcom/vivo/camera/unlock/MainActivity;->addHint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .line 266
    const-string v2, "front_algo_off"
    const-string v4, "\u5173\u95ed\u524d\u7f6e\u7f8e\u989c\u7b97\u6cd5"
    invoke-direct {v0, v1, v2, v4, v8}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v2
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->cbFrontAlgo:Landroid/widget/CheckBox;
    .line 268
    const-string v2, "portrait_hidden"
    const-string v4, "\u89e3\u9501\u9690\u85cf\u4eba\u50cf\u529f\u80fd\uff08\u5b9e\u9a8c\uff09"
    const/4 v11, 0x1
    invoke-direct {v0, v1, v2, v4, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v2
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->cbPortraitHidden:Landroid/widget/CheckBox;
    .line 270
    const-string v2, "livephoto_video_p3"
    const-string v4, "\u52a8\u6001\u7167\u7247\u89c6\u9891 P3 \u5e7f\u8272\u57df"
    invoke-direct {v0, v1, v2, v4, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v2
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->cbLivePhotoP3:Landroid/widget/CheckBox;
    .line 272
    const-string v2, "xdr_full_scene"
    const-string v4, "XDR \u5168\u573a\u666f"
    invoke-direct {v0, v1, v2, v4, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v2
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->cbXdrFullScene:Landroid/widget/CheckBox;
    .line 274
    const-string v2, "blur_cover_animation"
    const-string v4, "\u52a8\u6001\u7167\u7247\u6a21\u7cca\u5c01\u9762\u52a8\u753b"
    invoke-direct {v0, v1, v2, v4, v11}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v2
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->cbBlurCoverAnim:Landroid/widget/CheckBox;
    .line 276
    const-string v2, "debug_log"
    const-string v4, "\u8f93\u51fa\u8be6\u7ec6\u65e5\u5fd7\uff08\u6392\u67e5\u95ee\u9898\uff09"
    const/4 v8, 0x0
    invoke-direct {v0, v1, v2, v4, v8}, Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    move-result-object v2
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->cbDebug:Landroid/widget/CheckBox;
    .line 279
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    .line 280
    const-string v4, "\u628a\u6700\u65b0\u89c6\u9891\u6807\u8bb0\u4e3a Log\uff08\u76f8\u518c\u53ef\u8fd8\u539f\uff09"
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    .line 281
    new-instance v4, Lcom/vivo/camera/unlock/MainActivity$6;
    invoke-direct {v4, v0}, Lcom/vivo/camera/unlock/MainActivity$6;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    .line 286
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 288
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    .line 289
    const-string v4, "\u67e5\u770b\u8fd0\u884c\u65e5\u5fd7\uff08\u6392\u67e5\u95ee\u9898\uff09"
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    .line 290
    new-instance v4, Lcom/vivo/camera/unlock/MainActivity$7;
    invoke-direct {v4, v0}, Lcom/vivo/camera/unlock/MainActivity$7;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    .line 295
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 297
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v2, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 299
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v11, 0x1
    .line 300
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const v2, -0xa0a0b
    .line 301
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    const/4 v4, 0x6
    .line 302
    invoke-direct {v0, v4}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v2
    invoke-direct {v0, v4}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v4
    invoke-virtual {v1, v3, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    .line 304
    new-instance v2, Landroid/view/View;
    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const v3, -0x222223
    .line 305
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V
    .line 306
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v0, v11}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v4
    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 308
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    .line 309
    const-string v3, "\u4fdd\u5b58\u5e76\u751f\u6548\uff08\u6539\u5b8c\u70b9\u8fd9\u91cc\uff09"
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/high16 v3, 0x41800000    # 16.0f
    .line 310
    invoke-virtual {v2, v12, v3}, Landroid/widget/Button;->setTextSize(IF)V
    const/4 v8, 0x0
    .line 311
    invoke-virtual {v2, v8}, Landroid/widget/Button;->setAllCaps(Z)V
    .line 312
    new-instance v3, Lcom/vivo/camera/unlock/MainActivity$8;
    invoke-direct {v3, v0}, Lcom/vivo/camera/unlock/MainActivity$8;-><init>(Lcom/vivo/camera/unlock/MainActivity;)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    .line 317
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 319
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const/high16 v6, 0x41400000    # 12.0f
    .line 320
    invoke-virtual {v2, v12, v6}, Landroid/widget/TextView;->setTextSize(IF)V
    .line 321
    iget-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const v14, -0xbbbbbc
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextColor(I)V
    .line 322
    iget-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const/4 v3, 0x4
    invoke-direct {v0, v3}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v3
    invoke-direct {v0, v12}, Lcom/vivo/camera/unlock/MainActivity;->dp(I)I
    move-result v4
    const/4 v8, 0x0
    invoke-virtual {v2, v8, v3, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    .line 323
    iget-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    const-string v3, "\u9009\u597d\u529f\u80fd\u540e\uff0c\u70b9\u300c\u4fdd\u5b58\u5e76\u751f\u6548\u300d\u3002"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    .line 324
    iget-object v2, v0, Lcom/vivo/camera/unlock/MainActivity;->tvStatus:Landroid/widget/TextView;
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 326
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v2, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .line 327
    invoke-virtual {v0, v7}, Lcom/vivo/camera/unlock/MainActivity;->setContentView(Landroid/view/View;)V
    return-void
.end method
