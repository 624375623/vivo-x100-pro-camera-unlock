.class public final Lcom/vivo/camera/unlock/WatermarkHook;
.super Ljava/lang/Object;
.source "WatermarkHook.java"


# static fields
.field private static final BRAND:Ljava/lang/String; = "vivo"

.field private static final TAG:Ljava/lang/String; = "VivoCamUnlock"

.field private static final THEME_ASSETS:[Ljava/lang/String;

.field private static sCl:Ljava/lang/ClassLoader;

.field private static sClone:Ljava/lang/reflect/Method;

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
    .registers 3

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
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "watermark_sanrio_item_image_family.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "watermark_sanrio_item_image_hello_kitty.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "watermark_sanrio_item_image_melody.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "watermark_sanrio_item_image_kuromi.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "watermark_sanrio_item_image_big_eared_dog.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "watermark_sanrio_item_image_pudding_dog.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "watermark_ppmt_item_image_wonderworld.webp"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "watermark_ppmt_item_image_clouds.webp"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "watermark_ppmt_item_image_sandcastles.webp"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "watermark_ppmt_item_image_night.webp"

    aput-object v2, v0, v1

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->THEME_ASSETS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .registers 1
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
    .registers 1

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->mergeWithPool([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)I
    .registers 1

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelFor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300()Z
    .registers 1

    .line 20
    sget-boolean v0, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z

    return v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 20
    sput-boolean p0, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z

    return p0
.end method

.method static synthetic access$400(Landroid/content/Context;)I
    .registers 1

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->fallbackDrawable(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(I)Z
    .registers 1

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->isThemeId(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/content/Context;I)[B
    .registers 2

    .line 20
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/WatermarkHook;->buildThemeBytes(Landroid/content/Context;I)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(I)[I
    .registers 1

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSize(I)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/String;)I
    .registers 1

    .line 20
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelForPath(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static buildThemeBytes(Landroid/content/Context;I)[B
    .registers 32

    .line 357
    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    monitor-enter v1

    .line 358
    :try_start_3
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 359
    if-eqz v0, :cond_13

    monitor-exit v1

    return-object v0

    .line 360
    :cond_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_2b3

    .line 361
    shr-int/lit8 v0, p1, 0x4

    and-int/lit8 v0, v0, 0xf

    .line 362
    and-int/lit8 v1, p1, 0xf

    .line 363
    const/4 v2, 0x0

    if-ltz v0, :cond_2b1

    sget-object v3, Lcom/vivo/camera/unlock/WatermarkHook;->THEME_ASSETS:[Ljava/lang/String;

    array-length v3, v3

    if-lt v0, v3, :cond_24

    goto/16 :goto_2b1

    .line 364
    :cond_24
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
    :try_start_2f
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
    :try_end_4c
    .catchall {:try_start_2f .. :try_end_4c} :catchall_283

    .line 369
    if-nez v7, :cond_82

    .line 370
    :try_start_4e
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
    :try_end_76
    .catchall {:try_start_4e .. :try_end_76} :catchall_7f

    .line 371
    nop

    .line 451
    if-eqz v7, :cond_7e

    :try_start_79
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_7d

    goto :goto_7e

    :catchall_7d
    move-exception v0

    .line 371
    :cond_7e
    :goto_7e
    return-object v2

    .line 447
    :catchall_7f
    move-exception v0

    goto/16 :goto_285

    .line 373
    :cond_82
    :try_start_82
    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_27f

    .line 374
    if-nez v8, :cond_90

    .line 451
    if-eqz v7, :cond_8f

    :try_start_8a
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    goto :goto_8f

    :catchall_8e
    move-exception v0

    .line 374
    :cond_8f
    :goto_8f
    return-object v2

    .line 375
    :cond_90
    :try_start_90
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
    if-le v5, v3, :cond_a7

    move v11, v6

    goto :goto_a8

    :cond_a7
    move v11, v4

    .line 379
    :goto_a8
    if-eq v5, v3, :cond_b0

    const/4 v12, 0x3

    if-ne v1, v12, :cond_ae

    goto :goto_b0

    :cond_ae
    move v12, v4

    goto :goto_b1

    :cond_b0
    :goto_b0
    move v12, v6

    .line 380
    :goto_b1
    int-to-float v14, v5

    const/high16 v13, 0x40400000    # 3.0f

    div-float v13, v14, v13

    if-nez v11, :cond_be

    if-eqz v12, :cond_bb

    goto :goto_be

    :cond_bb
    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_c1

    :cond_be
    :goto_be
    const v11, 0x3f333333    # 0.7f

    :goto_c1
    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 381
    mul-int/lit8 v12, v3, 0x2

    div-int/lit8 v13, v12, 0x5
    :try_end_ca
    .catchall {:try_start_90 .. :try_end_ca} :catchall_27f

    if-le v11, v13, :cond_ce

    :try_start_cc
    div-int/lit8 v11, v12, 0x5
    :try_end_ce
    .catchall {:try_start_cc .. :try_end_ce} :catchall_7f

    .line 382
    :cond_ce
    :try_start_ce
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

    :goto_e7
    if-ge v2, v4, :cond_136

    .line 388
    const/4 v12, 0x0

    :goto_ea
    if-ge v12, v0, :cond_128

    .line 389
    invoke-virtual {v8, v12, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6
    :try_end_f0
    .catchall {:try_start_ce .. :try_end_f0} :catchall_27f

    .line 390
    move/from16 v16, v4

    ushr-int/lit8 v4, v6, 0x18

    and-int/lit16 v4, v4, 0xff

    .line 391
    move/from16 v27, v14

    const/16 v14, 0x80

    if-ge v4, v14, :cond_101

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    goto :goto_11c

    .line 392
    :cond_101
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
    :goto_11c
    add-int/lit8 v12, v12, 0x4

    move/from16 v4, v16

    move/from16 v14, v27

    move-object/from16 v7, v28

    move-object/from16 v8, v29

    const/4 v6, 0x1

    goto :goto_ea

    .line 387
    :cond_128
    move/from16 v16, v4

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    move/from16 v27, v14

    add-int/lit8 v2, v2, 0x2

    const/4 v6, 0x1

    const/16 v12, 0x8

    goto :goto_e7

    .line 398
    :cond_136
    move-object/from16 v28, v7

    move-object/from16 v29, v8

    move/from16 v27, v14

    cmp-long v2, v19, v17

    if-lez v2, :cond_149

    :try_start_140
    div-long v6, v21, v19

    long-to-int v4, v6

    goto :goto_14b

    .line 447
    :catchall_144
    move-exception v0

    move-object/from16 v7, v28

    goto/16 :goto_285

    .line 398
    :cond_149
    const/16 v4, 0xf4

    .line 399
    :goto_14b
    if-lez v2, :cond_151

    div-long v6, v23, v19

    long-to-int v6, v6

    goto :goto_153

    :cond_151
    const/16 v6, 0xc8

    .line 400
    :goto_153
    if-lez v2, :cond_159

    div-long v7, v25, v19

    long-to-int v2, v7

    goto :goto_15b

    :cond_159
    const/16 v2, 0xd2

    .line 401
    :goto_15b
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
    :try_end_1c6
    .catchall {:try_start_140 .. :try_end_1c6} :catchall_144

    .line 418
    :try_start_1c6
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

    if-eqz v4, :cond_1ed

    .line 420
    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 421
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1ed

    const-string v0, "X100 Pro"

    .line 423
    :cond_1ed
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

    if-gez v5, :cond_23b

    move v3, v1

    .line 434
    :cond_23b
    int-to-float v1, v7

    sub-float/2addr v1, v14

    cmpl-float v5, v3, v1

    if-lez v5, :cond_242

    move v3, v1

    .line 435
    :cond_242
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v2, v1

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v14, v2

    add-float/2addr v3, v14

    invoke-virtual {v8, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_24e
    .catchall {:try_start_1c6 .. :try_end_24e} :catchall_24f

    .line 437
    goto :goto_250

    .line 436
    :catchall_24f
    move-exception v0

    .line 438
    :goto_250
    :try_start_250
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
    :try_end_269
    .catchall {:try_start_250 .. :try_end_269} :catchall_144

    .line 444
    :try_start_269
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sThemeCache:Ljava/util/HashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    monitor-exit v2
    :try_end_273
    .catchall {:try_start_269 .. :try_end_273} :catchall_27c

    .line 446
    nop

    .line 451
    if-eqz v28, :cond_27b

    :try_start_276
    invoke-virtual/range {v28 .. v28}, Ljava/io/InputStream;->close()V
    :try_end_279
    .catchall {:try_start_276 .. :try_end_279} :catchall_27a

    goto :goto_27b

    :catchall_27a
    move-exception v0

    .line 446
    :cond_27b
    :goto_27b
    return-object v1

    .line 445
    :catchall_27c
    move-exception v0

    :try_start_27d
    monitor-exit v2
    :try_end_27e
    .catchall {:try_start_27d .. :try_end_27e} :catchall_27c

    :try_start_27e
    throw v0
    :try_end_27f
    .catchall {:try_start_27e .. :try_end_27f} :catchall_144

    .line 447
    :catchall_27f
    move-exception v0

    move-object/from16 v28, v7

    goto :goto_285

    :catchall_283
    move-exception v0

    const/4 v7, 0x0

    .line 448
    :goto_285
    :try_start_285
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
    :try_end_29d
    .catchall {:try_start_285 .. :try_end_29d} :catchall_2a7

    .line 449
    nop

    .line 451
    if-eqz v7, :cond_2a5

    :try_start_2a0
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_2a3
    .catchall {:try_start_2a0 .. :try_end_2a3} :catchall_2a4

    goto :goto_2a5

    :catchall_2a4
    move-exception v0

    .line 449
    :cond_2a5
    :goto_2a5
    const/4 v1, 0x0

    return-object v1

    .line 451
    :catchall_2a7
    move-exception v0

    move-object v1, v0

    if-eqz v7, :cond_2b0

    :try_start_2ab
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_2ae
    .catchall {:try_start_2ab .. :try_end_2ae} :catchall_2af

    goto :goto_2b0

    :catchall_2af
    move-exception v0

    .line 452
    :cond_2b0
    :goto_2b0
    throw v1

    .line 363
    :cond_2b1
    :goto_2b1
    const/4 v1, 0x0

    return-object v1

    .line 360
    :catchall_2b3
    move-exception v0

    :try_start_2b4
    monitor-exit v1
    :try_end_2b5
    .catchall {:try_start_2b4 .. :try_end_2b5} :catchall_2b3

    throw v0
.end method

.method private static deviceModelForFrame()Ljava/lang/String;
    .registers 8

    .line 249
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    return-object v0

    .line 250
    :cond_f
    const-string v0, ""

    .line 252
    :try_start_11
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 253
    const-string v2, "get"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 254
    const/4 v2, 0x4

    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "ro.vivo.market.name"

    aput-object v5, v4, v6

    const-string v5, "ro.product.marketname"

    aput-object v5, v4, v3

    const-string v3, "ro.vivo.product.model"

    const/4 v5, 0x2

    aput-object v3, v4, v5

    const-string v3, "ro.product.model"

    const/4 v5, 0x3

    aput-object v3, v4, v5

    .line 255
    nop

    :goto_3b
    if-ge v6, v2, :cond_86

    aget-object v3, v4, v6

    .line 256
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 257
    instance-of v5, v3, Ljava/lang/String;

    if-eqz v5, :cond_83

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_83

    .line 258
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 259
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v7, "vivo"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_80

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v7, "x100"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_78

    goto :goto_80

    .line 263
    :cond_78
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_7c
    .catchall {:try_start_11 .. :try_end_7c} :catchall_87

    if-eqz v5, :cond_83

    move-object v0, v3

    goto :goto_83

    .line 260
    :cond_80
    :goto_80
    nop

    .line 261
    move-object v0, v3

    goto :goto_86

    .line 255
    :cond_83
    :goto_83
    add-int/lit8 v6, v6, 0x1

    goto :goto_3b

    .line 267
    :cond_86
    :goto_86
    goto :goto_88

    .line 266
    :catchall_87
    move-exception v1

    .line 268
    :goto_88
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_97

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-nez v0, :cond_95

    const-string v0, "X100 Pro"

    goto :goto_97

    :cond_95
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 269
    :cond_97
    :goto_97
    return-object v0
.end method

.method private static enrichCoreMap(Ljava/lang/Object;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 675
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->poolMap()Ljava/util/Map;

    move-result-object v0

    .line 676
    if-eqz v0, :cond_107

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_107

    .line 677
    :cond_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "coreMap"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 678
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 679
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 680
    instance-of v1, p0, Ljava/util/Map;

    if-nez v1, :cond_25

    return-void

    .line 681
    :cond_25
    check-cast p0, Ljava/util/Map;

    .line 682
    nop

    .line 683
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    .line 684
    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_54

    .line 685
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 686
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    .line 687
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_4e

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/vivo/camera/unlock/WatermarkHook;->isSafe(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_53

    .line 688
    :cond_4e
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 689
    add-int/lit8 v4, v4, 0x1

    .line 691
    :cond_53
    goto :goto_32

    .line 692
    :cond_54
    nop

    .line 693
    nop

    .line 694
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v3

    move v5, v1

    :cond_60
    :goto_60
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 695
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    .line 696
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    .line 697
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_60

    if-eqz v6, :cond_60

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/vivo/camera/unlock/WatermarkHook;->isSafe(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_83

    goto :goto_60

    .line 698
    :cond_83
    nop

    .line 699
    invoke-static {v6}, Lcom/vivo/camera/unlock/WatermarkHook;->initTemplateMethods(Ljava/lang/Object;)V

    .line 700
    invoke-interface {p0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 701
    if-nez v8, :cond_b4

    .line 702
    sget-object v8, Lcom/vivo/camera/unlock/WatermarkHook;->sClone:Ljava/lang/reflect/Method;

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v8, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 703
    if-nez v6, :cond_98

    goto :goto_60

    .line 704
    :cond_98
    sget-object v8, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    sget-object v8, Lcom/vivo/camera/unlock/WatermarkHook;->sSetSelected:Ljava/lang/reflect/Method;

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 706
    invoke-interface {p0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 707
    add-int/lit8 v1, v1, 0x1

    .line 708
    goto :goto_c1

    .line 709
    :cond_b4
    sget-object v6, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 710
    add-int/lit8 v5, v5, 0x1

    .line 712
    :goto_c1
    goto :goto_60

    .line 713
    :cond_c2
    sget-boolean v0, Lcom/vivo/camera/unlock/WatermarkHook;->sInjectLogged:Z

    if-eqz v0, :cond_ca

    if-gtz v1, :cond_ca

    if-lez v4, :cond_106

    .line 714
    :cond_ca
    sput-boolean v2, Lcom/vivo/camera/unlock/WatermarkHook;->sInjectLogged:Z

    .line 715
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "watermark coreMap added="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " removed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " shown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 716
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 715
    const-string v0, "VivoCamUnlock"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 718
    :cond_106
    return-void

    .line 676
    :cond_107
    :goto_107
    return-void
.end method

.method private static fallbackDrawable(Landroid/content/Context;)I
    .registers 6

    .line 456
    const-string v0, "drawable"

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 457
    :cond_6
    sget v1, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackDrawableId:I

    .line 458
    if-eqz v1, :cond_b

    return v1

    .line 460
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "wm_texture_matrial_gold"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 461
    if-nez v1, :cond_2a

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
    :cond_2a
    if-eqz v1, :cond_2e

    sput v1, Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackDrawableId:I
    :try_end_2e
    .catchall {:try_start_b .. :try_end_2e} :catchall_2f

    .line 466
    :cond_2e
    goto :goto_30

    .line 465
    :catchall_2f
    move-exception p0

    .line 467
    :goto_30
    return v1
.end method

.method private static hookSupportArray(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 132
    const-string v0, "."

    const-string v1, "VivoCamUnlock"

    const/4 v2, 0x0

    :try_start_5
    invoke-static {p1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 133
    nop

    .line 134
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v3, p0

    move v4, v2

    :goto_10
    if-ge v2, v3, :cond_39

    aget-object v5, p0, v2

    .line 135
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_36

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v6

    if-nez v6, :cond_36

    .line 136
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    const-class v7, [Ljava/lang/String;

    if-ne v6, v7, :cond_36

    .line 137
    new-instance v6, Lcom/vivo/camera/unlock/WatermarkHook$3;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/WatermarkHook$3;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 151
    add-int/lit8 v4, v4, 0x1

    .line 134
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 154
    :cond_39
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
    :try_end_61
    .catchall {:try_start_5 .. :try_end_61} :catchall_62

    .line 157
    goto :goto_8b

    .line 155
    :catchall_62
    move-exception p0

    .line 156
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

    .line 158
    :goto_8b
    return-void
.end method

.method private static initTemplateMethods(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 666
    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sClone:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetSelected:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_d

    return-void

    .line 667
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 668
    const-string v0, "clone"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/WatermarkHook;->sClone:Ljava/lang/reflect/Method;

    .line 669
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v1

    const-string v3, "setShow"

    invoke-virtual {p0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/vivo/camera/unlock/WatermarkHook;->sSetShow:Ljava/lang/reflect/Method;

    .line 670
    new-array v0, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-string v1, "setSelected"

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sSetSelected:Ljava/lang/reflect/Method;

    .line 671
    return-void
.end method

.method public static declared-synchronized install(Ljava/lang/ClassLoader;ZLjava/lang/String;)V
    .registers 5

    const-class v0, Lcom/vivo/camera/unlock/WatermarkHook;

    monitor-enter v0

    .line 64
    :try_start_3
    sget-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sInstalled:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_57

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 65
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sInstalled:Z

    .line 66
    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    .line 67
    sput-boolean p1, Lcom/vivo/camera/unlock/WatermarkHook;->sEnabled:Z

    .line 68
    if-nez p2, :cond_15

    const-string p1, ""

    goto :goto_19

    :cond_15
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_19
    sput-object p1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    .line 69
    const-string p1, "VivoCamUnlock"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark hook install: all="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sEnabled:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " model="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    sget-boolean p1, Lcom/vivo/camera/unlock/WatermarkHook;->sEnabled:Z

    if-eqz p1, :cond_48

    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->installUnlock(Ljava/lang/ClassLoader;)V

    .line 72
    :cond_48
    sget-object p1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_55

    sget-object p1, Lcom/vivo/camera/unlock/WatermarkHook;->sModel:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/WatermarkHook;->installModel(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_a .. :try_end_55} :catchall_57

    .line 73
    :cond_55
    monitor-exit v0

    return-void

    .line 63
    :catchall_57
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static installMissingResourceFallback(Ljava/lang/ClassLoader;)V
    .registers 12

    .line 472
    const-string v0, "getImageDimensions"

    const-string v1, "getFileContent"

    const-string v2, "VivoCamUnlock"

    :try_start_6
    const-string v3, "com.android.camera.utils.watermark.WatermarkUtils"

    const/4 v4, 0x0

    invoke-static {v3, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 473
    const-string v5, "getResourceId"

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v4

    const-class v8, Ljava/lang/String;

    const/4 v9, 0x1

    aput-object v8, v7, v9

    invoke-virtual {v3, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 474
    new-instance v7, Lcom/vivo/camera/unlock/WatermarkHook$4;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/WatermarkHook$4;-><init>()V

    invoke-static {v5, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 507
    const-string v5, "com.android.camera.utils.Utils"

    invoke-static {v5, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 508
    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v4

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v9

    invoke-virtual {v5, v1, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 509
    new-instance v8, Lcom/vivo/camera/unlock/WatermarkHook$5;

    invoke-direct {v8}, Lcom/vivo/camera/unlock/WatermarkHook$5;-><init>()V

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 522
    const-string v7, "com.android.camera.utils.BitmapUtil"

    invoke-static {v7, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 523
    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v4

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v9

    invoke-virtual {p0, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 524
    new-instance v8, Lcom/vivo/camera/unlock/WatermarkHook$6;

    invoke-direct {v8}, Lcom/vivo/camera/unlock/WatermarkHook$6;-><init>()V

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 542
    const-string v7, "getWmSanrioFilePath"

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Class;

    const-class v10, Landroid/content/Context;

    aput-object v10, v8, v4

    const-class v10, Ljava/lang/String;

    aput-object v10, v8, v9

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v8, v6

    invoke-virtual {v3, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 543
    new-instance v7, Lcom/vivo/camera/unlock/WatermarkHook$7;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/WatermarkHook$7;-><init>()V

    invoke-static {v3, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 569
    new-array v3, v6, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v3, v4

    const-class v7, Ljava/lang/String;

    aput-object v7, v3, v9

    invoke-virtual {v5, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 570
    new-instance v3, Lcom/vivo/camera/unlock/WatermarkHook$8;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/WatermarkHook$8;-><init>()V

    invoke-static {v1, v3}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 582
    new-array v1, v6, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v1, v4

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v9

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 583
    new-instance v0, Lcom/vivo/camera/unlock/WatermarkHook$9;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/WatermarkHook$9;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 595
    const-string p0, "watermark missing-resource fallback installed"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ad
    .catchall {:try_start_6 .. :try_end_ad} :catchall_ae

    .line 598
    goto :goto_c5

    .line 596
    :catchall_ae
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
    :goto_c5
    return-void
.end method

.method private static installModel(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .registers 14

    .line 726
    const-string v0, "VivoCamUnlock"

    :try_start_2
    const-string v1, "com.android.camera.utils.watermark.WatermarkUtils"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 727
    const-string v3, "com.android.camera.utils.watermark.WMLogo"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 728
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    invoke-virtual {p0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    .line 729
    const-string v4, "title"

    invoke-virtual {p0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v10

    .line 730
    const-string v4, "product"

    invoke-virtual {p0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    .line 731
    invoke-virtual {v10, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 732
    invoke-virtual {v11, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 733
    invoke-static {p1}, Lcom/vivo/camera/unlock/WatermarkHook;->isBranded(Ljava/lang/String;)Z

    move-result v9

    .line 734
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v4, 0x10

    if-lt p0, v4, :cond_3f

    const/16 p0, 0xf

    invoke-virtual {p1, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_40

    :cond_3f
    move-object p0, p1

    .line 736
    :goto_40
    const-string v4, "generateLogoText"

    new-array v5, v3, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 737
    new-instance v5, Lcom/vivo/camera/unlock/WatermarkHook$10;

    move-object v6, v5

    move-object v8, p1

    invoke-direct/range {v6 .. v11}, Lcom/vivo/camera/unlock/WatermarkHook$10;-><init>(Ljava/lang/reflect/Constructor;Ljava/lang/String;ZLjava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    invoke-static {v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 752
    const-string v4, "getLogoLimitName"

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 753
    new-instance v2, Lcom/vivo/camera/unlock/WatermarkHook$11;

    invoke-direct {v2, p0}, Lcom/vivo/camera/unlock/WatermarkHook$11;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 759
    sget-boolean p0, Lcom/vivo/camera/unlock/WatermarkHook;->sModelLogged:Z

    if-nez p0, :cond_82

    .line 760
    sput-boolean v3, Lcom/vivo/camera/unlock/WatermarkHook;->sModelLogged:Z

    .line 761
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
    :try_end_82
    .catchall {:try_start_2 .. :try_end_82} :catchall_83

    .line 765
    :cond_82
    goto :goto_9a

    .line 763
    :catchall_83
    move-exception p0

    .line 764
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

    .line 766
    :goto_9a
    return-void
.end method

.method private static installSanrioClickBypass(Ljava/lang/ClassLoader;)V
    .registers 6

    .line 115
    const-string v0, "VivoCamUnlock"

    :try_start_2
    const-string v1, "yk.l"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 116
    const-string v1, "beforeOnItemClick"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v2

    invoke-virtual {p0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 117
    new-instance v1, Lcom/vivo/camera/unlock/WatermarkHook$2;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/WatermarkHook$2;-><init>()V

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 124
    const-string p0, "sanrio click bypass installed"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_24

    .line 127
    goto :goto_3b

    .line 125
    :catchall_24
    move-exception p0

    .line 126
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

    .line 128
    :goto_3b
    return-void
.end method

.method private static installUnlock(Ljava/lang/ClassLoader;)V
    .registers 10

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

    .line 81
    :try_start_16
    const-string v1, "com.android.camera.featureconfig.configuration.watermark.WatermarkJSON"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 82
    nop

    .line 83
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p0

    array-length v1, p0

    move v3, v2

    move v4, v3

    :goto_25
    if-ge v3, v1, :cond_44

    aget-object v5, p0, v3

    .line 84
    invoke-virtual {v5}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 85
    array-length v7, v6

    const/4 v8, 0x1

    if-ne v7, v8, :cond_41

    aget-object v6, v6, v2

    const-class v7, Ljava/lang/String;

    if-ne v6, v7, :cond_41

    .line 86
    new-instance v6, Lcom/vivo/camera/unlock/WatermarkHook$1;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/WatermarkHook$1;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 97
    add-int/lit8 v4, v4, 0x1

    .line 83
    :cond_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 100
    :cond_44
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark JSON constructors hooked: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catchall {:try_start_16 .. :try_end_5a} :catchall_5b

    .line 103
    goto :goto_72

    .line 101
    :catchall_5b
    move-exception p0

    .line 102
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

    .line 104
    :goto_72
    return-void
.end method

.method private static isBranded(Ljava/lang/String;)Z
    .registers 8

    .line 721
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
    .registers 1

    .line 640
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static isThemeId(I)Z
    .registers 2

    .line 179
    const/high16 v0, -0x1000000

    and-int/2addr p0, v0

    const/high16 v0, 0x7e000000

    if-ne p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method private static mergeWithPool([Ljava/lang/String;)[Ljava/lang/String;
    .registers 8

    .line 644
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->poolMap()Ljava/util/Map;

    move-result-object v0

    .line 645
    if-eqz v0, :cond_8a

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_8a

    .line 646
    :cond_e
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 647
    const/4 v2, 0x0

    if-eqz p0, :cond_2a

    .line 648
    array-length v3, p0

    move v4, v2

    :goto_18
    if-ge v4, v3, :cond_2a

    aget-object v5, p0, v4

    .line 649
    if-eqz v5, :cond_27

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_27

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 648
    :cond_27
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 652
    :cond_2a
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v3

    .line 653
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 654
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_4f

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/vivo/camera/unlock/WatermarkHook;->isSafe(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4f

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 655
    :cond_4f
    goto :goto_36

    .line 656
    :cond_50
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v0

    if-ne v0, v3, :cond_57

    return-object p0

    .line 657
    :cond_57
    new-array p0, v2, [Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 658
    sget-boolean v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSupportLogged:Z

    if-nez v0, :cond_89

    .line 659
    const/4 v0, 0x1

    sput-boolean v0, Lcom/vivo/camera/unlock/WatermarkHook;->sSupportLogged:Z

    .line 660
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark templates unlocked: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VivoCamUnlock"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    :cond_89
    return-object p0

    .line 645
    :cond_8a
    :goto_8a
    return-object p0
.end method

.method private static openThemeAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .registers 11

    .line 316
    const-string v0, "com.vivo.camera.unlock"

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    .line 317
    const-string v2, "assets/"

    const/4 v3, 0x0

    const-string v4, "VivoCamUnlock"

    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6b

    .line 318
    nop

    .line 320
    :try_start_12
    new-instance v5, Ljava/util/zip/ZipFile;

    invoke-direct {v5, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_44

    .line 321
    :try_start_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/vivo/camera/unlock/WatermarkHook;->readZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v1

    .line 322
    if-eqz v1, :cond_3c

    array-length v6, v1

    if-lez v6, :cond_3c

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_36
    .catchall {:try_start_17 .. :try_end_36} :catchall_42

    .line 326
    :try_start_36
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_3b

    :catchall_3a
    move-exception p0

    .line 322
    :goto_3b
    return-object v6

    .line 326
    :cond_3c
    :try_start_3c
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_6b

    :catchall_40
    move-exception v1

    .line 327
    goto :goto_6b

    .line 323
    :catchall_42
    move-exception v1

    goto :goto_46

    :catchall_44
    move-exception v1

    move-object v5, v3

    .line 324
    :goto_46
    :try_start_46
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "open theme asset from modulePath failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5c
    .catchall {:try_start_46 .. :try_end_5c} :catchall_62

    .line 326
    if-eqz v5, :cond_6b

    :try_start_5e
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_40

    goto :goto_6b

    :catchall_62
    move-exception p0

    if-eqz v5, :cond_6a

    :try_start_65
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6a

    :catchall_69
    move-exception p1

    .line 327
    :cond_6a
    :goto_6a
    throw p0

    .line 329
    :cond_6b
    :goto_6b
    if-eqz p0, :cond_fc

    .line 331
    const/4 v1, 0x0

    const/4 v5, 0x2

    :try_start_6f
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
    :goto_84
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_8e

    invoke-virtual {v6, v7, v1, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_84

    .line 337
    :cond_8e
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 338
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_9a
    .catchall {:try_start_6f .. :try_end_9a} :catchall_9b

    return-object v5

    .line 339
    :catchall_9b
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

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    :try_start_b2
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

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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
    if-eqz p0, :cond_e4

    array-length p1, p0

    if-lez p1, :cond_e4

    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-direct {p1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_e3
    .catchall {:try_start_b2 .. :try_end_e3} :catchall_e5

    return-object p1

    .line 351
    :cond_e4
    goto :goto_fc

    .line 349
    :catchall_e5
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

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    :cond_fc
    :goto_fc
    return-object v3
.end method

.method private static poolMap()Ljava/util/Map;
    .registers 9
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
    if-eqz v1, :cond_7

    return-object v1

    .line 604
    :cond_7
    sget-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sPoolFailed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_86

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    if-nez v1, :cond_12

    goto/16 :goto_86

    .line 606
    :cond_12
    const/4 v1, 0x1

    :try_start_13
    const-string v3, "mm.j"

    sget-object v4, Lcom/vivo/camera/unlock/WatermarkHook;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v3, v1, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_6c

    .line 607
    nop

    .line 609
    :try_start_1c
    const-string v4, "c"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3
    :try_end_22
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1c .. :try_end_22} :catch_23
    .catchall {:try_start_1c .. :try_end_22} :catchall_6c

    .line 617
    goto :goto_4b

    .line 610
    :catch_23
    move-exception v4

    .line 611
    :try_start_24
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_2a
    if-ge v5, v4, :cond_4a

    aget-object v6, v3, v5

    .line 612
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_47

    const-class v7, Ljava/util/Map;

    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_47

    .line 613
    nop

    .line 614
    move-object v3, v6

    goto :goto_4b

    .line 611
    :cond_47
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_4a
    move-object v3, v2

    .line 618
    :goto_4b
    if-nez v3, :cond_55

    .line 619
    sput-boolean v1, Lcom/vivo/camera/unlock/WatermarkHook;->sPoolFailed:Z

    .line 620
    const-string v3, "watermark pool field c not found"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    return-object v2

    .line 623
    :cond_55
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 624
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 625
    instance-of v4, v3, Ljava/util/Map;

    if-eqz v4, :cond_6b

    .line 626
    check-cast v3, Ljava/util/Map;

    .line 627
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6b

    .line 628
    sput-object v3, Lcom/vivo/camera/unlock/WatermarkHook;->sPool:Ljava/util/Map;
    :try_end_6a
    .catchall {:try_start_24 .. :try_end_6a} :catchall_6c

    .line 629
    return-object v3

    .line 635
    :cond_6b
    goto :goto_85

    .line 632
    :catchall_6c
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
    :goto_85
    return-object v2

    .line 604
    :cond_86
    :goto_86
    return-object v2
.end method

.method private static readZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B
    .registers 6

    .line 301
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    .line 302
    if-nez p1, :cond_8

    return-object v0

    .line 303
    :cond_8
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 304
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 305
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 307
    :goto_15
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_20

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_15

    .line 308
    :cond_20
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 309
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_28

    return-object p0

    .line 310
    :catchall_28
    move-exception p0

    .line 311
    return-object v0
.end method

.method public static setModulePath(Ljava/lang/String;)V
    .registers 2

    .line 161
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    .line 162
    :cond_a
    return-void
.end method

.method public static setModulePathFromParam(Ljava/lang/Object;)V
    .registers 4

    .line 165
    const-string v0, "VivoCamUnlock"

    if-nez p0, :cond_5

    return-void

    .line 167
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "modulePath"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 168
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 169
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_24

    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    .line 170
    check-cast p0, Ljava/lang/String;

    sput-object p0, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_25

    .line 174
    :cond_24
    goto :goto_3c

    .line 172
    :catchall_25
    move-exception p0

    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "modulePath reflect failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :goto_3c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "modulePath="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/vivo/camera/unlock/WatermarkHook;->sModulePath:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    return-void
.end method

.method private static themeFrameHeight(II)I
    .registers 2

    .line 237
    packed-switch p0, :pswitch_data_4a

    .line 244
    int-to-float p0, p1

    const p1, 0x3fcbc6a8    # 1.592f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 243
    :pswitch_d
    int-to-float p0, p1

    const p1, 0x3f3c28f6    # 0.735f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 242
    :pswitch_17
    int-to-float p0, p1

    const p1, 0x3f7ef9db    # 0.996f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 241
    :pswitch_21
    int-to-float p0, p1

    const p1, 0x3f553f7d    # 0.833f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 240
    :pswitch_2b
    int-to-float p0, p1

    const p1, 0x3fa6a7f0    # 1.302f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 239
    :pswitch_35
    int-to-float p0, p1

    const p1, 0x40174bc7    # 2.364f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 238
    :pswitch_3f
    int-to-float p0, p1

    const p1, 0x3ffd2f1b    # 1.978f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    nop

    :pswitch_data_4a
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_35
        :pswitch_2b
        :pswitch_21
        :pswitch_17
        :pswitch_d
    .end packed-switch
.end method

.method private static themeSentinelFor(Ljava/lang/String;)I
    .registers 3

    .line 273
    const-string v0, "R.drawable."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 274
    :cond_a
    const-string v0, "R.drawable.watermark_sanrio_big_image_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 275
    const-string v0, "R.drawable.watermark_ppmt_big_image_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 276
    const-string v0, "R.drawable.wm_polaroid_sanrio_bg_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 277
    const-string v0, "R.drawable.wm_polaroid_ppmt_bg_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_2d

    :cond_2b
    move v0, v1

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v0, 0x1

    .line 278
    :goto_2e
    if-nez v0, :cond_31

    return v1

    .line 279
    :cond_31
    invoke-static {p0}, Lcom/vivo/camera/unlock/WatermarkHook;->themeStyle(Ljava/lang/String;)I

    move-result v0

    .line 280
    if-gez v0, :cond_38

    return v1

    .line 281
    :cond_38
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
    .registers 3

    .line 285
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 286
    :cond_4
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 287
    if-ltz v1, :cond_12

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 288
    :cond_12
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 289
    if-lez v1, :cond_1e

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 290
    :cond_1e
    const-string v1, "watermark_sanrio_big_image_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 291
    const-string v1, "watermark_ppmt_big_image_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 292
    const-string v1, "wm_polaroid_sanrio_bg_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 293
    const-string v1, "wm_polaroid_ppmt_bg_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_40

    .line 296
    :cond_3f
    return v0

    .line 294
    :cond_40
    :goto_40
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
    .registers 2

    .line 224
    const/16 v0, 0x438

    packed-switch p0, :pswitch_data_3c

    .line 231
    const/16 p0, 0x708

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 230
    :pswitch_c
    const/16 p0, 0x960

    const/16 v0, 0x7d0

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    .line 229
    :pswitch_15
    const/16 p0, 0x5a0

    const/16 v0, 0x640

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    .line 228
    :pswitch_1e
    const/16 p0, 0x780

    const/16 v0, 0x6d6

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    .line 227
    :pswitch_27
    const/16 p0, 0x5dc

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 226
    :pswitch_2e
    const/16 p0, 0xa8c

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 225
    :pswitch_35
    const/16 p0, 0x8ca

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_35
        :pswitch_2e
        :pswitch_27
        :pswitch_1e
        :pswitch_15
        :pswitch_c
    .end packed-switch
.end method

.method private static themeStyle(Ljava/lang/String;)I
    .registers 2

    .line 184
    const-string v0, "hello_kitty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "hello_kity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_93

    .line 185
    :cond_12
    const-string v0, "melody"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 p0, 0x2

    return p0

    .line 186
    :cond_1c
    const-string v0, "kuromi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 p0, 0x3

    return p0

    .line 187
    :cond_26
    const-string v0, "big_eared_dog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_91

    const-string v0, "cinanmoroll"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_91

    .line 188
    :cond_37
    const-string v0, "pudding_dog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8f

    const-string v0, "ponpon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_48

    goto :goto_8f

    .line 189
    :cond_48
    const-string v0, "family"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8d

    const-string v0, "_all"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8d

    const-string v0, "sanrio_bg_all"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_61

    goto :goto_8d

    .line 191
    :cond_61
    const-string v0, "wonderworld"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6b

    const/4 p0, 0x6

    return p0

    .line 192
    :cond_6b
    const-string v0, "clouds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_75

    const/4 p0, 0x7

    return p0

    .line 193
    :cond_75
    const-string v0, "sandcastles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_80

    const/16 p0, 0x8

    return p0

    .line 194
    :cond_80
    const-string v0, "night"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_8b

    const/16 p0, 0x9

    return p0

    .line 195
    :cond_8b
    const/4 p0, -0x1

    return p0

    .line 189
    :cond_8d
    :goto_8d
    const/4 p0, 0x0

    return p0

    .line 188
    :cond_8f
    :goto_8f
    const/4 p0, 0x5

    return p0

    .line 187
    :cond_91
    :goto_91
    const/4 p0, 0x4

    return p0

    .line 184
    :cond_93
    :goto_93
    const/4 p0, 0x1

    return p0
.end method

.method private static themeVariant(Ljava/lang/String;)I
    .registers 10

    .line 199
    nop

    .line 200
    nop

    .line 201
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "full_screen"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "16_9"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "4_3"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "1_1"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "movie"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    .line 202
    move v2, v3

    :goto_1f
    if-ge v2, v0, :cond_39

    .line 203
    aget-object v8, v1, v2

    invoke-virtual {p0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    .line 204
    if-ltz v8, :cond_36

    .line 205
    nop

    .line 206
    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v8, v1

    invoke-virtual {p0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 207
    goto :goto_3a

    .line 202
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_39
    const/4 v2, -0x1

    .line 210
    :goto_3a
    const-string v1, "_h"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    .line 211
    if-nez v2, :cond_47

    if-eqz p0, :cond_45

    goto :goto_46

    :cond_45
    move v0, v5

    :goto_46
    return v0

    .line 212
    :cond_47
    if-ne v2, v4, :cond_4d

    if-eqz p0, :cond_4c

    move v4, v7

    :cond_4c
    return v4

    .line 213
    :cond_4d
    if-ne v2, v5, :cond_54

    if-eqz p0, :cond_52

    goto :goto_53

    :cond_52
    move v0, v3

    :goto_53
    return v0

    .line 214
    :cond_54
    if-ne v2, v6, :cond_57

    return v6

    .line 215
    :cond_57
    if-ne v2, v7, :cond_5b

    const/4 p0, 0x6

    return p0

    .line 216
    :cond_5b
    return v3
.end method
