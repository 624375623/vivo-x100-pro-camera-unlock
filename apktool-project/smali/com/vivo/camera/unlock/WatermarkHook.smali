.class public final Lcom/vivo/camera/unlock/WatermarkHook;
.super Ljava/lang/Object;
.source "WatermarkHook.java"


# static fields
.field private static final BRAND:Ljava/lang/String; = "vivo"

.field private static final TAG:Ljava/lang/String; = "VivoCamUnlock"

.field private static final THEME_ASSETS:[Ljava/lang/String;

.field private static sCl:Ljava/lang/ClassLoader;

.field private static sCopyTemplate:Ljava/lang/reflect/Method;

.field private static sEnabled:Z

.field private static volatile sFallbackDrawableId:I

.field private static sFallbackLogged:Z

.field private static sInjectLogged:Z

.field private static sInstalled:Z

.field private static sModel:Ljava/lang/String;

.field private static sModelLogged:Z

.field private static volatile sModulePath:Ljava/lang/String;

.field private static volatile sPool:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "**>;"
        }
    .end annotation
.end field

.field private static sPoolFailed:Z

.field private static sSetSelected:Ljava/lang/reflect/Method;

.field private static sSetShow:Ljava/lang/reflect/Method;

.field private static sSupportLogged:Z

.field private static final sThemeCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 32
    const-string v0, ""

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    .line 36
    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    .line 38
    const-string v9, "watermark_ppmt_item_image_sandcastles.webp"

    const-string v10, "watermark_ppmt_item_image_night.webp"

    const-string v1, "watermark_sanrio_item_image_family.webp"

    const-string v2, "watermark_sanrio_item_image_hello_kitty.webp"

    const-string v3, "watermark_sanrio_item_image_melody.webp"

    const-string v4, "watermark_sanrio_item_image_kuromi.webp"

    const-string v5, "watermark_sanrio_item_image_big_eared_dog.webp"

    const-string v6, "watermark_sanrio_item_image_pudding_dog.webp"

    const-string v7, "watermark_ppmt_item_image_wonderworld.webp"

    const-string v8, "watermark_ppmt_item_image_clouds.webp"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->THEME_ASSETS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->enrichCoreMap(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100([Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->mergeWithPool([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)I
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelFor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300()Z
    .locals 1

    .line 20
    sget-boolean v0, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z

    return v0
.end method

.method static synthetic access$302(Z)Z
    .locals 0

    .line 20
    sput-boolean p0, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z

    return p0
.end method

.method static synthetic access$400(Landroid/content/Context;)I
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->fallbackDrawable(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(I)Z
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->isThemeId(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/content/Context;I)[B
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/WatermarkHook;->buildThemeBytes(Landroid/content/Context;I)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(I)[I
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSize(I)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/String;)I
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelForPath(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static buildThemeBytes(Landroid/content/Context;I)[B
    .locals 30

    .line 357
    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    monitor-enter v1

    .line 358
    :try_start_0
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 359
    if-eqz v0, :cond_0

    monitor-exit v1

    return-object v0

    .line 360
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    .line 361
    shr-int/lit8 v0, p1, 0x4

    and-int/lit8 v0, v0, 0xf

    .line 362
    and-int/lit8 v1, p1, 0xf

    .line 363
    const/4 v2, 0x0

    if-ltz v0, :cond_18

    sget-object v3, Lcom/vivo/camera/unlock/WatermarkHook;->THEME_ASSETS:[Ljava/lang/String;

    array-length v3, v3

    if-lt v0, v3, :cond_1

    goto/16 :goto_12

    .line 364
    :cond_1
    invoke-static {v1}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSize(I)[I

    move-result-object v3

    .line 365
    const/4 v4, 0x0

    aget v5, v3, v4

    const/4 v6, 0x1

    aget v3, v3, v6

    .line 366
    nop

    .line 368
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "wmfb/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/vivo/camera/unlock/WatermarkHook;->THEME_ASSETS:[Ljava/lang/String;

    aget-object v8, v8, v0

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v8, p0

    invoke-static {v8, v7}, Lcom/vivo/camera/unlock/WatermarkHook;->openThemeAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 369
    if-nez v7, :cond_3

    .line 370
    :try_start_2
    const-string v1, "VivoCamUnlock"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "theme asset stream null: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/vivo/camera/unlock/WatermarkHook;->THEME_ASSETS:[Ljava/lang/String;

    aget-object v0, v4, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " path="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 371
    nop

    .line 451
    if-eqz v7, :cond_2

    :try_start_3
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 371
    :cond_2
    :goto_0
    return-object v2

    .line 447
    :catchall_1
    move-exception v0

    goto/16 :goto_f

    .line 373
    :cond_3
    :try_start_4
    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 374
    if-nez v8, :cond_5

    .line 451
    if-eqz v7, :cond_4

    :try_start_5
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 374
    :cond_4
    :goto_1
    return-object v2

    .line 375
    :cond_5
    :try_start_6
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 376
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v3, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 377
    new-instance v15, Landroid/graphics/Canvas;

    invoke-direct {v15, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 378
    if-le v5, v3, :cond_6

    move v11, v6

    goto :goto_2

    :cond_6
    move v11, v4

    .line 379
    :goto_2
    if-eq v5, v3, :cond_8

    const/4 v12, 0x3

    if-ne v1, v12, :cond_7

    goto :goto_3

    :cond_7
    move v12, v4

    goto :goto_4

    :cond_8
    :goto_3
    move v12, v6

    .line 380
    :goto_4
    int-to-float v14, v5

    const/high16 v13, 0x40400000    # 3.0f

    div-float v13, v14, v13

    if-nez v11, :cond_a

    if-eqz v12, :cond_9

    goto :goto_5

    :cond_9
    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_a
    :goto_5
    const v11, 0x3f333333    # 0.7f

    :goto_6
    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 381
    mul-int/lit8 v12, v3, 0x2

    div-int/lit8 v13, v12, 0x5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-le v11, v13, :cond_b

    :try_start_7
    div-int/lit8 v11, v12, 0x5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 382
    :cond_b
    :try_start_8
    new-instance v13, Landroid/graphics/Paint;

    const/4 v12, 0x2

    invoke-direct {v13, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 384
    nop

    .line 385
    const/16 v12, 0x8

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 386
    nop

    .line 387
    const-wide/16 v17, 0x0

    move-wide/from16 v19, v17

    move-wide/from16 v21, v19

    move-wide/from16 v23, v21

    move-wide/from16 v25, v23

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v4, :cond_e

    .line 388
    const/4 v12, 0x0

    :goto_8
    if-ge v12, v0, :cond_d

    .line 389
    invoke-virtual {v8, v12, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 390
    move/from16 v16, v4

    ushr-int/lit8 v4, v6, 0x18

    and-int/lit16 v4, v4, 0xff

    .line 391
    move/from16 v27, v14

    const/16 v14, 0x80

    if-ge v4, v14, :cond_c

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    goto :goto_9

    .line 392
    :cond_c
    shr-int/lit8 v4, v6, 0x10

    and-int/lit16 v4, v4, 0xff

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    int-to-long v7, v4

    add-long v21, v21, v7

    .line 393
    shr-int/lit8 v4, v6, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-long v7, v4

    add-long v23, v23, v7

    .line 394
    and-int/lit16 v4, v6, 0xff

    int-to-long v6, v4

    add-long v25, v25, v6

    .line 395
    const-wide/16 v6, 0x1

    add-long v19, v19, v6

    .line 388
    :goto_9
    add-int/lit8 v12, v12, 0x4

    move/from16 v4, v16

    move/from16 v14, v27

    move-object/from16 v7, v28

    move-object/from16 v8, v29

    const/4 v6, 0x1

    goto :goto_8

    .line 387
    :cond_d
    move/from16 v16, v4

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    move/from16 v27, v14

    add-int/lit8 v2, v2, 0x2

    const/4 v6, 0x1

    const/16 v12, 0x8

    goto :goto_7

    .line 398
    :cond_e
    move-object/from16 v28, v7

    move-object/from16 v29, v8

    move/from16 v27, v14

    cmp-long v2, v19, v17

    if-lez v2, :cond_f

    :try_start_9
    div-long v6, v21, v19

    long-to-int v4, v6

    goto :goto_a

    .line 447
    :catchall_3
    move-exception v0

    move-object/from16 v7, v28

    goto/16 :goto_f

    .line 398
    :cond_f
    const/16 v4, 0xf4

    .line 399
    :goto_a
    if-lez v2, :cond_10

    div-long v6, v23, v19

    long-to-int v6, v6

    goto :goto_b

    :cond_10
    const/16 v6, 0xc8

    .line 400
    :goto_b
    if-lez v2, :cond_11

    div-long v7, v25, v19

    long-to-int v2, v7

    goto :goto_c

    :cond_11
    const/16 v2, 0xd2

    .line 401
    :goto_c
    rsub-int v7, v4, 0xff

    div-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v4

    .line 402
    rsub-int v8, v6, 0xff

    div-int/lit8 v8, v8, 0x6

    add-int/2addr v8, v6

    .line 403
    rsub-int v12, v2, 0xff

    div-int/lit8 v12, v12, 0x6

    add-int/2addr v12, v2

    .line 404
    sub-int v14, v3, v11

    add-int/lit8 v11, v14, 0xc

    move/from16 v16, v14

    const/4 v14, 0x1

    invoke-static {v14, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 405
    new-instance v14, Landroid/graphics/LinearGradient;

    int-to-float v11, v11

    shl-int/lit8 v7, v7, 0x10

    const/high16 v17, -0x1000000

    or-int v7, v7, v17

    const/16 v18, 0x8

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v7, v8

    or-int v24, v7, v12

    shl-int/lit8 v4, v4, 0x10

    or-int v4, v4, v17

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v4, v6

    or-int v25, v4, v2

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v14

    move/from16 v23, v11

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 409
    const/4 v12, 0x0

    const/4 v2, 0x0

    move v4, v11

    move-object v11, v15

    move-object v6, v13

    move v13, v2

    move/from16 v7, v16

    move/from16 v2, v27

    move v14, v2

    move-object v8, v15

    move v15, v4

    move-object/from16 v16, v6

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 410
    const/4 v4, 0x0

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 411
    new-instance v4, Landroid/graphics/Rect;

    const/4 v11, 0x0

    invoke-direct {v4, v11, v11, v0, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 412
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v11, v7, v5, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 413
    move-object/from16 v9, v29

    invoke-virtual {v8, v9, v4, v0, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 418
    :try_start_a
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->deviceModelForFrame()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 419
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "vivo"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 420
    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 421
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_12

    const-string v0, "X100 Pro"

    .line 423
    :cond_12
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "vivo "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 424
    new-instance v4, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v4, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 425
    const v6, -0x79e08e

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 426
    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 427
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 428
    const-string v11, "sans-serif"

    invoke-static {v11, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 429
    const v6, 0x3d4ccccd    # 0.05f

    mul-float v14, v2, v6

    .line 430
    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 431
    invoke-static {v1, v5}, Lcom/vivo/camera/unlock/WatermarkHook;->themeFrameHeight(II)I

    move-result v1

    int-to-float v1, v1

    .line 432
    int-to-float v3, v3

    sub-float/2addr v3, v1

    const v1, 0x3d6147ae    # 0.055f

    mul-float/2addr v1, v2

    add-float/2addr v3, v1

    .line 433
    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v14

    cmpg-float v5, v3, v1

    if-gez v5, :cond_13

    move v3, v1

    .line 434
    :cond_13
    int-to-float v1, v7

    sub-float/2addr v1, v14

    cmpl-float v5, v3, v1

    if-lez v5, :cond_14

    move v3, v1

    .line 435
    :cond_14
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v2, v1

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v14, v2

    add-float/2addr v3, v14

    invoke-virtual {v8, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 437
    goto :goto_d

    .line 436
    :catchall_4
    move-exception v0

    .line 438
    :goto_d
    :try_start_b
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 439
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x5a

    invoke-virtual {v10, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 440
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 441
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 442
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 443
    sget-object v2, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    monitor-enter v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 444
    :try_start_c
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 446
    nop

    .line 451
    if-eqz v28, :cond_15

    :try_start_d
    invoke-virtual/range {v28 .. v28}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_e

    :catchall_5
    move-exception v0

    .line 446
    :cond_15
    :goto_e
    return-object v1

    .line 445
    :catchall_6
    move-exception v0

    :try_start_e
    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :try_start_f
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    .line 447
    :catchall_7
    move-exception v0

    move-object/from16 v28, v7

    goto :goto_f

    :catchall_8
    move-exception v0

    const/4 v7, 0x0

    .line 448
    :goto_f
    :try_start_10
    const-string v1, "VivoCamUnlock"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "build theme background failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .line 449
    nop

    .line 451
    if-eqz v7, :cond_16

    :try_start_11
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    goto :goto_10

    :catchall_9
    move-exception v0

    .line 449
    :cond_16
    :goto_10
    const/4 v1, 0x0

    return-object v1

    .line 451
    :catchall_a
    move-exception v0

    move-object v1, v0

    if-eqz v7, :cond_17

    :try_start_12
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    goto :goto_11

    :catchall_b
    move-exception v0

    .line 452
    :cond_17
    :goto_11
    throw v1

    .line 363
    :cond_18
    :goto_12
    const/4 v1, 0x0

    return-object v1

    .line 360
    :catchall_c
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    throw v0
.end method

.method private static deviceModelForFrame()Ljava/lang/String;
    .locals 7

    .line 245
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    return-object v0

    .line 246
    :cond_0
    const-string v0, ""

    .line 248
    :try_start_0
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 249
    const-string v2, "get"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 250
    const-string v2, "ro.vivo.market.name"

    const-string v3, "ro.product.marketname"

    const-string v4, "ro.vivo.product.model"

    const-string v5, "ro.product.model"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    .line 251
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_4

    aget-object v4, v2, v3

    .line 252
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 253
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_3

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 254
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 255
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "vivo"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "x100"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 259
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_3

    move-object v0, v4

    goto :goto_2

    .line 256
    :cond_2
    :goto_1
    nop

    .line 257
    move-object v0, v4

    goto :goto_3

    .line 251
    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 263
    :cond_4
    :goto_3
    goto :goto_4

    .line 262
    :catchall_0
    move-exception v1

    .line 264
    :goto_4
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-nez v0, :cond_5

    const-string v0, "X100 Pro"

    goto :goto_5

    :cond_5
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 265
    :cond_6
    :goto_5
    return-object v0
.end method

.method private static enrichCoreMap(Ljava/lang/Object;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 682
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->poolMap()Ljava/util/Map;

    move-result-object v0

    .line 683
    if-eqz v0, :cond_c

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 684
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "coreMap"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 685
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 686
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 687
    instance-of v1, p0, Ljava/util/Map;

    if-nez v1, :cond_1

    return-void

    .line 688
    :cond_1
    check-cast p0, Ljava/util/Map;

    .line 689
    nop

    .line 690
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    .line 691
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 692
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 693
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    .line 694
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_2

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/vivo/camera/unlock/WatermarkHook;->isSafe(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 695
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 696
    add-int/lit8 v4, v4, 0x1

    .line 698
    :cond_3
    goto :goto_0

    .line 699
    :cond_4
    nop

    .line 700
    nop

    .line 701
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v3

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "VivoCamUnlock"

    if-eqz v5, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 702
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    .line 703
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 704
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_5

    if-eqz v5, :cond_5

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/vivo/camera/unlock/WatermarkHook;->isSafe(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_1

    .line 705
    :cond_6
    nop

    .line 706
    invoke-static {v5}, Lcom/vivo/camera/unlock/WatermarkHook;->initTemplateMethods(Ljava/lang/Object;)V

    .line 707
    invoke-interface {p0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 708
    if-nez v5, :cond_8

    .line 711
    :try_start_0
    sget-object v5, Lcom/vivo/camera/unlock/WatermarkHook;->sCopyTemplate:Ljava/lang/reflect/Method;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v5, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 715
    nop

    .line 716
    if-nez v5, :cond_7

    goto :goto_1

    .line 717
    :cond_7
    sget-object v6, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 718
    sget-object v6, Lcom/vivo/camera/unlock/WatermarkHook;->sSetSelected:Ljava/lang/reflect/Method;

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    invoke-interface {p0, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    add-int/lit8 v3, v3, 0x1

    .line 721
    goto :goto_2

    .line 712
    :catch_0
    move-exception v5

    .line 713
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "watermark template skipped "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 714
    goto :goto_1

    .line 722
    :cond_8
    sget-object v6, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    add-int/lit8 v1, v1, 0x1

    .line 725
    :goto_2
    goto :goto_1

    .line 726
    :cond_9
    sget-boolean v0, Lcom/vivo/camera/unlock/WatermarkHook;->sInjectLogged:Z

    if-eqz v0, :cond_a

    if-gtz v3, :cond_a

    if-lez v4, :cond_b

    .line 727
    :cond_a
    sput-boolean v2, Lcom/vivo/camera/unlock/WatermarkHook;->sInjectLogged:Z

    .line 728
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "watermark coreMap added="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " removed="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " shown="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 729
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 728
    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    :cond_b
    return-void

    .line 683
    :cond_c
    :goto_3
    return-void
.end method

.method private static fallbackDrawable(Landroid/content/Context;)I
    .locals 5

    .line 456
    const-string v0, "drawable"

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 457
    :cond_0
    sget v1, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackDrawableId:I

    .line 458
    if-eqz v1, :cond_1

    return v1

    .line 460
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "wm_texture_matrial_gold"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 461
    if-nez v1, :cond_2

    .line 462
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "wm_matrial_aigc_default_bg_3"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v3, v0, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    move v1, p0

    .line 464
    :cond_2
    if-eqz v1, :cond_3

    sput v1, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackDrawableId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 466
    :cond_3
    goto :goto_0

    .line 465
    :catchall_0
    move-exception p0

    .line 467
    :goto_0
    return v1
.end method

.method private static hookSupportArray(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 142
    const-string v0, "."

    const-string v1, "VivoCamUnlock"

    const/4 v2, 0x0

    :try_start_0
    invoke-static {p1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 143
    nop

    .line 144
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v5, p0, v2

    .line 145
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v6

    if-nez v6, :cond_0

    .line 146
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    const-class v7, [Ljava/lang/String;

    if-ne v6, v7, :cond_0

    .line 147
    new-instance v6, Lcom/vivo/camera/unlock/WatermarkHook$3;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/WatermarkHook$3;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 161
    add-int/lit8 v4, v4, 0x1

    .line 144
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 164
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "watermark support hooked: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    goto :goto_1

    .line 165
    :catchall_0
    move-exception p0

    .line 166
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "watermark support hook skipped "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :goto_1
    return-void
.end method

.method private static initTemplateMethods(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 669
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sCopyTemplate:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetSelected:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    return-void

    .line 670
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 672
    const/4 v0, 0x0

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    const-string v2, "om.j"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "p"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sCopyTemplate:Ljava/lang/reflect/Method;

    .line 673
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sCopyTemplate:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sCopyTemplate:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 676
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setShow"

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    .line 677
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setSelected"

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetSelected:Ljava/lang/reflect/Method;

    .line 678
    return-void

    .line 674
    :cond_1
    new-instance p0, Ljava/lang/NoSuchMethodException;

    const-string v0, "om.j.p(String)"

    invoke-direct {p0, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized install(Ljava/lang/ClassLoader;ZLjava/lang/String;)V
    .locals 3

    const-class v0, Lcom/vivo/camera/unlock/WatermarkHook;

    monitor-enter v0

    .line 64
    :try_start_0
    sget-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sInstalled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 65
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sInstalled:Z

    .line 66
    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    .line 67
    sput-boolean p1, Lcom/vivo/camera/unlock/WatermarkHook;->sEnabled:Z

    .line 68
    if-nez p2, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    sput-object p1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    .line 69
    const-string p1, "VivoCamUnlock"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "watermark hook install: all="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-boolean v2, Lcom/vivo/camera/unlock/WatermarkHook;->sEnabled:Z

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " modulePathReady="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v2, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    sget-boolean p1, Lcom/vivo/camera/unlock/WatermarkHook;->sEnabled:Z

    if-eqz p1, :cond_3

    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->installUnlock(Ljava/lang/ClassLoader;)V

    .line 72
    :cond_3
    sget-object p1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/WatermarkHook;->installModel(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    :cond_4
    monitor-exit v0

    return-void

    .line 63
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static installMissingResourceFallback(Ljava/lang/ClassLoader;)V
    .locals 9

    .line 472
    const-string v0, "getImageDimensions"

    const-string v1, "getFileContent"

    const-string v2, "VivoCamUnlock"

    :try_start_0
    const-string v3, "com.android.camera.utils.watermark.WatermarkUtils"

    const/4 v4, 0x0

    invoke-static {v3, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 473
    const-string v5, "getResourceId"

    const-class v6, Landroid/content/Context;

    const-class v7, Ljava/lang/String;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 474
    new-instance v6, Lcom/vivo/camera/unlock/WatermarkHook$4;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/WatermarkHook$4;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 507
    const-string v5, "com.android.camera.utils.Utils"

    invoke-static {v5, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 508
    const-class v6, Landroid/content/Context;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 509
    new-instance v7, Lcom/vivo/camera/unlock/WatermarkHook$5;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/WatermarkHook$5;-><init>()V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 522
    const-string v6, "com.android.camera.utils.BitmapUtil"

    invoke-static {v6, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 523
    const-class v4, Landroid/content/Context;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p0, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 524
    new-instance v6, Lcom/vivo/camera/unlock/WatermarkHook$6;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/WatermarkHook$6;-><init>()V

    invoke-static {v4, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 542
    const-string v4, "getWmSanrioFilePath"

    const-class v6, Landroid/content/Context;

    const-class v7, Ljava/lang/String;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7, v8}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 543
    new-instance v4, Lcom/vivo/camera/unlock/WatermarkHook$7;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/WatermarkHook$7;-><init>()V

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 569
    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v5, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 570
    new-instance v3, Lcom/vivo/camera/unlock/WatermarkHook$8;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/WatermarkHook$8;-><init>()V

    invoke-static {v1, v3}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 582
    const-class v1, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    filled-new-array {v1, v3}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 583
    new-instance v0, Lcom/vivo/camera/unlock/WatermarkHook$9;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/WatermarkHook$9;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 595
    const-string p0, "watermark missing-resource fallback installed"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 598
    goto :goto_0

    .line 596
    :catchall_0
    move-exception p0

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark resource fallback failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    :goto_0
    return-void
.end method

.method private static installModel(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .locals 12

    .line 739
    const-string v0, "VivoCamUnlock"

    :try_start_0
    const-string v1, "com.android.camera.utils.watermark.WatermarkUtils"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 740
    const-string v3, "com.android.camera.utils.watermark.WMLogo"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 741
    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 742
    const-string v3, "title"

    invoke-virtual {p0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    .line 743
    const-string v3, "product"

    invoke-virtual {p0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 744
    const/4 p0, 0x1

    invoke-virtual {v8, p0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 745
    invoke-virtual {v9, p0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 746
    invoke-static {p1}, Lcom/vivo/camera/unlock/WatermarkHook;->isBranded(Ljava/lang/String;)Z

    move-result v7

    .line 747
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x10

    if-lt v3, v4, :cond_0

    const/16 v3, 0xf

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, p1

    .line 749
    :goto_0
    const-string v4, "generateLogoText"

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 750
    new-instance v11, Lcom/vivo/camera/unlock/WatermarkHook$10;

    move-object v4, v11

    move-object v6, p1

    invoke-direct/range {v4 .. v9}, Lcom/vivo/camera/unlock/WatermarkHook$10;-><init>(Ljava/lang/reflect/Constructor;Ljava/lang/String;ZLjava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    invoke-static {v10, v11}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 765
    const-string v4, "getLogoLimitName"

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 766
    new-instance v2, Lcom/vivo/camera/unlock/WatermarkHook$11;

    invoke-direct {v2, v3}, Lcom/vivo/camera/unlock/WatermarkHook$11;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 772
    sget-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sModelLogged:Z

    if-nez v1, :cond_1

    .line 773
    sput-boolean p0, Lcom/vivo/camera/unlock/WatermarkHook;->sModelLogged:Z

    .line 774
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark model text = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 778
    :cond_1
    goto :goto_1

    .line 776
    :catchall_0
    move-exception p0

    .line 777
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark model hook failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    :goto_1
    return-void
.end method

.method private static installSanrioClickBypass(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 125
    const-string v0, "VivoCamUnlock"

    :try_start_0
    const-string v1, "wk.e"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 126
    const-string v1, "beforeOnItemClick"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 127
    new-instance v1, Lcom/vivo/camera/unlock/WatermarkHook$2;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/WatermarkHook$2;-><init>()V

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 134
    const-string p0, "sanrio click bypass installed"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    goto :goto_0

    .line 135
    :catchall_0
    move-exception p0

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sanrio click hook failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    :goto_0
    return-void
.end method

.method private static installUnlock(Ljava/lang/ClassLoader;)V
    .locals 11

    .line 76
    const-string v0, "VivoCamUnlock"

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    const-string v2, "supportWatermarkTmpl"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/WatermarkHook;->hookSupportArray(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v1, "com.android.camera.utils.watermark.WatermarkUtils"

    const-string v2, "supportAllWatermarkTmpl"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/WatermarkHook;->hookSupportArray(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->installSanrioClickBypass(Ljava/lang/ClassLoader;)V

    .line 79
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->installMissingResourceFallback(Ljava/lang/ClassLoader;)V

    .line 80
    invoke-static {p0}, Lcom/vivo/camera/unlock/SeasonalArtwork;->install(Ljava/lang/ClassLoader;)V

    .line 82
    :try_start_0
    const-string v1, "com.android.camera.featureconfig.configuration.watermark.WatermarkJSON"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 83
    new-instance v3, Lcom/vivo/camera/unlock/SeasonalWatermarks;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/SeasonalWatermarks;-><init>()V

    .line 84
    nop

    .line 85
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    array-length v4, v1

    move v5, v2

    move v6, v5

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v7, v1, v5

    .line 86
    invoke-virtual {v7}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 87
    array-length v9, v8

    const/4 v10, 0x1

    if-ne v9, v10, :cond_0

    aget-object v8, v8, v2

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_0

    .line 88
    new-instance v8, Lcom/vivo/camera/unlock/WatermarkHook$1;

    invoke-direct {v8, v3}, Lcom/vivo/camera/unlock/WatermarkHook$1;-><init>(Lcom/vivo/camera/unlock/SeasonalWatermarks;)V

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 106
    add-int/lit8 v6, v6, 0x1

    .line 85
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 109
    :cond_1
    if-lez v6, :cond_2

    invoke-virtual {v3, p0}, Lcom/vivo/camera/unlock/SeasonalWatermarks;->install(Ljava/lang/ClassLoader;)V

    .line 110
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark JSON constructors hooked: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    goto :goto_1

    .line 111
    :catchall_0
    move-exception p0

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "watermark JSON hook failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :goto_1
    return-void
.end method

.method private static isBranded(Ljava/lang/String;)Z
    .locals 7

    .line 734
    const-string v0, "vivo"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v6, v0, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "vivo "

    const/4 v5, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private static isSafe(Ljava/lang/String;)Z
    .locals 0

    .line 640
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isThemeId(I)Z
    .locals 1

    .line 175
    const/high16 v0, -0x1000000

    and-int/2addr p0, v0

    const/high16 v0, 0x7e000000

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static mergeWithPool([Ljava/lang/String;)[Ljava/lang/String;
    .locals 8

    .line 644
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->poolMap()Ljava/util/Map;

    move-result-object v0

    .line 645
    if-eqz v0, :cond_9

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 646
    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 648
    nop

    .line 649
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_3

    .line 650
    array-length v4, p0

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, p0, v5

    .line 651
    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v1, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 652
    :cond_1
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v6

    if-ne v6, v2, :cond_2

    const-string v6, "GRADUATE_SCHOOL"

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v1, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 650
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 655
    :cond_3
    if-nez p0, :cond_4

    move v4, v3

    goto :goto_1

    :cond_4
    array-length v4, p0

    .line 656
    :goto_1
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 657
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/vivo/camera/unlock/WatermarkHook;->isSafe(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 658
    :cond_5
    goto :goto_2

    .line 659
    :cond_6
    new-array v0, v3, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 660
    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-object p0

    .line 661
    :cond_7
    sget-boolean p0, Lcom/vivo/camera/unlock/WatermarkHook;->sSupportLogged:Z

    if-nez p0, :cond_8

    .line 662
    sput-boolean v2, Lcom/vivo/camera/unlock/WatermarkHook;->sSupportLogged:Z

    .line 663
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark templates unlocked: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " -> "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    array-length v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "VivoCamUnlock"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    :cond_8
    return-object v0

    .line 645
    :cond_9
    :goto_3
    return-object p0
.end method

.method static openThemeAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 9

    .line 312
    const-string v0, "com.vivo.camera.unlock"

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    .line 313
    const/4 v2, 0x0

    const-string v3, "VivoCamUnlock"

    const-string v4, "assets/"

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 314
    nop

    .line 316
    :try_start_0
    new-instance v5, Ljava/util/zip/ZipFile;

    invoke-direct {v5, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 317
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/vivo/camera/unlock/WatermarkHook;->readZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v1

    .line 318
    if-eqz v1, :cond_0

    array-length v6, v1

    if-lez v6, :cond_0

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 322
    :try_start_2
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 318
    :goto_0
    return-object v6

    .line 322
    :cond_0
    :try_start_3
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    .line 323
    goto :goto_3

    .line 319
    :catchall_2
    move-exception v1

    goto :goto_1

    :catchall_3
    move-exception v1

    move-object v5, v2

    .line 320
    :goto_1
    :try_start_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "open theme asset from modulePath failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 322
    if-eqz v5, :cond_2

    :try_start_5
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_4
    move-exception p0

    if-eqz v5, :cond_1

    :try_start_6
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_2

    :catchall_5
    move-exception p1

    .line 323
    :cond_1
    :goto_2
    throw p0

    .line 326
    :cond_2
    :goto_3
    :try_start_7
    const-class v1, Lcom/vivo/camera/unlock/WatermarkHook;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 327
    if-eqz v1, :cond_3

    return-object v1

    .line 328
    :catchall_6
    move-exception v1

    :cond_3
    nop

    .line 329
    if-eqz p0, :cond_6

    .line 331
    const/4 v1, 0x0

    const/4 v5, 0x2

    :try_start_8
    invoke-virtual {p0, v0, v5}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v5

    .line 332
    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 333
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 334
    const/16 v7, 0x2000

    new-array v7, v7, [B

    .line 336
    :goto_4
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_4

    invoke-virtual {v6, v7, v1, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_4

    .line 337
    :cond_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 338
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    return-object v5

    .line 339
    :catchall_7
    move-exception v5

    .line 340
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "open theme asset from package ctx failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    :try_start_9
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 344
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 345
    new-instance v0, Ljava/util/zip/ZipFile;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 346
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/WatermarkHook;->readZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object p0

    .line 347
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 348
    if-eqz p0, :cond_5

    array-length p1, p0

    if-lez p1, :cond_5

    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-direct {p1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    return-object p1

    .line 351
    :cond_5
    goto :goto_5

    .line 349
    :catchall_8
    move-exception p0

    .line 350
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "open theme asset from appInfo failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    :cond_6
    :goto_5
    return-object v2
.end method

.method private static poolMap()Ljava/util/Map;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "**>;"
        }
    .end annotation

    .line 602
    const-string v0, "VivoCamUnlock"

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sPool:Ljava/util/Map;

    .line 603
    if-eqz v1, :cond_0

    return-object v1

    .line 604
    :cond_0
    sget-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sPoolFailed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_6

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 606
    :cond_1
    const/4 v1, 0x1

    :try_start_0
    const-string v3, "om.j"

    sget-object v4, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v3, v1, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 607
    nop

    .line 609
    :try_start_1
    const-string v4, "c"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 617
    goto :goto_1

    .line 610
    :catch_0
    move-exception v4

    .line 611
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    .line 612
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_2

    const-class v7, Ljava/util/Map;

    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 613
    nop

    .line 614
    move-object v3, v6

    goto :goto_1

    .line 611
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    move-object v3, v2

    .line 618
    :goto_1
    if-nez v3, :cond_4

    .line 619
    sput-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sPoolFailed:Z

    .line 620
    const-string v3, "watermark pool field c not found"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    return-object v2

    .line 623
    :cond_4
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 624
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 625
    instance-of v4, v3, Ljava/util/Map;

    if-eqz v4, :cond_5

    .line 626
    check-cast v3, Ljava/util/Map;

    .line 627
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 628
    sput-object v3, Lcom/vivo/camera/unlock/WatermarkHook;->sPool:Ljava/util/Map;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 629
    return-object v3

    .line 635
    :cond_5
    goto :goto_2

    .line 632
    :catchall_0
    move-exception v3

    .line 633
    sput-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sPoolFailed:Z

    .line 634
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "watermark pool unavailable: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    :goto_2
    return-object v2

    .line 604
    :cond_6
    :goto_3
    return-object v2
.end method

.method private static readZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B
    .locals 4

    .line 297
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    .line 298
    if-nez p1, :cond_0

    return-object v0

    .line 299
    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 300
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 301
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 303
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 304
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 305
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 306
    :catchall_0
    move-exception p0

    .line 307
    return-object v0
.end method

.method public static setModulePath(Ljava/lang/String;)V
    .locals 1

    .line 171
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    .line 172
    :cond_0
    return-void
.end method

.method private static themeFrameHeight(II)I
    .locals 0

    .line 233
    packed-switch p0, :pswitch_data_0

    .line 240
    int-to-float p0, p1

    const p1, 0x3fcbc6a8    # 1.592f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 239
    :pswitch_0
    int-to-float p0, p1

    const p1, 0x3f3c28f6    # 0.735f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 238
    :pswitch_1
    int-to-float p0, p1

    const p1, 0x3f7ef9db    # 0.996f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 237
    :pswitch_2
    int-to-float p0, p1

    const p1, 0x3f553f7d    # 0.833f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 236
    :pswitch_3
    int-to-float p0, p1

    const p1, 0x3fa6a7f0    # 1.302f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 235
    :pswitch_4
    int-to-float p0, p1

    const p1, 0x40174bc7    # 2.364f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 234
    :pswitch_5
    int-to-float p0, p1

    const p1, 0x3ffd2f1b    # 1.978f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static themeSentinelFor(Ljava/lang/String;)I
    .locals 2

    .line 269
    const-string v0, "R.drawable."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 270
    :cond_0
    const-string v0, "R.drawable.watermark_ppmt_banner_image_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_banner_fallthrough

    goto :cond_3

    :cond_banner_fallthrough
    const-string v0, "R.drawable.watermark_sanrio_big_image_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 271
    const-string v0, "R.drawable.watermark_ppmt_big_image_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 272
    const-string v0, "R.drawable.wm_polaroid_sanrio_bg_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 273
    const-string v0, "R.drawable.wm_polaroid_ppmt_bg_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 274
    :goto_1
    if-nez v0, :cond_3

    return v1

    .line 275
    :cond_3
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeStyle(Ljava/lang/String;)I

    move-result v0

    .line 276
    if-gez v0, :cond_4

    return v1

    .line 277
    :cond_4
    shl-int/lit8 v0, v0, 0x4

    const/high16 v1, 0x7e000000

    or-int/2addr v0, v1

    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeVariant(Ljava/lang/String;)I

    move-result p0

    and-int/lit8 p0, p0, 0xf

    or-int/2addr p0, v0

    return p0
.end method

.method private static themeSentinelForPath(Ljava/lang/String;)I
    .locals 3

    .line 281
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 282
    :cond_0
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 283
    if-ltz v1, :cond_1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 284
    :cond_1
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 285
    if-lez v1, :cond_2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 286
    :cond_2
    const-string v2, "watermark_ppmt_banner_image_"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_banner_path_fallthrough

    goto :cond_4

    :cond_banner_path_fallthrough
    const-string v1, "watermark_sanrio_big_image_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 287
    const-string v1, "watermark_ppmt_big_image_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 288
    const-string v1, "wm_polaroid_sanrio_bg_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 289
    const-string v1, "wm_polaroid_ppmt_bg_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 292
    :cond_3
    return v0

    .line 290
    :cond_4
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "R.drawable."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelFor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static themeSize(I)[I
    .locals 1

    .line 220
    const/16 v0, 0x438

    packed-switch p0, :pswitch_data_0

    .line 227
    const/16 p0, 0x708

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 226
    :pswitch_0
    const/16 p0, 0x960

    const/16 v0, 0x7d0

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    .line 225
    :pswitch_1
    const/16 p0, 0x5a0

    const/16 v0, 0x640

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    .line 224
    :pswitch_2
    const/16 p0, 0x780

    const/16 v0, 0x6d6

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    .line 223
    :pswitch_3
    const/16 p0, 0x5dc

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 222
    :pswitch_4
    const/16 p0, 0xa8c

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 221
    :pswitch_5
    const/16 p0, 0x8ca

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static themeStyle(Ljava/lang/String;)I
    .locals 1

    .line 180
    const-string v0, "hello_kitty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "hello_kity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 181
    :cond_0
    const-string v0, "melody"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x2

    return p0

    .line 182
    :cond_1
    const-string v0, "kuromi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x3

    return p0

    .line 183
    :cond_2
    const-string v0, "big_eared_dog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "cinanmoroll"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    .line 184
    :cond_3
    const-string v0, "pudding_dog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "ponpon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 185
    :cond_4
    const-string v0, "family"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "_all"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "sanrio_bg_all"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 187
    :cond_5
    const-string v0, "wonderworld"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p0, 0x6

    return p0

    .line 188
    :cond_6
    const-string v0, "clouds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p0, 0x7

    return p0

    .line 189
    :cond_7
    const-string v0, "sandcastles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 p0, 0x8

    return p0

    .line 190
    :cond_8
    const-string v0, "night"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_9

    const/16 p0, 0x9

    return p0

    .line 191
    :cond_9
    const/4 p0, -0x1

    return p0

    .line 185
    :cond_a
    :goto_0
    const/4 p0, 0x0

    return p0

    .line 184
    :cond_b
    :goto_1
    const/4 p0, 0x5

    return p0

    .line 183
    :cond_c
    :goto_2
    const/4 p0, 0x4

    return p0

    .line 180
    :cond_d
    :goto_3
    const/4 p0, 0x1

    return p0
.end method

.method private static themeVariant(Ljava/lang/String;)I
    .locals 6

    .line 195
    nop

    .line 196
    nop

    .line 197
    const-string v0, "1_1"

    const-string v1, "movie"

    const-string v2, "full_screen"

    const-string v3, "16_9"

    const-string v4, "4_3"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 198
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_1

    .line 199
    aget-object v4, v0, v2

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 200
    if-ltz v4, :cond_0

    .line 201
    nop

    .line 202
    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v4, v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 203
    goto :goto_1

    .line 198
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    .line 206
    :goto_1
    const-string v0, "_h"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    .line 207
    const/4 v0, 0x2

    if-nez v2, :cond_3

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move v3, v0

    :goto_2
    return v3

    .line 208
    :cond_3
    const/4 v4, 0x4

    const/4 v5, 0x1

    if-ne v2, v5, :cond_5

    if-eqz p0, :cond_4

    goto :goto_3

    :cond_4
    move v4, v5

    :goto_3
    return v4

    .line 209
    :cond_5
    if-ne v2, v0, :cond_7

    if-eqz p0, :cond_6

    move v1, v3

    :cond_6
    return v1

    .line 210
    :cond_7
    const/4 p0, 0x3

    if-ne v2, p0, :cond_8

    return p0

    .line 211
    :cond_8
    if-ne v2, v4, :cond_9

    const/4 p0, 0x6

    return p0

    .line 212
    :cond_9
    return v1
.end method
