.class public final Lcom/vivo/camera/unlock/UnlockConfig;
.super Ljava/lang/Object;
.source "UnlockConfig.java"
# static fields
.field public static final JSON_PATHS:[Ljava/lang/String;
.field public static final MODULE_PKG:Ljava/lang/String; = "com.vivo.camera.unlock"
.field public static final PREF_NAME:Ljava/lang/String; = "config_x90v1"
.field private static final TAG:Ljava/lang/String; = "VivoCamUnlock"
# instance fields
.field public ai200mp:Z
.field public backPortraitFlash:Z
.field public batchTimeValue:I
.field public blurCoverAnimation:Z
.field public cameraSense:Z
.field public colorMergeStyle:Z
.field public debugLog:Z
.field public engineeringMode:Z
.field public final extraProps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field
.field public fakeBatchTime:Z
.field public force4k:Z
.field public force4k120:Z
.field public force4k60lut:Z
.field public forceCN:Z
.field public forcePolaroid:Z
.field public forceZoom4k60:Z
.field public frontAlgoOff:Z
.field public humanities:Z
.field public humanitiesFilmStyle:Z
.field public live4k60:Z
.field public livePhotoAllZoom:Z
.field public livePhotoFilter:Z
.field public livePhotoInPhoto:Z
.field public livePhotoVideoP3:Z
.field public log30lut:Z
.field public logMode:Z
.field public lowBatteryFlashV2:Z
.field public miniVlogAI:Z
.field public final moduleOverrides:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field
.field public motionTrack4k60:Z
.field public movieBlur4k:Z
.field public movieLutExt:Z
.field public movieLutImport:Z
.field public nativePalette:Z
.field public final overrides:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field
.field public photoClassicMovie:Z
.field public portraitHidden:Z
.field public source:Ljava/lang/String;
.field public spoofModel:Ljava/lang/String;
.field public superPanorama:Z
.field public sysAppHidden:Z
.field public sysArtpp:Z
.field public sysAudioExt:Z
.field public sysHifi:Z
.field public sysHolo:Z
.field public sysSla:Z
.field public sysSpatial:Z
.field public videoPro:Z
.field public watermarkAll:Z
.field public watermarkModel:Ljava/lang/String;
.field public wheelZoom:Z
.field public x300Filters:Z
.field public xdrFullScene:Z
# direct methods
.method static constructor <clinit>()V
    .locals 7
    .line 15
    const-string v5, "/data/local/tmp/vcam_unlock.json"
    const-string v6, "/sdcard/vivo_camera_unlock.json"
    const-string v0, "/data/data/com.android.camera/files/vivo_camera_unlock.json"
    const-string v1, "/data/data/com.android.settings/files/vivo_camera_unlock.json"
    const-string v2, "/data/data/com.vivo.audiofx/files/vivo_camera_unlock.json"
    const-string v3, "/data/user/0/com.android.camera/files/vivo_camera_unlock.json"
    const-string v4, "/data/local/tmp/vivo_camera_unlock.json"
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/vivo/camera/unlock/UnlockConfig;->JSON_PATHS:[Ljava/lang/String;
    return-void
.end method
.method public constructor <init>()V
    .locals 2
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->overrides:Ljava/util/Map;
    .line 29
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->extraProps:Ljava/util/Map;
    .line 30
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->moduleOverrides:Ljava/util/Map;
    .line 32
    const-string v0, ""
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z
    const/4 v0, 0x0
    .line 33
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceCN:Z
    .line 34
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->engineeringMode:Z
    .line 35
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->fakeBatchTime:Z
    const v1, 0x135296f
    .line 36
    iput v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->batchTimeValue:I
    const/4 v1, 0x1
    .line 37
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    .line 38
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z
    .line 39
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z
    .line 40
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    .line 41
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z
    .line 42
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z
    .line 43
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z
    .line 44
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z
    .line 45
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    .line 46
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    .line 47
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z
    .line 48
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->backPortraitFlash:Z
    .line 49
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutImport:Z
    .line 50
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z
    .line 51
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z
    .line 52
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z
    .line 53
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k120:Z
    .line 54
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k60lut:Z
    .line 55
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z
    .line 56
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceZoom4k60:Z
    .line 57
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->colorMergeStyle:Z
    .line 58
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoVideoP3:Z
    .line 59
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->xdrFullScene:Z
    .line 60
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->motionTrack4k60:Z
    .line 61
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->miniVlogAI:Z
    .line 62
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->blurCoverAnimation:Z
    .line 63
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->lowBatteryFlashV2:Z
    .line 64
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forcePolaroid:Z
    .line 65
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->live4k60:Z
    .line 66
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z
    .line 67
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z
    .line 68
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    .line 69
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->portraitHidden:Z
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z
    .line 70
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAppHidden:Z
    .line 71
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHifi:Z
    .line 72
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z
    .line 73
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z
    .line 74
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z
    .line 75
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z
    .line 76
    iput-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z
    .line 77
    const-string v0, "builtin-defaults"
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->source:Ljava/lang/String;
    return-void
.end method
.method private static applyJson(Lcom/vivo/camera/unlock/UnlockConfig;Lorg/json/JSONObject;)V
    .locals 4
    .line 179
    const-string v0, "videoPro"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_0
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    .line 180
    :cond_0
    const-string v0, "logMode"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_1
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z
    .line 181
    :cond_1
    const-string v0, "humanities"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_2
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z
    .line 182
    :cond_2
    const-string v0, "humanitiesFilmStyle"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_3
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    .line 183
    :cond_3
    const-string v0, "superPanorama"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_4
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z
    .line 184
    :cond_4
    const-string v0, "photoClassicMovie"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_5
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z
    .line 185
    :cond_5
    const-string v0, "x300Filters"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_6
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z
    .line 186
    :cond_6
    const-string v0, "livePhotoAllZoom"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_7
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z
    .line 187
    :cond_7
    const-string v0, "livePhotoInPhoto"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_8
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    .line 188
    :cond_8
    const-string v0, "wheelZoom"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_9
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    .line 189
    :cond_9
    const-string v0, "livePhotoFilter"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_a
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z
    .line 190
    :cond_a
    const-string v0, "backPortraitFlash"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_b
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->backPortraitFlash:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->backPortraitFlash:Z
    .line 191
    :cond_b
    const-string v0, "movieLutExt"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_c
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z
    .line 192
    :cond_c
    const-string v0, "movieBlur4k"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_d
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z
    .line 193
    :cond_d
    const-string v0, "force4k"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_e
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z
    .line 194
    :cond_e
    const-string v0, "force4k120"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_f
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k120:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k120:Z
    .line 195
    :cond_f
    const-string v0, "force4k60lut"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_10
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k60lut:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k60lut:Z
    .line 196
    :cond_10
    const-string v0, "log30lut"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_11
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z
    .line 197
    :cond_11
    const-string v0, "forceZoom4k60"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_12
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceZoom4k60:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceZoom4k60:Z
    .line 198
    :cond_12
    const-string v0, "colorMergeStyle"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_13
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->colorMergeStyle:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->colorMergeStyle:Z
    .line 199
    :cond_13
    const-string v0, "livePhotoVideoP3"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_14
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoVideoP3:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoVideoP3:Z
    .line 200
    :cond_14
    const-string v0, "xdrFullScene"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_15
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->xdrFullScene:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->xdrFullScene:Z
    .line 201
    :cond_15
    const-string v0, "motionTrack4k60"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_16
    const-string v0, "motionTrack4k60"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->motionTrack4k60:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->motionTrack4k60:Z
    .line 202
    :cond_16
    const-string v0, "miniVlogAI"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_17
    const-string v0, "miniVlogAI"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->miniVlogAI:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->miniVlogAI:Z
    .line 203
    :cond_17
    const-string v0, "blurCoverAnimation"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_18
    const-string v0, "blurCoverAnimation"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->blurCoverAnimation:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->blurCoverAnimation:Z
    .line 204
    :cond_18
    const-string v0, "lowBatteryFlashV2"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_19
    const-string v0, "lowBatteryFlashV2"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->lowBatteryFlashV2:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->lowBatteryFlashV2:Z
    .line 205
    :cond_19
    const-string v0, "forcePolaroid"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_1a
    const-string v0, "forcePolaroid"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forcePolaroid:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forcePolaroid:Z
    .line 206
    :cond_1a
    const-string v0, "live4k60"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_1b
    const-string v0, "live4k60"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->live4k60:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->live4k60:Z
    .line 207
    :cond_1b
    const-string v0, "frontAlgoOff"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_1c
    const-string v0, "frontAlgoOff"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z
    .line 208
    :cond_1c
    const-string v0, "ai200mp"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_1d
    const-string v0, "ai200mp"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z
    .line 209
    :cond_1d
    const-string v0, "debugLog"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_1e
    const-string v0, "debugLog"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    .line 210
    :cond_1e
    const-string v0, "portraitHidden"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_1f
    const-string v0, "portraitHidden"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->portraitHidden:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->portraitHidden:Z
    .line 211
    :cond_1f
    const-string v0, "sysAppHidden"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_20
    const-string v0, "sysAppHidden"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAppHidden:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAppHidden:Z
    .line 212
    :cond_20
    const-string v0, "sysSpatial"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_21
    const-string v0, "sysSpatial"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z
    .line 213
    :cond_21
    const-string v0, "sysHolo"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_22
    const-string v0, "sysHolo"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z
    .line 214
    :cond_22
    const-string v0, "sysAudioExt"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_23
    const-string v0, "sysAudioExt"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z
    .line 215
    :cond_23
    const-string v0, "sysSla"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_24
    const-string v0, "sysSla"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z
    .line 216
    :cond_24
    const-string v0, "sysArtpp"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_25
    const-string v0, "sysArtpp"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z
    .line 217
    :cond_25
    const-string v0, "spoofModel"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_26
    const-string v0, "spoofModel"
    iget-object v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;
    .line 218
    :cond_26
    const-string v0, "forceCN"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_27
    const-string v0, "forceCN"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceCN:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceCN:Z
    .line 219
    :cond_27
    const-string v0, "engineeringMode"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_28
    const-string v0, "engineeringMode"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->engineeringMode:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->engineeringMode:Z
    .line 220
    :cond_28
    const-string v0, "fakeBatchTime"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_29
    const-string v0, "fakeBatchTime"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->fakeBatchTime:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->fakeBatchTime:Z
    .line 221
    :cond_29
    const-string v0, "batchTimeValue"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_2a
    const-string v0, "batchTimeValue"
    iget v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->batchTimeValue:I
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->batchTimeValue:I
    .line 222
    :cond_2a
    const-string v0, "watermarkAll"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_wm_all
    const-string v0, "watermarkAll"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z
    :cond_wm_all
    const-string v0, "watermarkModel"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_wm_model
    const-string v0, "watermarkModel"
    iget-object v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;
    :cond_wm_model
    const-string v0, "nativePalette"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_native_palette
    const-string v0, "nativePalette"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z
    :cond_native_palette
    const-string v0, "cameraSense"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_camera_sense
    const-string v0, "cameraSense"
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z
    :cond_camera_sense
    const-string v0, "props"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p1
    if-eqz p1, :cond_2b
    .line 224
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    .line 225
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :cond_2b
    .line 226
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    .line 227
    iget-object v2, p0, Lcom/vivo/camera/unlock/UnlockConfig;->extraProps:Ljava/util/Map;
    const-string v3, ""
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :goto_0
    :cond_2b
    return-void
.end method
.method private static applyPrefs(Lcom/vivo/camera/unlock/UnlockConfig;Landroid/content/SharedPreferences;)Z
    .locals 4
    const/4 v0, 0x0
    const/4 v2, 0x1
    const-string v1, "video_pro"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_video_pro
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    move v0, v2
:cond_video_pro
    const-string v1, "log_mode"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_log_mode
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z
    move v0, v2
:cond_log_mode
    const-string v1, "humanities"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_humanities
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z
    move v0, v2
:cond_humanities
    const-string v1, "humanities_film_style"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_humanities_film_style
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    move v0, v2
:cond_humanities_film_style
    const-string v1, "super_panorama"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_super_panorama
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z
    move v0, v2
:cond_super_panorama
    const-string v1, "photo_classic_movie"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_photo_classic_movie
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z
    move v0, v2
:cond_photo_classic_movie
    const-string v1, "x300_filters"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_x300_filters
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z
    move v0, v2
:cond_x300_filters
    const-string v1, "livephoto_all_zoom"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_livephoto_all_zoom
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z
    move v0, v2
:cond_livephoto_all_zoom
    const-string v1, "livephoto_in_photo"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_livephoto_in_photo
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    move v0, v2
:cond_livephoto_in_photo
    const-string v1, "wheel_zoom"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_wheel_zoom
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    move v0, v2
:cond_wheel_zoom
    const-string v1, "livephoto_filter"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_livephoto_filter
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z
    move v0, v2
:cond_livephoto_filter
    const-string v1, "back_portrait_flash"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_back_portrait_flash
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->backPortraitFlash:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->backPortraitFlash:Z
    move v0, v2
:cond_back_portrait_flash
    const-string v1, "movie_lut_ext"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_movie_lut_ext
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z
    move v0, v2
:cond_movie_lut_ext
    const-string v1, "movie_blur_4k"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_movie_blur_4k
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z
    move v0, v2
:cond_movie_blur_4k
    const-string v1, "force_4k_lut"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_force_4k_lut
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z
    move v0, v2
:cond_force_4k_lut
    const-string v1, "force_4k120"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_force_4k120
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k120:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k120:Z
    move v0, v2
:cond_force_4k120
    const-string v1, "force_4k60_lut"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_force_4k60_lut
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k60lut:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k60lut:Z
    move v0, v2
:cond_force_4k60_lut
    const-string v1, "log_30_lut"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_log_30_lut
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z
    move v0, v2
:cond_log_30_lut
    const-string v1, "force_zoom_4k60"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_force_zoom_4k60
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceZoom4k60:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceZoom4k60:Z
    move v0, v2
:cond_force_zoom_4k60
    const-string v1, "color_merge_style"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_color_merge_style
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->colorMergeStyle:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->colorMergeStyle:Z
    move v0, v2
:cond_color_merge_style
    const-string v1, "livephoto_video_p3"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_livephoto_video_p3
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoVideoP3:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoVideoP3:Z
    move v0, v2
:cond_livephoto_video_p3
    const-string v1, "xdr_full_scene"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_xdr_full_scene
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->xdrFullScene:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->xdrFullScene:Z
    move v0, v2
:cond_xdr_full_scene
    const-string v1, "motion_track_4k60"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_motion_track_4k60
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->motionTrack4k60:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->motionTrack4k60:Z
    move v0, v2
:cond_motion_track_4k60
    const-string v1, "minivlog_ai"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_minivlog_ai
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->miniVlogAI:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->miniVlogAI:Z
    move v0, v2
:cond_minivlog_ai
    const-string v1, "blur_cover_animation"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_blur_cover_animation
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->blurCoverAnimation:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->blurCoverAnimation:Z
    move v0, v2
:cond_blur_cover_animation
    const-string v1, "low_battery_flash_v2"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_low_battery_flash_v2
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->lowBatteryFlashV2:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->lowBatteryFlashV2:Z
    move v0, v2
:cond_low_battery_flash_v2
    const-string v1, "force_polaroid"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_force_polaroid
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forcePolaroid:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forcePolaroid:Z
    move v0, v2
:cond_force_polaroid
    const-string v1, "live_4k60"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_live_4k60
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->live4k60:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->live4k60:Z
    move v0, v2
:cond_live_4k60
    const-string v1, "front_algo_off"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_front_algo_off
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z
    move v0, v2
:cond_front_algo_off
    const-string v1, "ai_200mp"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_ai_200mp
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z
    move v0, v2
:cond_ai_200mp
    const-string v1, "debug_log"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_debug_log
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    move v0, v2
:cond_debug_log
    const-string v1, "portrait_hidden"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_portrait_hidden
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->portraitHidden:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->portraitHidden:Z
    move v0, v2
:cond_portrait_hidden
    const-string v1, "sys_app_hidden"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_sys_app_hidden
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAppHidden:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAppHidden:Z
    move v0, v2
:cond_sys_app_hidden
    const-string v1, "sys_spatial"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_sys_spatial
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z
    move v0, v2
:cond_sys_spatial
    const-string v1, "sys_holo"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_sys_holo
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z
    move v0, v2
:cond_sys_holo
    const-string v1, "sys_audioext"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_sys_audioext
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z
    move v0, v2
:cond_sys_audioext
    const-string v1, "sys_sla"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_sys_sla
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z
    move v0, v2
:cond_sys_sla
    const-string v1, "sys_artpp"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_sys_artpp
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z
    move v0, v2
:cond_sys_artpp
    const-string v1, "spoof_model"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_spoof_model
    iget-object v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;
    move v0, v2
:cond_spoof_model
    const-string v1, "watermark_all"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_watermark_all
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z
    move v0, v2
:cond_watermark_all
    const-string v1, "watermark_model"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_watermark_model
    iget-object v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;
    move v0, v2
:cond_watermark_model
    const-string v1, "force_cn"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_force_cn
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceCN:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->forceCN:Z
    move v0, v2
:cond_force_cn
    const-string v1, "engineering"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_engineering
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->engineeringMode:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->engineeringMode:Z
    move v0, v2
:cond_engineering
    const-string v1, "fake_batch"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_fake_batch
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->fakeBatchTime:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->fakeBatchTime:Z
    move v0, v2
:cond_fake_batch
    const-string v1, "native_palette"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_native_palette
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z
    move v0, v2
:cond_native_palette
    const-string v1, "camera_sense"
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :cond_camera_sense
    iget-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, p0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z
    move v0, v2
:cond_camera_sense
    return v0
.end method
.method private static hasReload()Z
    .locals 4
    const/4 v0, 0x0
    .line 124
    :try_start_0
    const-class v1, Lde/robv/android/xposed/XSharedPreferences;
    const-string v2, "reload"
    new-array v3, v0, [Ljava/lang/Class;
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    if-eqz v1, :cond_0
    const/4 v0, 0x1
    :catchall_0
    :cond_0
    return v0
.end method
.method public static load()Lcom/vivo/camera/unlock/UnlockConfig;
    .locals 10
    .line 80
    new-instance v0, Lcom/vivo/camera/unlock/UnlockConfig;
    invoke-direct {v0}, Lcom/vivo/camera/unlock/UnlockConfig;-><init>()V
    .line 83
    sget-object v1, Lcom/vivo/camera/unlock/UnlockConfig;->JSON_PATHS:[Ljava/lang/String;
    array-length v2, v1
    const/4 v3, 0x0
    move v4, v3
    :goto_0
    const-string v5, "VivoCamUnlock"
    if-ge v4, v2, :cond_1
    aget-object v6, v1, v4
    .line 85
    :try_start_0
    new-instance v7, Ljava/io/File;
    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    .line 86
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z
    move-result v8
    if-eqz v8, :cond_0
    invoke-virtual {v7}, Ljava/io/File;->canRead()Z
    move-result v8
    if-eqz v8, :cond_0
    .line 87
    new-instance v8, Lorg/json/JSONObject;
    invoke-static {v7}, Lcom/vivo/camera/unlock/UnlockConfig;->readAll(Ljava/io/File;)Ljava/lang/String;
    move-result-object v7
    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static {v0, v8}, Lcom/vivo/camera/unlock/UnlockConfig;->applyJson(Lcom/vivo/camera/unlock/UnlockConfig;Lorg/json/JSONObject;)V
    .line 88
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "json:"
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    iput-object v7, v0, Lcom/vivo/camera/unlock/UnlockConfig;->source:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :goto_3
    :catchall_0
    move-exception v7
    .line 92
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "read json "
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, " failed: "
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :cond_0
    add-int/lit8 v4, v4, 0x1
    goto :goto_0
    .line 97
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/vivo/camera/unlock/UnlockConfig;->hasReload()Z
    move-result v1
    if-eqz v1, :cond_2
    .line 98
    new-instance v1, Lde/robv/android/xposed/XSharedPreferences;
    const-string v2, "com.vivo.camera.unlock"
    const-string v4, "config_x90v1"
    invoke-direct {v1, v2, v4}, Lde/robv/android/xposed/XSharedPreferences;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    .line 99
    invoke-virtual {v1}, Lde/robv/android/xposed/XSharedPreferences;->reload()Z
    .line 100
    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/UnlockConfig;->applyPrefs(Lcom/vivo/camera/unlock/UnlockConfig;Landroid/content/SharedPreferences;)Z
    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1
    goto :goto_1
    :catchall_1
    move-exception v1
    .line 103
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "read XSharedPreferences failed: "
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :cond_2
    :goto_1
    if-nez v3, :cond_3
    .line 107
    :try_start_2
    invoke-static {}, Lcom/vivo/camera/unlock/UnlockConfig;->hasReload()Z
    move-result v1
    if-eqz v1, :cond_3
    .line 108
    new-instance v1, Lde/robv/android/xposed/XSharedPreferences;
    new-instance v2, Ljava/io/File;
    const-string v4, "/data/data/com.vivo.camera.unlock/shared_prefs/config_x90v1.xml"
    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-direct {v1, v2}, Lde/robv/android/xposed/XSharedPreferences;-><init>(Ljava/io/File;)V
    .line 109
    invoke-virtual {v1}, Lde/robv/android/xposed/XSharedPreferences;->reload()Z
    .line 110
    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/UnlockConfig;->applyPrefs(Lcom/vivo/camera/unlock/UnlockConfig;Landroid/content/SharedPreferences;)Z
    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2
    goto :goto_2
    :catchall_2
    move-exception v1
    .line 113
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "read prefs file failed: "
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :cond_3
    :goto_2
    if-eqz v3, :cond_4
    .line 117
    const-string v1, "xsharedprefs"
    iput-object v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->source:Ljava/lang/String;
    :cond_4
    :goto_3
    const/4 v1, 0x0
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAppHidden:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z
    iput-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->sysHifi:Z
    return-object v0
.end method
.method private static readAll(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
    .line 233
    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    .line 235
    :try_start_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;
    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v1, 0x2000
    .line 236
    new-array v1, v1, [B
    .line 238
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I
    move-result v2
    if-lez v2, :cond_0
    const/4 v3, 0x0
    .line 239
    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :goto_0
    .line 241
    :cond_0
    new-instance v1, Ljava/lang/String;
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    const-string v2, "UTF-8"
    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    .line 243
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    return-object v1
    :catchall_0
    move-exception p0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    .line 244
    throw p0
.end method
# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2
    .line 248
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "UnlockConfig{source="
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->source:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, ", videoPro="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", logMode="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", humanities="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", humanitiesFilmStyle="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", superPanorama="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", photoClassicMovie="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", livePhotoAllZoom="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", livePhotoInPhoto="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", wheelZoom="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->wheelZoom:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", movieLutExt="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", movieBlur4k="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", frontAlgoOff="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", ai200mp="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", watermarkAll="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", watermarkModel="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, ", nativePalette="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", cameraSense="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, ", debugLog="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string p0, "}"
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
