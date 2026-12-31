.class public final Lcom/vivo/camera/unlock/SeasonalDrawableHook;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SeasonalDrawableHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;,
        Lcom/vivo/camera/unlock/SeasonalDrawableHook$BannerLoadHook;
    }
.end annotation


# static fields
.field private static final GLIDE_CACHE_MARKER:Ljava/lang/String; = ".vivo_cam_unlock_glide_1752"

.field private static final TAG:Ljava/lang/String; = "VivoCamUnlock"

.field private static final THEME_ASSETS:[Ljava/lang/String;

.field private static final cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private static final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static installed:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 27
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "watermark_sanrio_item_image_family.webp"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "watermark_sanrio_item_image_hello_kitty.webp"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, "watermark_sanrio_item_image_melody.webp"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "watermark_sanrio_item_image_kuromi.webp"

    aput-object v3, v0, v1

    const/4 v1, 0x4

    const-string v3, "watermark_sanrio_item_image_big_eared_dog.webp"

    aput-object v3, v0, v1

    const/4 v1, 0x5

    const-string v3, "watermark_sanrio_item_image_pudding_dog.webp"

    aput-object v3, v0, v1

    const/4 v1, 0x6

    const-string v3, "watermark_ppmt_item_image_wonderworld.webp"

    aput-object v3, v0, v1

    const/4 v1, 0x7

    const-string v3, "watermark_ppmt_item_image_clouds.webp"

    aput-object v3, v0, v1

    const/16 v1, 0x8

    const-string v3, "watermark_ppmt_item_image_sandcastles.webp"

    aput-object v3, v0, v1

    const/16 v1, 0x9

    const-string v3, "watermark_ppmt_item_image_night.webp"

    aput-object v3, v0, v1

    sput-object v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->THEME_ASSETS:[Ljava/lang/String;

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->entries:Ljava/util/Map;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->cache:Ljava/util/Map;

    .line 42
    sput-boolean v2, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->installed:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)Z
    .registers 1

    .line 25
    invoke-static {p0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->isMappedId(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/content/Context;)V
    .registers 1

    .line 25
    invoke-static {p0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->clearOldGlideCache(Landroid/content/Context;)V

    return-void
.end method

.method private static declared-synchronized clearOldGlideCache(Landroid/content/Context;)V
    .registers 6

    const-class v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;

    monitor-enter v0

    .line 227
    if-nez p0, :cond_7

    monitor-exit v0

    return-void

    .line 229
    :cond_7
    :try_start_7
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, ".vivo_cam_unlock_glide_1752"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 230
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_4a

    if-eqz v2, :cond_1a

    monitor-exit v0

    return-void

    .line 231
    :cond_1a
    :try_start_1a
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    .line 232
    if-eqz v2, :cond_2a

    .line 233
    new-instance v3, Ljava/io/File;

    const-string v4, "image_manager_disk_cache"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->deleteTree(Ljava/io/File;)V
    :try_end_2a
    .catchall {:try_start_1a .. :try_end_2a} :catchall_4a

    .line 236
    :cond_2a
    :try_start_2a
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p0

    .line 237
    if-eqz p0, :cond_3c

    new-instance v2, Ljava/io/File;

    const-string v3, "image_manager_disk_cache"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->deleteTree(Ljava/io/File;)V
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_3b

    goto :goto_3c

    .line 238
    :catchall_3b
    move-exception p0

    :cond_3c
    :goto_3c
    nop

    .line 239
    :try_start_3d
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_42

    :catchall_41
    move-exception p0

    .line 240
    :goto_42
    :try_start_42
    const-string p0, "VivoCamUnlock"

    const-string v1, "glide disk cache cleared for updated seasonal assets"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catchall {:try_start_42 .. :try_end_49} :catchall_4a

    .line 243
    goto :goto_52

    .line 241
    :catchall_4a
    move-exception p0

    .line 242
    :try_start_4b
    const-string v1, "VivoCamUnlock"

    const-string v2, "glide disk cache clear failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_54

    .line 244
    :goto_52
    monitor-exit v0

    return-void

    .line 226
    :catchall_54
    move-exception p0

    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw p0
.end method

.method private static deleteChildren(Ljava/io/File;)V
    .registers 4

    .line 209
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1d

    .line 210
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 211
    if-nez p0, :cond_10

    return-void

    .line 212
    :cond_10
    array-length v0, p0

    const/4 v1, 0x0

    :goto_12
    if-ge v1, v0, :cond_1c

    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 213
    :cond_1c
    return-void

    .line 209
    :cond_1d
    :goto_1d
    return-void
.end method

.method private static deleteTree(Ljava/io/File;)V
    .registers 5

    .line 216
    if-eqz p0, :cond_27

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_27

    .line 217
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 218
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 219
    if-eqz v0, :cond_21

    .line 220
    array-length v1, v0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_21

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 223
    :cond_21
    :try_start_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_26

    :catchall_25
    move-exception p0

    .line 224
    :goto_26
    return-void

    .line 216
    :cond_27
    :goto_27
    return-void
.end method

.method public static getSeasonalDrawable(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;
    .registers 9

    .line 116
    const-string v0, "seasonal/"

    const-string v1, "VivoCamUnlock"

    const/4 v2, 0x0

    if-nez p0, :cond_8

    return-object v2

    .line 117
    :cond_8
    :try_start_8
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->handleThemeSentinel(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 118
    if-eqz v3, :cond_f

    return-object v3

    .line 119
    :cond_f
    sget-object v3, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->entries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 120
    if-nez v3, :cond_1e

    return-object v2

    .line 121
    :cond_1e
    const/4 v4, 0x1

    aget-object v5, v3, v4

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2c

    return-object v2

    .line 122
    :cond_2c
    const-string v5, "com.android.camera"

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_39

    return-object v2

    .line 123
    :cond_39
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v3, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v6, v3, v4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->loadPath(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    .line 124
    if-eqz v0, :cond_ac

    array-length v5, v0

    if-nez v5, :cond_69

    goto :goto_ac

    .line 125
    :cond_69
    array-length v5, v0

    const/4 v6, 0x0

    invoke-static {v0, v6, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 126
    if-nez v0, :cond_72

    return-object v2

    .line 127
    :cond_72
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "seasonal drawable replaced "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v3, v3, v4

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_ab
    .catchall {:try_start_8 .. :try_end_ab} :catchall_ad

    return-object v3

    .line 124
    :cond_ac
    :goto_ac
    return-object v2

    .line 129
    :catchall_ad
    move-exception p0

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "seasonal drawable build error id=0x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    return-object v2
.end method

.method private static handleThemeSentinel(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;
    .registers 6

    .line 102
    const/high16 v0, -0x1000000

    and-int/2addr v0, p1

    const/high16 v1, 0x7e000000

    const/4 v2, 0x0

    if-eq v0, v1, :cond_9

    return-object v2

    .line 103
    :cond_9
    shr-int/lit8 p1, p1, 0x4

    and-int/lit8 p1, p1, 0xf

    .line 104
    if-ltz p1, :cond_7a

    sget-object v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->THEME_ASSETS:[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_15

    goto :goto_7a

    .line 105
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wmfb/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->THEME_ASSETS:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-static {v0, v0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->loadPath(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    .line 107
    if-eqz v0, :cond_79

    array-length v1, v0

    if-nez v1, :cond_36

    goto :goto_79

    .line 108
    :cond_36
    const/4 v1, 0x0

    array-length v3, v0

    invoke-static {v0, v1, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 109
    if-nez v0, :cond_3f

    return-object v2

    .line 110
    :cond_3f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "theme banner drawable replaced style="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "VivoCamUnlock"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1

    .line 107
    :cond_79
    :goto_79
    return-object v2

    .line 104
    :cond_7a
    :goto_7a
    return-object v2
.end method

.method private static hookAppStart()V
    .registers 4

    .line 292
    const-string v0, "VivoCamUnlock"

    :try_start_2
    const-class v1, Landroid/app/Application;

    const-string v2, "onCreate"

    new-instance v3, Lcom/vivo/camera/unlock/SeasonalDrawableHook$1;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/SeasonalDrawableHook$1;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 304
    const-string v1, "application start hook installed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catchall {:try_start_2 .. :try_end_13} :catchall_14

    .line 307
    goto :goto_1a

    .line 305
    :catchall_14
    move-exception v1

    .line 306
    const-string v2, "application start hook failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 308
    :goto_1a
    return-void
.end method

.method private static hookBanner(Ljava/lang/ClassLoader;)V
    .registers 10

    .line 273
    const-string v0, "VivoCamUnlock"

    :try_start_2
    const-string v1, "com.android.camera.ui.settingsui.watermarkview.WatermarkBanner"

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 274
    nop

    .line 275
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_11
    if-ge v3, v1, :cond_56

    aget-object v5, p0, v3

    .line 276
    const-string v6, "b0"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2e

    const-string v6, "c0"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2e

    goto :goto_53

    .line 277
    :cond_2e
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 278
    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_53

    aget-object v7, v6, v2

    const-class v8, Landroid/widget/ImageView;

    if-ne v7, v8, :cond_53

    const/4 v7, 0x1

    aget-object v6, v6, v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_41
    .catchall {:try_start_2 .. :try_end_41} :catchall_6d

    if-ne v6, v8, :cond_53

    .line 279
    :try_start_43
    invoke-virtual {v5, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_48

    :catchall_47
    move-exception v6

    .line 280
    :goto_48
    :try_start_48
    new-instance v6, Lcom/vivo/camera/unlock/SeasonalDrawableHook$BannerLoadHook;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/vivo/camera/unlock/SeasonalDrawableHook$BannerLoadHook;-><init>(Lcom/vivo/camera/unlock/SeasonalDrawableHook$1;)V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 281
    add-int/lit8 v4, v4, 0x1

    .line 275
    :cond_53
    :goto_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 284
    :cond_56
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "banner image bypass hooks="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6c
    .catchall {:try_start_48 .. :try_end_6c} :catchall_6d

    .line 287
    goto :goto_73

    .line 285
    :catchall_6d
    move-exception p0

    .line 286
    const-string v1, "banner image bypass failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 288
    :goto_73
    return-void
.end method

.method private static hookGlide(Ljava/lang/ClassLoader;)V
    .registers 11

    .line 248
    const-string v0, "context"

    const-string v1, "load"

    const-string v2, "VivoCamUnlock"

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_8
    const-string v5, "com.bumptech.glide.RequestManager"

    invoke-virtual {p0, v5}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 249
    invoke-virtual {v5, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 250
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 251
    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Ljava/lang/Integer;

    aput-object v8, v7, v3

    invoke-virtual {v5, v1, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 252
    new-array v8, v4, [Ljava/lang/Class;

    const-class v9, Landroid/graphics/drawable/Drawable;

    aput-object v9, v8, v3

    invoke-virtual {v5, v1, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 253
    new-instance v8, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;

    invoke-direct {v8, v6, v5}, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 254
    const-string v5, "glide RequestManager.load(Integer) hooked"

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catchall {:try_start_8 .. :try_end_36} :catchall_37

    .line 257
    goto :goto_3d

    .line 255
    :catchall_37
    move-exception v5

    .line 256
    const-string v6, "glide RequestManager hook failed"

    invoke-static {v2, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 259
    :goto_3d
    :try_start_3d
    const-string v5, "com.bumptech.glide.RequestBuilder"

    invoke-virtual {p0, v5}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 260
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 261
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 262
    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Integer;

    aput-object v6, v5, v3

    invoke-virtual {p0, v1, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 263
    new-array v4, v4, [Ljava/lang/Class;

    const-class v6, Landroid/graphics/drawable/Drawable;

    aput-object v6, v4, v3

    invoke-virtual {p0, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 264
    new-instance v1, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;

    invoke-direct {v1, v0, p0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-static {v5, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 265
    const-string p0, "glide RequestBuilder.load(Integer) hooked"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6b
    .catchall {:try_start_3d .. :try_end_6b} :catchall_6c

    .line 268
    goto :goto_72

    .line 266
    :catchall_6c
    move-exception p0

    .line 267
    const-string v0, "glide RequestBuilder hook failed"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 269
    :goto_72
    return-void
.end method

.method public static declared-synchronized install(Ljava/lang/ClassLoader;)V
    .registers 10

    const-class v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;

    monitor-enter v0

    .line 311
    :try_start_3
    sget-boolean v1, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->installed:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_a6

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 312
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->installed:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_a6

    .line 314
    :try_start_c
    invoke-static {}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->loadIndex()V

    .line 315
    new-instance v2, Lcom/vivo/camera/unlock/SeasonalDrawableHook;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;-><init>()V

    .line 316
    const-class v3, Landroid/content/res/Resources;

    const-string v4, "getDrawable"

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const-class v7, Landroid/content/res/Resources$Theme;

    aput-object v7, v6, v1

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 317
    invoke-static {v3, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2b
    .catchall {:try_start_c .. :try_end_2b} :catchall_9c

    .line 319
    :try_start_2b
    const-class v3, Landroid/content/res/Resources;

    const-string v4, "getDrawable"

    new-array v6, v1, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 320
    invoke-static {v3, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_3c
    .catchall {:try_start_2b .. :try_end_3c} :catchall_3d

    goto :goto_3e

    .line 321
    :catchall_3d
    move-exception v3

    :goto_3e
    nop

    .line 323
    :try_start_3f
    const-class v3, Landroid/content/res/Resources;

    const-string v4, "getDrawableForDensity"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v8

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    const-class v7, Landroid/content/res/Resources$Theme;

    aput-object v7, v6, v5

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 324
    invoke-static {v3, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_59
    .catchall {:try_start_3f .. :try_end_59} :catchall_5a

    goto :goto_5b

    .line 325
    :catchall_5a
    move-exception v3

    :goto_5b
    nop

    .line 327
    :try_start_5c
    const-class v3, Landroid/content/res/Resources;

    const-string v4, "getDrawableForDensity"

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 328
    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_71
    .catchall {:try_start_5c .. :try_end_71} :catchall_72

    goto :goto_73

    .line 329
    :catchall_72
    move-exception v1

    :goto_73
    nop

    .line 330
    :try_start_74
    invoke-static {p0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->hookGlide(Ljava/lang/ClassLoader;)V

    .line 331
    invoke-static {p0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->hookBanner(Ljava/lang/ClassLoader;)V

    .line 332
    invoke-static {}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->hookAppStart()V

    .line 333
    const-string p0, "VivoCamUnlock"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "seasonal drawable hook installed entries="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9b
    .catchall {:try_start_74 .. :try_end_9b} :catchall_9c

    .line 336
    goto :goto_a4

    .line 334
    :catchall_9c
    move-exception p0

    .line 335
    :try_start_9d
    const-string v1, "VivoCamUnlock"

    const-string v2, "seasonal drawable hook not installed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a4
    .catchall {:try_start_9d .. :try_end_a4} :catchall_a6

    .line 337
    :goto_a4
    monitor-exit v0

    return-void

    .line 310
    :catchall_a6
    move-exception p0

    :try_start_a7
    monitor-exit v0
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_a6

    throw p0
.end method

.method private static isMappedId(I)Z
    .registers 3

    .line 136
    const/high16 v0, -0x1000000

    and-int/2addr v0, p0

    const/high16 v1, 0x7e000000

    if-eq v0, v1, :cond_16

    sget-object v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->entries:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 p0, 0x1

    :goto_17
    return p0
.end method

.method private static declared-synchronized loadIndex()V
    .registers 12

    const-class v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;

    monitor-enter v0

    .line 45
    :try_start_3
    sget-object v1, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_e9

    if-nez v1, :cond_d

    monitor-exit v0

    return-void

    .line 46
    :cond_d
    nop

    .line 47
    nop

    .line 49
    const/4 v1, 0x0

    :try_start_10
    const-string v2, "seasonal/index.txt"

    invoke-static {v1, v2}, Lcom/vivo/camera/unlock/WatermarkHook;->openThemeAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_bf

    .line 50
    if-nez v2, :cond_29

    .line 51
    :try_start_18
    const-string v3, "VivoCamUnlock"

    const-string v4, "seasonal drawable index unavailable"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_bd

    .line 74
    nop

    .line 75
    if-eqz v2, :cond_27

    :try_start_22
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_27

    :catchall_26
    move-exception v1

    .line 52
    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    .line 54
    :cond_29
    :try_start_29
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    const-string v5, "UTF-8"

    invoke-direct {v4, v2, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_35
    .catchall {:try_start_29 .. :try_end_35} :catchall_bd

    .line 56
    :cond_35
    :goto_35
    :try_start_35
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_ad

    .line 57
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_35

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x23

    if-ne v5, v6, :cond_4f

    goto :goto_35

    .line 59
    :cond_4f
    const-string v5, "\r"

    const-string v6, ""

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "\\s+"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 60
    array-length v5, v1
    :try_end_5e
    .catchall {:try_start_35 .. :try_end_5e} :catchall_b8

    const/4 v6, 0x3

    if-ge v5, v6, :cond_62

    goto :goto_35

    .line 63
    :cond_62
    :try_start_62
    aget-object v5, v1, v4

    .line 64
    const-string v7, "0x"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x2

    if-nez v7, :cond_75

    const-string v7, "0X"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_79

    :cond_75
    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 65
    :cond_79
    const/16 v7, 0x10

    invoke-static {v5, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9
    :try_end_7f
    .catchall {:try_start_62 .. :try_end_7f} :catchall_ab

    long-to-int v5, v9

    .line 68
    nop

    .line 69
    :try_start_81
    sget-object v7, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->entries:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/String;

    aget-object v10, v1, v4

    aput-object v10, v9, v4

    const/4 v4, 0x1

    aget-object v10, v1, v4

    aput-object v10, v9, v4

    array-length v4, v1

    if-le v4, v8, :cond_99

    aget-object v4, v1, v8

    goto :goto_9b

    :cond_99
    const-string v4, "0"

    :goto_9b
    aput-object v4, v9, v8

    array-length v4, v1

    if-le v4, v6, :cond_a3

    aget-object v1, v1, v6

    goto :goto_a5

    :cond_a3
    const-string v1, "0"

    :goto_a5
    aput-object v1, v9, v6

    invoke-interface {v7, v5, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_aa
    .catchall {:try_start_81 .. :try_end_aa} :catchall_b8

    .line 70
    goto :goto_35

    .line 66
    :catchall_ab
    move-exception v1

    .line 67
    goto :goto_35

    .line 74
    :cond_ad
    :try_start_ad
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_b1

    goto :goto_b2

    :catchall_b1
    move-exception v1

    .line 75
    :goto_b2
    if-eqz v2, :cond_d7

    :try_start_b4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b7
    .catchall {:try_start_b4 .. :try_end_b7} :catchall_d5

    goto :goto_d7

    .line 71
    :catchall_b8
    move-exception v1

    move-object v11, v3

    move-object v3, v1

    move-object v1, v11

    goto :goto_c1

    :catchall_bd
    move-exception v3

    goto :goto_c1

    :catchall_bf
    move-exception v3

    move-object v2, v1

    .line 72
    :goto_c1
    :try_start_c1
    const-string v4, "VivoCamUnlock"

    const-string v5, "seasonal drawable index failed"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c8
    .catchall {:try_start_c1 .. :try_end_c8} :catchall_d9

    .line 74
    if-eqz v1, :cond_cf

    :try_start_ca
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_ce

    goto :goto_cf

    :catchall_ce
    move-exception v1

    .line 75
    :cond_cf
    :goto_cf
    if-eqz v2, :cond_d7

    :try_start_d1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_d5

    goto :goto_d7

    :catchall_d5
    move-exception v1

    .line 76
    nop

    .line 77
    :cond_d7
    :goto_d7
    monitor-exit v0

    return-void

    .line 74
    :catchall_d9
    move-exception v3

    if-eqz v1, :cond_e1

    :try_start_dc
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_df
    .catchall {:try_start_dc .. :try_end_df} :catchall_e0

    goto :goto_e1

    :catchall_e0
    move-exception v1

    .line 75
    :cond_e1
    :goto_e1
    if-eqz v2, :cond_e8

    :try_start_e3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_e6
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_e7

    goto :goto_e8

    :catchall_e7
    move-exception v1

    .line 76
    :cond_e8
    :goto_e8
    :try_start_e8
    throw v3

    .line 44
    :catchall_e9
    move-exception v1

    monitor-exit v0
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_e9

    throw v1
.end method

.method private static declared-synchronized loadPath(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 9

    const-class v0, Lcom/vivo/camera/unlock/SeasonalDrawableHook;

    monitor-enter v0

    .line 80
    :try_start_3
    sget-object v1, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->cache:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_76

    .line 81
    if-eqz v1, :cond_f

    monitor-exit v0

    return-object v1

    .line 82
    :cond_f
    nop

    .line 84
    const/4 v1, 0x0

    :try_start_11
    invoke-static {v1, p0}, Lcom/vivo/camera/unlock/WatermarkHook;->openThemeAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_49

    .line 85
    if-nez v2, :cond_20

    .line 97
    if-eqz v2, :cond_1e

    :try_start_19
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_1e

    :catchall_1d
    move-exception p0

    .line 85
    :cond_1e
    :goto_1e
    monitor-exit v0

    return-object v1

    .line 86
    :cond_20
    :try_start_20
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 87
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 89
    :goto_29
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_34

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_29

    .line 90
    :cond_34
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 91
    sget-object v4, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->cache:Ljava/util/Map;

    invoke-interface {v4, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3d
    .catchall {:try_start_20 .. :try_end_3d} :catchall_47

    .line 92
    nop

    .line 97
    if-eqz v2, :cond_45

    :try_start_40
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_45

    :catchall_44
    move-exception p0

    .line 92
    :cond_45
    :goto_45
    monitor-exit v0

    return-object v3

    .line 93
    :catchall_47
    move-exception p1

    goto :goto_4b

    :catchall_49
    move-exception p1

    move-object v2, v1

    .line 94
    :goto_4b
    :try_start_4b
    const-string v3, "VivoCamUnlock"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "seasonal drawable load failed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_63
    .catchall {:try_start_4b .. :try_end_63} :catchall_6d

    .line 95
    nop

    .line 97
    if-eqz v2, :cond_6b

    :try_start_66
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6b

    :catchall_6a
    move-exception p0

    .line 95
    :cond_6b
    :goto_6b
    monitor-exit v0

    return-object v1

    .line 97
    :catchall_6d
    move-exception p0

    if-eqz v2, :cond_75

    :try_start_70
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_75

    :catchall_74
    move-exception p1

    .line 98
    :cond_75
    :goto_75
    :try_start_75
    throw p0

    .line 79
    :catchall_76
    move-exception p0

    monitor-exit v0
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_76

    throw p0
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 142
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 143
    if-eqz v0, :cond_34

    array-length v1, v0

    const/4 v2, 0x1

    if-lt v1, v2, :cond_34

    const/4 v1, 0x0

    aget-object v2, v0, v1

    instance-of v2, v2, Ljava/lang/Integer;

    if-nez v2, :cond_10

    goto :goto_34

    .line 144
    :cond_10
    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 145
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    instance-of v1, v1, Landroid/content/res/Resources;

    if-nez v1, :cond_1f

    return-void

    .line 146
    :cond_1f
    invoke-static {v0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->isMappedId(I)Z

    move-result v1

    if-nez v1, :cond_26

    return-void

    .line 147
    :cond_26
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v1, Landroid/content/res/Resources;

    invoke-static {v1, v0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->getSeasonalDrawable(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 148
    if-eqz v0, :cond_33

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_33
    .catchall {:try_start_0 .. :try_end_33} :catchall_35

    .line 151
    :cond_33
    goto :goto_3d

    .line 143
    :cond_34
    :goto_34
    return-void

    .line 149
    :catchall_35
    move-exception p1

    .line 150
    const-string v0, "VivoCamUnlock"

    const-string v1, "seasonal drawable hook error"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    :goto_3d
    return-void
.end method
