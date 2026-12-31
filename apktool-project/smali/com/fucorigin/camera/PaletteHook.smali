.class final Lcom/fucorigin/camera/PaletteHook;
.super Ljava/lang/Object;
.source "PaletteHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;
    }
.end annotation


# static fields
.field private static final EXIF_TAGS:[Ljava/lang/String;

.field private static final FILTER_TYPE_BIT:I = 0x1b

.field private static final INIT_TIMEOUT_MS:J = 0xfa0L

.field private static final INT_FIELDS:[Ljava/lang/String;

.field private static final JPEG_QUALITY:I = 0x61

.field static final K_PALETTE:Ljava/lang/String; = "palette"

.field private static final LOCK:Ljava/lang/Object;

.field private static final LUT_ARRAY_FIELDS:[Ljava/lang/String;

.field private static final NODE_LUT:Ljava/lang/String; = "VICameraLUTNode"

.field private static final PALETTE_MODULES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final RENDER_TIMEOUT_MS:J = 0xdacL

.field private static sBitmapInputCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sBitmapOutputCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sCallbackHooked:Z

.field private static sClassLoader:Ljava/lang/ClassLoader;

.field private static volatile sConfigError:Ljava/lang/String;

.field private static volatile sConfigLatch:Ljava/util/concurrent/CountDownLatch;

.field private static volatile sConfigResultSession:Ljava/lang/Object;

.field private static volatile sContext:Landroid/content/Context;

.field private static sContextParamCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sContextParamTypeCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sFactoryCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sInputFormatCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sInputParamCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sLastSnapLog:Ljava/lang/String;

.field private static sLifecycleCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sOutputFormatCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sOutputParamCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sRenderController:Ljava/lang/Object;

.field private static volatile sRendering:Z

.field private static sSession:Ljava/lang/Object;

.field private static sSessionKey:Ljava/lang/String;

.field private static sSessionParamsCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sSnapshot:Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

.field private static sStateCbOwnerCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 32

    .line 60
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "photo"

    const-string v2, "advanced"

    const-string v3, "humanities"

    const-string v4, "scenery"

    const-string v5, "motion_deblur"

    const-string v6, "portrait"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->PALETTE_MODULES:Ljava/util/Set;

    .line 63
    const-string v2, "bitContrastIntensity"

    const-string v3, "bitDarkCornerIntensity"

    const-string v4, "bitFilmGrainIntensity"

    const-string v5, "bitHalationIntensity"

    const-string v6, "bitSoftGlowIntensity"

    const-string v7, "bitSoftGlowUseCustomAlpha"

    const-string v8, "bitSoftGlowAlpha1"

    const-string v9, "bitSoftGlowAlpha2"

    const-string v10, "bitHighlightsIntensity"

    const-string v11, "bitShadowsIntensity"

    const-string v12, "bitVibranceIntensity"

    const-string v13, "bitCoolToneIntensity"

    const-string v14, "bitWarmToneIntensity"

    filled-new-array/range {v2 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->INT_FIELDS:[Ljava/lang/String;

    .line 70
    const-string v1, "bitHighlightsLutPath"

    const-string v2, "bitShadowsLutPath"

    const-string v3, "bitVibranceLutPath"

    const-string v4, "bitCoolToneLutPath"

    const-string v5, "bitWarmToneLutPath"

    const-string v6, "bitFilmGrainLutPath"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->LUT_ARRAY_FIELDS:[Ljava/lang/String;

    .line 74
    const-string v1, "Orientation"

    const-string v2, "DateTime"

    const-string v3, "DateTimeOriginal"

    const-string v4, "DateTimeDigitized"

    const-string v5, "SubSecTime"

    const-string v6, "SubSecTimeOriginal"

    const-string v7, "SubSecTimeDigitized"

    const-string v8, "Make"

    const-string v9, "Model"

    const-string v10, "Software"

    const-string v11, "ExposureTime"

    const-string v12, "FNumber"

    const-string v13, "ISOSpeedRatings"

    const-string v14, "ExposureProgram"

    const-string v15, "ExposureBiasValue"

    const-string v16, "MeteringMode"

    const-string v17, "Flash"

    const-string v18, "FocalLength"

    const-string v19, "FocalLengthIn35mmFilm"

    const-string v20, "WhiteBalance"

    const-string v21, "LightSource"

    const-string v22, "ColorSpace"

    const-string v23, "SceneCaptureType"

    const-string v24, "GPSLatitude"

    const-string v25, "GPSLatitudeRef"

    const-string v26, "GPSLongitude"

    const-string v27, "GPSLongitudeRef"

    const-string v28, "GPSAltitude"

    const-string v29, "GPSAltitudeRef"

    const-string v30, "GPSTimeStamp"

    const-string v31, "GPSDateStamp"

    filled-new-array/range {v1 .. v31}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->EXIF_TAGS:[Ljava/lang/String;

    .line 83
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->LOCK:Ljava/lang/Object;

    .line 88
    const/4 v0, 0x0

    sput-boolean v0, Lcom/fucorigin/camera/PaletteHook;->sCallbackHooked:Z

    .line 89
    sput-boolean v0, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    .line 111
    const/4 v0, 0x0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sSnapshot:Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

    .line 112
    const-string v0, ""

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sLastSnapLog:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/Set;
    .locals 1

    .line 50
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->PALETTE_MODULES:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$1000()Ljava/lang/Object;
    .locals 1

    .line 50
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1100()V
    .locals 0

    .line 50
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->resetSessionsLocked()V

    return-void
.end method

.method static synthetic access$1202(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 50
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sRenderController:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$200(Landroid/content/Context;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->setContext(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Object;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->captureFromBuilder(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/Object;)Z
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->isOurCallback(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$502(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 50
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sConfigResultSession:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$602(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sConfigError:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700()Ljava/util/concurrent/CountDownLatch;
    .locals 1

    .line 50
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    return-object v0
.end method

.method static synthetic access$800(Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->clearSnapshot(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->hookSave(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method private static captureFromBuilder(Ljava/lang/Object;)V
    .locals 5

    .line 396
    if-eqz p0, :cond_9

    sget-boolean v0, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 398
    :cond_0
    :try_start_0
    const-string v0, "filterType"

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x1b

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 399
    :goto_0
    if-nez v0, :cond_2

    .line 400
    const-string v3, "filterTypeList"

    invoke-static {p0, v3}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 401
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_2

    .line 402
    check-cast v3, Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 405
    :cond_2
    if-nez v0, :cond_3

    return-void

    .line 407
    :cond_3
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->INT_FIELDS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    .line 408
    move v1, v2

    :goto_1
    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->INT_FIELDS:[Ljava/lang/String;

    array-length v4, v3

    if-ge v1, v4, :cond_4

    .line 409
    aget-object v3, v3, v1

    invoke-static {p0, v3}, Lde/robv/android/xposed/XposedHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v1

    .line 408
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 411
    :cond_4
    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->LUT_ARRAY_FIELDS:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [[Ljava/lang/String;

    .line 412
    nop

    :goto_2
    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->LUT_ARRAY_FIELDS:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_6

    .line 413
    aget-object v3, v3, v2

    invoke-static {p0, v3}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 414
    instance-of v4, v3, [Ljava/lang/String;

    if-eqz v4, :cond_5

    check-cast v3, [Ljava/lang/String;

    invoke-virtual {v3}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aput-object v3, v1, v2

    .line 412
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 416
    :cond_6
    const-string v2, "bitBaseLutPath"

    invoke-static {p0, v2}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 417
    new-instance v2, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

    invoke-direct {v2, v0, v1, p0}, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;-><init>([I[[Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    invoke-virtual {v2}, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->isNeutral()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 419
    const-string p0, "neutral"

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->clearSnapshot(Ljava/lang/String;)V

    .line 420
    return-void

    .line 422
    :cond_7
    invoke-virtual {v2}, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->hasAllLuts()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 423
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sSnapshot:Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

    .line 424
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "lut "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v2}, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->summary()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 425
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sLastSnapLog:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 426
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sLastSnapLog:Ljava/lang/String;

    .line 427
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 432
    :cond_8
    goto :goto_3

    .line 430
    :catchall_0
    move-exception p0

    .line 431
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette render: capture builder err "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 433
    :goto_3
    return-void

    .line 396
    :cond_9
    :goto_4
    return-void
.end method

.method private static clearSnapshot(Ljava/lang/String;)V
    .locals 2

    .line 436
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sSnapshot:Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

    if-eqz v0, :cond_0

    .line 437
    const/4 v0, 0x0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sSnapshot:Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

    .line 438
    const-string v0, ""

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sLastSnapLog:Ljava/lang/String;

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette render: lut snapshot cleared ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 441
    :cond_0
    return-void
.end method

.method private static encodeJpegWithExif(Landroid/graphics/Bitmap;Ljava/util/Map;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[B"
        }
    .end annotation

    .line 711
    const/16 v0, 0x61

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/user/0/com.android.camera/cache"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 712
    nop

    .line 713
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v3, :cond_4

    .line 715
    :cond_0
    :try_start_1
    const-string v3, "vcp_"

    const-string v4, ".jpg"

    invoke-static {v3, v4, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 716
    :try_start_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 718
    :try_start_3
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, v4, v0, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 719
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 721
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 722
    nop

    .line 723
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v2, p1}, Lcom/fucorigin/camera/PaletteHook;->writeExif(Ljava/io/File;Ljava/util/Map;)V

    .line 724
    :cond_1
    invoke-static {v2}, Lcom/fucorigin/camera/PaletteHook;->readAll(Ljava/io/File;)[B

    move-result-object p1

    .line 725
    if-eqz p1, :cond_3

    array-length v3, p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/16 v4, 0x64

    if-le v3, v4, :cond_3

    .line 729
    if-eqz v2, :cond_2

    :try_start_5
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 725
    :cond_2
    return-object p1

    .line 729
    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4

    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_2

    .line 721
    :catchall_0
    move-exception p1

    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 722
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 726
    :catchall_1
    move-exception p1

    goto :goto_1

    :catchall_2
    move-exception p1

    move-object v2, v1

    .line 727
    :goto_1
    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "encode tmp err "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 729
    if-eqz v2, :cond_4

    :try_start_8
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    .line 733
    :cond_4
    :goto_2
    goto :goto_3

    .line 729
    :catchall_3
    move-exception p1

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 730
    :cond_5
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 732
    :catchall_4
    move-exception p1

    .line 735
    :goto_3
    :try_start_9
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/high16 v2, 0x100000

    invoke-direct {p1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 736
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, v2, v0, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 737
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    return-object p0

    .line 738
    :catchall_5
    move-exception p0

    .line 739
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "encode mem err "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 740
    return-object v1
.end method

.method private static ensureClasses()V
    .locals 2

    .line 560
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sFactoryCls:Ljava/lang/Class;

    if-eqz v0, :cond_0

    return-void

    .line 561
    :cond_0
    const-string v0, "com.vivo.viengine.RenderControllerFactory"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sFactoryCls:Ljava/lang/Class;

    .line 562
    const-string v0, "com.vivo.viengine.RenderControllerLifeCycle"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sLifecycleCls:Ljava/lang/Class;

    .line 563
    const-string v0, "com.vivo.viengine.session.SessionParameters"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sSessionParamsCls:Ljava/lang/Class;

    .line 564
    const-string v0, "com.vivo.viengine.session.ContextParameter"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sContextParamCls:Ljava/lang/Class;

    .line 565
    const-string v0, "com.vivo.viengine.session.ContextParameter$Type"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sContextParamTypeCls:Ljava/lang/Class;

    .line 566
    const-string v0, "com.vivo.viengine.data.input.InputParameter"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sInputParamCls:Ljava/lang/Class;

    .line 567
    const-string v0, "com.vivo.viengine.data.input.InputFormat"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sInputFormatCls:Ljava/lang/Class;

    .line 568
    const-string v0, "com.vivo.viengine.data.output.OutputParameter"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sOutputParamCls:Ljava/lang/Class;

    .line 569
    const-string v0, "com.vivo.viengine.data.output.OutputFormat"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sOutputFormatCls:Ljava/lang/Class;

    .line 570
    const-string v0, "com.vivo.viengine.data.input.BitmapInput"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sBitmapInputCls:Ljava/lang/Class;

    .line 571
    const-string v0, "com.vivo.viengine.data.output.BitmapOutput"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sBitmapOutputCls:Ljava/lang/Class;

    .line 572
    return-void
.end method

.method private static ensureController(Landroid/content/Context;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 575
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sRenderController:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-void

    .line 576
    :cond_0
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 577
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 578
    sget-object v2, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->sLifecycleCls:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    new-instance v4, Lcom/fucorigin/camera/PaletteHook$12;

    invoke-direct {v4, v1, v0}, Lcom/fucorigin/camera/PaletteHook$12;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v2, v3, v4}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    .line 595
    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->sFactoryCls:Ljava/lang/Class;

    const-string v4, "create"

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v3, v4, p0}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 597
    const-string v2, "provideRenderController"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p0, v2, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 598
    const-string v2, "init"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    const-wide/16 v2, 0xfa0

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    .line 600
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    :cond_1
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sRenderController:Ljava/lang/Object;

    .line 601
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "viengine controller created (cbReady="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 602
    return-void
.end method

.method private static ensureSession(II)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 616
    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 617
    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    invoke-static {v1}, Lcom/fucorigin/camera/PaletteHook;->isSessionValid(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p0, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    return-object p0

    .line 618
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "viengine session invalid, recreating "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 619
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    .line 620
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sSessionKey:Ljava/lang/String;

    .line 622
    :cond_1
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    .line 623
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sSessionKey:Ljava/lang/String;

    .line 624
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 626
    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sInputParamCls:Ljava/lang/Class;

    .line 627
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Lcom/fucorigin/camera/PaletteHook;->sInputFormatCls:Ljava/lang/Class;

    .line 628
    const-string v8, "BITMAP"

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    sget-object v9, Lcom/fucorigin/camera/PaletteHook;->sInputParamCls:Ljava/lang/Class;

    .line 629
    const-string v10, "TYPE_NORMAL"

    invoke-static {v9, v10}, Lde/robv/android/xposed/XposedHelpers;->getStaticIntField(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v5, v6, v7, v9}, [Ljava/lang/Object;

    move-result-object v5

    .line 626
    invoke-static {v1, v5}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 630
    sget-object v5, Lcom/fucorigin/camera/PaletteHook;->sOutputParamCls:Ljava/lang/Class;

    .line 631
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v6, Lcom/fucorigin/camera/PaletteHook;->sOutputFormatCls:Ljava/lang/Class;

    .line 632
    invoke-static {v6, v8}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    filled-new-array {p0, p1, v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 630
    invoke-static {v5, p0}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 633
    sget-object p1, Lcom/fucorigin/camera/PaletteHook;->sContextParamCls:Ljava/lang/Class;

    sget-object v5, Lcom/fucorigin/camera/PaletteHook;->sContextParamTypeCls:Ljava/lang/Class;

    .line 634
    const-string v6, "NORMAL"

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 633
    invoke-static {p1, v5}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 635
    sget-object v5, Lcom/fucorigin/camera/PaletteHook;->sSessionParamsCls:Ljava/lang/Class;

    const-string v6, "VICameraLUTNode"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    .line 637
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 638
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    filled-new-array {v6, v1, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 635
    invoke-static {v5, p0}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 641
    const-string p1, "i6.l"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    invoke-static {p1, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 642
    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sStateCbOwnerCls:Ljava/lang/Class;

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v1, p1, v5}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 643
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sConfigResultSession:Ljava/lang/Object;

    .line 644
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sConfigError:Ljava/lang/String;

    .line 645
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v5, 0x1

    invoke-direct {v1, v5}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    sput-object v1, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    .line 647
    :try_start_0
    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sRenderController:Ljava/lang/Object;

    const-string v5, "createRenderSession"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, v5, p0}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    sget-object p0, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xfa0

    invoke-virtual {p0, v5, v6, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 650
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "viengine session config timeout "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 651
    nop

    .line 665
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    .line 651
    return-object v2

    .line 653
    :cond_2
    :try_start_1
    sget-object p0, Lcom/fucorigin/camera/PaletteHook;->sConfigError:Ljava/lang/String;

    if-eqz p0, :cond_3

    .line 654
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "viengine session config failed: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/fucorigin/camera/PaletteHook;->sConfigError:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 655
    nop

    .line 665
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    .line 655
    return-object v2

    .line 657
    :cond_3
    :try_start_2
    sget-object p0, Lcom/fucorigin/camera/PaletteHook;->sConfigResultSession:Ljava/lang/Object;

    .line 658
    if-eqz p0, :cond_4

    .line 659
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    .line 660
    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sSessionKey:Ljava/lang/String;

    .line 661
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "viengine session configured "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "ms)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 663
    :cond_4
    nop

    .line 665
    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    .line 663
    return-object p0

    .line 665
    :catchall_0
    move-exception p0

    sput-object v2, Lcom/fucorigin/camera/PaletteHook;->sConfigLatch:Ljava/util/concurrent/CountDownLatch;

    .line 666
    throw p0
.end method

.method private static hookFeatureManager(Ljava/lang/ClassLoader;)V
    .locals 5

    .line 190
    :try_start_0
    const-string v0, "com.android.camera.featureconfig.FeatureManager"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 191
    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 192
    const-string v3, "isSupportBitEffectModifierByTag"

    new-array v0, v0, [Ljava/lang/Object;

    new-instance v4, Lcom/fucorigin/camera/PaletteHook$2;

    invoke-direct {v4, v1}, Lcom/fucorigin/camera/PaletteHook$2;-><init>([Z)V

    aput-object v4, v0, v2

    invoke-static {p0, v3, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    goto :goto_0

    .line 202
    :catchall_0
    move-exception p0

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette unlock: fm hook fail "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 205
    :goto_0
    return-void
.end method

.method private static hookModuleSupport(Ljava/lang/ClassLoader;)V
    .locals 5

    .line 209
    :try_start_0
    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 211
    nop

    .line 212
    nop

    .line 213
    :goto_0
    const/4 v0, 0x1

    if-eqz p0, :cond_0

    const-class v1, Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq p0, v1, :cond_0

    .line 215
    :try_start_1
    const-string v1, "isModuleSupportBitEffect"

    new-array v2, v0, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    nop

    .line 217
    goto :goto_1

    .line 218
    :catch_0
    move-exception v0

    .line 219
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 220
    goto :goto_0

    .line 222
    :cond_0
    const/4 p0, 0x0

    move-object v1, p0

    :goto_1
    if-nez v1, :cond_1

    .line 223
    const-string p0, "palette unlock: isModuleSupportBitEffect not found"

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 224
    return-void

    .line 226
    :cond_1
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 227
    new-instance v0, Lcom/fucorigin/camera/PaletteHook$3;

    invoke-direct {v0}, Lcom/fucorigin/camera/PaletteHook$3;-><init>()V

    invoke-static {v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette unlock: module hook ok ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 240
    goto :goto_2

    .line 238
    :catchall_0
    move-exception p0

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette unlock: module hook fail "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 241
    :goto_2
    return-void
.end method

.method private static hookSave(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 6

    .line 365
    const-string v0, "w"

    sget-object v1, Lcom/fucorigin/camera/PaletteHook;->sSnapshot:Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;

    .line 366
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->isNeutral()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_3

    .line 367
    :cond_0
    iget-object v2, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v2, v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_5

    iget-object v2, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-nez v2, :cond_1

    goto :goto_2

    .line 369
    :cond_1
    :try_start_0
    iget-object v2, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v2, v2, v3

    invoke-static {v2, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 370
    if-eqz v2, :cond_4

    array-length v4, v2

    const/16 v5, 0x64

    if-ge v4, v5, :cond_2

    goto :goto_0

    .line 371
    :cond_2
    invoke-static {v2, v1}, Lcom/fucorigin/camera/PaletteHook;->processJpeg([BLcom/fucorigin/camera/PaletteHook$FilterSnapshot;)[B

    move-result-object v1

    .line 372
    if-eqz v1, :cond_3

    if-eq v1, v2, :cond_3

    .line 373
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p0, p0, v3

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 377
    :cond_3
    goto :goto_1

    .line 370
    :cond_4
    :goto_0
    return-void

    .line 375
    :catchall_0
    move-exception p0

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette render: hook err "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 378
    :goto_1
    return-void

    .line 367
    :cond_5
    :goto_2
    return-void

    .line 366
    :cond_6
    :goto_3
    return-void
.end method

.method private static hookTagVersion(Ljava/lang/ClassLoader;)V
    .locals 6

    .line 169
    :try_start_0
    const-string v0, "com.android.vcamera.mode.manager.t"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 170
    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 171
    const-string v3, "b"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    new-instance v2, Lcom/fucorigin/camera/PaletteHook$1;

    invoke-direct {v2, v1}, Lcom/fucorigin/camera/PaletteHook$1;-><init>([Z)V

    aput-object v2, v4, v0

    invoke-static {p0, v3, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    goto :goto_0

    .line 183
    :catchall_0
    move-exception p0

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette unlock: tag hook fail "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 186
    :goto_0
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 155
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->installUnlock(Ljava/lang/ClassLoader;)V

    .line 156
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->installRender(Ljava/lang/ClassLoader;)V

    .line 157
    return-void
.end method

.method static installRender(Ljava/lang/ClassLoader;)V
    .locals 8

    .line 246
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sClassLoader:Ljava/lang/ClassLoader;

    .line 249
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "android.app.Application"

    const-string v3, "onCreate"

    new-array v4, v1, [Ljava/lang/Object;

    new-instance v5, Lcom/fucorigin/camera/PaletteHook$4;

    invoke-direct {v5}, Lcom/fucorigin/camera/PaletteHook$4;-><init>()V

    aput-object v5, v4, v0

    invoke-static {v2, p0, v3, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    goto :goto_0

    .line 258
    :catchall_0
    move-exception v2

    .line 259
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "palette render: ctx hook fail "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 264
    :goto_0
    :try_start_1
    const-string v2, "com.vivo.viengine.node.params.builders.CameraFilterParamsBuilder"

    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 266
    nop

    .line 267
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 268
    const-string v6, "build"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-nez v6, :cond_0

    .line 269
    nop

    .line 270
    goto :goto_2

    .line 267
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    .line 273
    :goto_2
    if-eqz v5, :cond_2

    .line 274
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 275
    new-instance v2, Lcom/fucorigin/camera/PaletteHook$5;

    invoke-direct {v2}, Lcom/fucorigin/camera/PaletteHook$5;-><init>()V

    invoke-static {v5, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 281
    const-string v2, "palette render: builder hook ok"

    invoke-static {v2}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    goto :goto_3

    .line 283
    :cond_2
    const-string v2, "palette render: builder build() not found"

    invoke-static {v2}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 287
    :goto_3
    goto :goto_4

    .line 285
    :catchall_1
    move-exception v2

    .line 286
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "palette render: builder hook fail "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 291
    :goto_4
    const/4 v2, 0x2

    :try_start_2
    const-string v3, "i6.l$b"

    invoke-static {v3, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lcom/fucorigin/camera/PaletteHook;->sStateCbOwnerCls:Ljava/lang/Class;

    .line 292
    const-string v3, "com.vivo.viengine.session.RenderSession"

    invoke-static {v3, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 294
    sget-object v4, Lcom/fucorigin/camera/PaletteHook;->sStateCbOwnerCls:Ljava/lang/Class;

    const-string v5, "onConfigured"

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v3, v6, v0

    new-instance v3, Lcom/fucorigin/camera/PaletteHook$6;

    invoke-direct {v3}, Lcom/fucorigin/camera/PaletteHook$6;-><init>()V

    aput-object v3, v6, v1

    invoke-static {v4, v5, v6}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 306
    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->sStateCbOwnerCls:Ljava/lang/Class;

    const-string v4, "onConfigFailed"

    new-array v5, v2, [Ljava/lang/Object;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v0

    new-instance v6, Lcom/fucorigin/camera/PaletteHook$7;

    invoke-direct {v6}, Lcom/fucorigin/camera/PaletteHook$7;-><init>()V

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 318
    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->sStateCbOwnerCls:Ljava/lang/Class;

    const-string v4, "onClosed"

    new-array v5, v1, [Ljava/lang/Object;

    new-instance v6, Lcom/fucorigin/camera/PaletteHook$8;

    invoke-direct {v6}, Lcom/fucorigin/camera/PaletteHook$8;-><init>()V

    aput-object v6, v5, v0

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 324
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sCallbackHooked:Z

    .line 325
    const-string v3, "palette render: callback hook ok"

    invoke-static {v3}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 328
    goto :goto_5

    .line 326
    :catchall_2
    move-exception v3

    .line 327
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "palette render: callback hook fail "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 332
    :goto_5
    :try_start_3
    const-string v3, "com.android.camera.addition.blueImageTone.BlueImageToneAdjusterAddition"

    invoke-static {v3, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 334
    const-string v4, "resetEffectParam"

    new-array v5, v1, [Ljava/lang/Object;

    new-instance v6, Lcom/fucorigin/camera/PaletteHook$9;

    invoke-direct {v6}, Lcom/fucorigin/camera/PaletteHook$9;-><init>()V

    aput-object v6, v5, v0

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 340
    const-string v3, "palette render: tone reset hook ok"

    invoke-static {v3}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 343
    goto :goto_6

    .line 341
    :catchall_3
    move-exception v3

    .line 342
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "palette render: tone reset hook skip "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 347
    :goto_6
    :try_start_4
    const-string v3, "com.android.camera.storage_ext.photo.request.d"

    invoke-static {v3, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 349
    const-string v4, "com.android.camera.storage_ext.photo.bundle.PhotoStorageBundle"

    invoke-static {v4, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 351
    const-string v4, "writeImageByteToOutputStream"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p0, v5, v0

    const-class p0, Ljava/io/OutputStream;

    aput-object p0, v5, v1

    new-instance p0, Lcom/fucorigin/camera/PaletteHook$10;

    invoke-direct {p0}, Lcom/fucorigin/camera/PaletteHook$10;-><init>()V

    aput-object p0, v5, v2

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 358
    const-string p0, "palette render: jpeg hook ok"

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 361
    goto :goto_7

    .line 359
    :catchall_4
    move-exception p0

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette render: jpeg hook fail "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 362
    :goto_7
    return-void
.end method

.method static installUnlock(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 162
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->hookTagVersion(Ljava/lang/ClassLoader;)V

    .line 163
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->hookFeatureManager(Ljava/lang/ClassLoader;)V

    .line 164
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->hookModuleSupport(Ljava/lang/ClassLoader;)V

    .line 165
    return-void
.end method

.method private static isOurCallback(Ljava/lang/Object;)Z
    .locals 2

    .line 387
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 389
    :cond_0
    :try_start_0
    const-string v1, "a"

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 390
    :catchall_0
    move-exception p0

    .line 391
    return v0
.end method

.method private static isSessionValid(Ljava/lang/Object;)Z
    .locals 4

    .line 605
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 607
    :cond_0
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "isSessionValid"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 608
    :catchall_0
    move-exception p0

    .line 609
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "viengine isSessionValid err "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 610
    return v0
.end method

.method private static log(Ljava/lang/String;)V
    .locals 2

    .line 776
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    const-string v0, "VivoCamUnlock"
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    return-void
.end method

.method private static processJpeg([BLcom/fucorigin/camera/PaletteHook$FilterSnapshot;)[B
    .locals 13

    .line 446
    sget-boolean v0, Lcom/fucorigin/camera/PaletteHook;->sCallbackHooked:Z

    if-nez v0, :cond_0

    .line 447
    const-string p1, "viengine skipped: callback not hooked"

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 448
    return-object p0

    .line 450
    :cond_0
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->resolveContext()Landroid/content/Context;

    move-result-object v0

    .line 451
    if-nez v0, :cond_1

    .line 452
    const-string p1, "viengine skipped: context null"

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 453
    return-object p0

    .line 455
    :cond_1
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->readExif([B)Ljava/util/Map;

    move-result-object v6

    .line 456
    nop

    .line 457
    nop

    .line 459
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 460
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 461
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 462
    array-length v3, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 463
    if-nez v9, :cond_3

    .line 483
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_2
    nop

    .line 463
    return-object p0

    .line 464
    :cond_3
    :try_start_1
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    .line 465
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    .line 466
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v11, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 467
    move-object v1, v9

    move-object v2, v12

    move v3, v10

    move v4, v11

    move-object v5, p1

    :try_start_2
    invoke-static/range {v0 .. v5}, Lcom/fucorigin/camera/PaletteHook;->renderBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILcom/fucorigin/camera/PaletteHook$FilterSnapshot;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 468
    const-string p1, "viengine render returned false"

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 469
    nop

    .line 483
    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_4
    if-eqz v12, :cond_5

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 469
    :cond_5
    return-object p0

    .line 471
    :cond_6
    :try_start_3
    invoke-static {v12, v6}, Lcom/fucorigin/camera/PaletteHook;->encodeJpegWithExif(Landroid/graphics/Bitmap;Ljava/util/Map;)[B

    move-result-object v0

    .line 472
    if-eqz v0, :cond_9

    array-length v1, v0

    const/16 v2, 0x64

    if-le v1, v2, :cond_9

    .line 473
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "viengine applied "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->summary()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " bytes "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v1, p0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "->"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 475
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v7

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "ms)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 473
    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 476
    nop

    .line 483
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_7

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_7
    if-eqz v12, :cond_8

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_8

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 476
    :cond_8
    return-object v0

    .line 478
    :cond_9
    nop

    .line 483
    if-eqz v9, :cond_a

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_a
    if-eqz v12, :cond_b

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 478
    :cond_b
    return-object p0

    .line 479
    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v12, v1

    :goto_0
    move-object v1, v9

    goto :goto_1

    :catchall_2
    move-exception p1

    move-object v12, v1

    .line 480
    :goto_1
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "viengine process err "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 481
    nop

    .line 483
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_c
    if-eqz v12, :cond_d

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 481
    :cond_d
    return-object p0

    .line 483
    :catchall_3
    move-exception p0

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_e

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_e
    if-eqz v12, :cond_f

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_f

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 485
    :cond_f
    throw p0
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 756
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    .line 757
    new-array v1, v0, [B

    .line 758
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 760
    const/4 p0, 0x0

    .line 761
    :goto_0
    if-ge p0, v0, :cond_1

    .line 762
    sub-int v3, v0, p0

    :try_start_0
    invoke-virtual {v2, v1, p0, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 763
    if-gtz v3, :cond_0

    goto :goto_2

    .line 764
    :cond_0
    add-int/2addr p0, v3

    .line 765
    goto :goto_0

    .line 767
    :catchall_0
    move-exception p0

    .line 768
    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 770
    goto :goto_1

    .line 769
    :catchall_1
    move-exception v0

    .line 771
    :goto_1
    throw p0

    .line 768
    :cond_1
    :goto_2
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 770
    goto :goto_3

    .line 769
    :catchall_2
    move-exception p0

    .line 771
    nop

    .line 772
    :goto_3
    return-object v1
.end method

.method private static readExif([B)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 697
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 699
    :try_start_0
    new-instance v1, Landroid/media/ExifInterface;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    .line 700
    sget-object p0, Lcom/fucorigin/camera/PaletteHook;->EXIF_TAGS:[Ljava/lang/String;

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    .line 701
    invoke-virtual {v1, v4}, Landroid/media/ExifInterface;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 702
    if-eqz v5, :cond_0

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 700
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 705
    :cond_1
    goto :goto_1

    .line 704
    :catchall_0
    move-exception p0

    .line 706
    :goto_1
    return-object v0
.end method

.method private static renderBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILcom/fucorigin/camera/PaletteHook$FilterSnapshot;)Z
    .locals 9

    .line 490
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 492
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->ensureClasses()V

    .line 493
    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->ensureController(Landroid/content/Context;)V

    .line 494
    sget-object p0, Lcom/fucorigin/camera/PaletteHook;->sRenderController:Ljava/lang/Object;

    if-nez p0, :cond_0

    .line 495
    const-string p0, "viengine controller unavailable"

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 496
    nop

    .line 554
    :try_start_1
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 496
    return v1

    .line 498
    :cond_0
    :try_start_2
    invoke-static {p3, p4}, Lcom/fucorigin/camera/PaletteHook;->ensureSession(II)Ljava/lang/Object;

    move-result-object p0

    .line 499
    if-nez p0, :cond_1

    .line 500
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "viengine session unavailable for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 501
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 502
    nop

    .line 554
    :try_start_3
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 502
    return v1

    .line 504
    :cond_1
    const/4 v2, 0x1

    :try_start_4
    sput-boolean v2, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    .line 505
    sget-object v3, Lcom/fucorigin/camera/PaletteHook;->sRenderController:Ljava/lang/Object;

    const-string v4, "createRenderRequest"

    new-array v5, v2, [Ljava/lang/Object;

    new-array v6, v2, [Ljava/lang/String;

    const-string v7, "VICameraLUTNode"

    aput-object v7, v6, v1

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 507
    const-string v4, "addRenderNode"

    new-array v5, v2, [Ljava/lang/Object;

    const-string v6, "VICameraLUTNode"

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    const-string v4, "getNodeParamsBuilder"

    new-array v5, v2, [Ljava/lang/Object;

    const-string v6, "VICameraLUTNode"

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 509
    const-string v5, "filterType"

    const/16 v6, 0x1b

    invoke-static {v4, v5, v6}, Lde/robv/android/xposed/XposedHelpers;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 510
    const-string v5, "addFilterType"

    new-array v7, v2, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v7, v1

    invoke-static {v4, v5, v7}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    move v5, v1

    :goto_0
    sget-object v6, Lcom/fucorigin/camera/PaletteHook;->INT_FIELDS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v5, v7, :cond_2

    .line 512
    aget-object v6, v6, v5

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->ints:[I

    aget v7, v7, v5

    invoke-static {v4, v6, v7}, Lde/robv/android/xposed/XposedHelpers;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 511
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 514
    :cond_2
    const-string v5, "setBITEffectLutPath"

    const/4 v6, 0x7

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->luts:[[Ljava/lang/String;

    aget-object v7, v7, v1

    aput-object v7, v6, v1

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->luts:[[Ljava/lang/String;

    aget-object v7, v7, v2

    aput-object v7, v6, v2

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->luts:[[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    aput-object v7, v6, v8

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->luts:[[Ljava/lang/String;

    const/4 v8, 0x3

    aget-object v7, v7, v8

    aput-object v7, v6, v8

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->luts:[[Ljava/lang/String;

    const/4 v8, 0x4

    aget-object v7, v7, v8

    aput-object v7, v6, v8

    iget-object v7, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->luts:[[Ljava/lang/String;

    const/4 v8, 0x5

    aget-object v7, v7, v8

    aput-object v7, v6, v8

    iget-object p5, p5, Lcom/fucorigin/camera/PaletteHook$FilterSnapshot;->baseLutPath:Ljava/lang/String;

    const/4 v7, 0x6

    aput-object p5, v6, v7

    invoke-static {v4, v5, v6}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    const-string p5, "setCameraFacingBack"

    new-array v5, v2, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v5, v1

    invoke-static {v4, p5, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    const-string p5, "setIsFlipOut"

    new-array v5, v2, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v6, v5, v1

    invoke-static {v4, p5, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    sget-object p5, Lcom/fucorigin/camera/PaletteHook;->sBitmapInputCls:Ljava/lang/Class;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p5, p1}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 521
    const-string p5, "setRotationClockwise"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {p1, p5, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    const-string p5, "setMirror"

    new-array v4, v2, [Ljava/lang/Object;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v5, v4, v1

    invoke-static {p1, p5, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    const-string p5, "setReadViewport"

    new-array v4, v2, [Ljava/lang/Object;

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1, v1, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v5, v4, v1

    invoke-static {p1, p5, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    sget-object p5, Lcom/fucorigin/camera/PaletteHook;->sBitmapOutputCls:Ljava/lang/Class;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p5, p2}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 526
    const-string p5, "setDrawViewport"

    new-array v4, v2, [Ljava/lang/Object;

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1, v1, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v5, v4, v1

    invoke-static {p2, p5, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    const-string p5, "setInput"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3, p5, p1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 529
    const-string p1, "addOutput"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v3, p1, p2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 532
    const-string p2, "setTaskAfterRender"

    new-array p5, v2, [Ljava/lang/Object;

    new-instance v4, Lcom/fucorigin/camera/PaletteHook$11;

    invoke-direct {v4, p1}, Lcom/fucorigin/camera/PaletteHook$11;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    aput-object v4, p5, v1

    invoke-static {v3, p2, p5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    const-string p2, "build"

    new-array p5, v1, [Ljava/lang/Object;

    invoke-static {v3, p2, p5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 539
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    .line 540
    const-string p5, "render"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p5, p2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xdac

    invoke-virtual {p1, v3, v4, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz p0, :cond_3

    .line 554
    :try_start_5
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 541
    return v2

    .line 542
    :cond_3
    :try_start_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "viengine render timeout ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V

    .line 543
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->resetSessionsLocked()V

    .line 544
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 545
    nop

    .line 554
    :try_start_7
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 545
    return v1

    .line 546
    :catchall_0
    move-exception p0

    .line 547
    :try_start_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "viengine render err "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fucorigin/camera/PaletteHook;->log(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 549
    :try_start_9
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->resetSessionsLocked()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 551
    goto :goto_1

    .line 550
    :catchall_1
    move-exception p0

    .line 552
    :goto_1
    nop

    .line 554
    :try_start_a
    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    monitor-exit v0

    .line 552
    return v1

    .line 554
    :catchall_2
    move-exception p0

    sput-boolean v1, Lcom/fucorigin/camera/PaletteHook;->sRendering:Z

    .line 555
    throw p0

    .line 556
    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw p0
.end method

.method private static resetSessionsLocked()V
    .locals 3

    .line 670
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    .line 671
    const/4 v1, 0x0

    sput-object v1, Lcom/fucorigin/camera/PaletteHook;->sSession:Ljava/lang/Object;

    .line 672
    sput-object v1, Lcom/fucorigin/camera/PaletteHook;->sSessionKey:Ljava/lang/String;

    .line 673
    if-eqz v0, :cond_0

    .line 675
    :try_start_0
    const-string v1, "close"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 677
    goto :goto_0

    .line 676
    :catchall_0
    move-exception v0

    .line 679
    :cond_0
    :goto_0
    return-void
.end method

.method private static resolveContext()Landroid/content/Context;
    .locals 4

    .line 682
    sget-object v0, Lcom/fucorigin/camera/PaletteHook;->sContext:Landroid/content/Context;

    .line 683
    if-eqz v0, :cond_0

    return-object v0

    .line 685
    :cond_0
    :try_start_0
    const-string v1, "android.app.ActivityThread"

    .line 686
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 685
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 687
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/content/Context;

    move-object v0, v1

    .line 688
    :cond_1
    if-eqz v0, :cond_2

    sput-object v0, Lcom/fucorigin/camera/PaletteHook;->sContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 690
    :cond_2
    goto :goto_0

    .line 689
    :catchall_0
    move-exception v1

    .line 691
    :goto_0
    return-object v0
.end method

.method private static setContext(Landroid/content/Context;)V
    .locals 1

    .line 381
    if-nez p0, :cond_0

    return-void

    .line 382
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 383
    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    sput-object p0, Lcom/fucorigin/camera/PaletteHook;->sContext:Landroid/content/Context;

    .line 384
    return-void
.end method

.method private static writeExif(Ljava/io/File;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 746
    :try_start_0
    new-instance v0, Landroid/media/ExifInterface;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 747
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 748
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    goto :goto_0

    .line 750
    :cond_0
    invoke-virtual {v0}, Landroid/media/ExifInterface;->saveAttributes()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 752
    goto :goto_1

    .line 751
    :catchall_0
    move-exception p0

    .line 753
    :goto_1
    return-void
.end method
