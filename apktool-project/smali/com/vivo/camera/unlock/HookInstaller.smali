.class public final Lcom/vivo/camera/unlock/HookInstaller;
.super Ljava/lang/Object;
.source "HookInstaller.java"


# static fields
.field private static final ENGINEERING_PROPS:[Ljava/lang/String;

.field private static final HUMAN_FILTER_ORDER:[Ljava/lang/String;

.field private static final HUMAN_STYLE_CODES:[Ljava/lang/String;

.field private static final HUMAN_STYLE_FILTER_IDS:[Ljava/lang/String;

.field private static final HUMAN_STYLE_ICON_REFS:[Ljava/lang/String;

.field private static final HUMAN_STYLE_LABELS:[Ljava/lang/String;

.field private static final HUMAN_STYLE_LABEL_RES:[Ljava/lang/String;

.field private static final INSTALLED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEY_HUMAN_COLOR_FILTER:Ljava/lang/String; = "pref_humanities_colorful_filter"

.field private static final KEY_HUMAN_COLOR_STYLE:Ljava/lang/String; = "pref_humanities_colorful_key"

.field private static final KEY_LIVE_PHOTO_UI:Ljava/lang/String; = "pre_camera_live_photo_ui_state"

.field private static final KEY_LIVE_PHOTO_UI_SOFT:Ljava/lang/String; = "pre_camera_live_photo_ui_soft_state"

.field private static final KEY_MORE_ORDER:Ljava/lang/String; = "pref_camera_mode_more_key"

.field private static final LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MODULE_LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NON_HUMAN_X300:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "[VivoCamUnlock]"

.field private static final X300_ICON_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/X300Icons/"

.field private static final X300_ICON_IDS:[Ljava/lang/String;

.field private static final X300_LUT_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/X300LUTs/"

.field static volatile cfg:Lcom/vivo/camera/unlock/UnlockConfig; = null

.field private static volatile s4kPreviewHooked:Z = false

.field private static volatile sCl:Ljava/lang/ClassLoader; = null

.field private static volatile sHeifSettingHooked:Z = false

.field private static volatile sHumanColorStyleHooked:Z = false

.field private static volatile sHumanPreferenceHooked:Z = false

.field private static sHumanStyleButtonFrame:Landroid/graphics/Bitmap; = null

.field private static final sHumanStyleButtonIcons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sHumanStyleIconHooked:Z = false

.field private static volatile sLastAutoMarkAt:J = 0x0L

.field private static volatile sLastAutoMarkFile:Ljava/lang/String; = ""

.field private static volatile sLivePhotoLutHooked:Z = false

.field private static volatile sLivePhotoOn:Z = false

.field private static volatile sLutResetHooked:Z = false

.field private static volatile sMoreHooksInstalled:Z = false

.field private static volatile sNightDreamLutHooked:Z = false

.field private static volatile sPolaroidFilterHooked:Z = false

.field private static volatile sSetting:Ljava/lang/Object; = null

.field private static volatile sVideoLogAutoMarkHooked:Z = false

.field private static volatile sVideoLogModeHint:Z = false

.field private static volatile sX300CaptureHooked:Z

.field private static volatile sX300DaoHooked:Z

.field private static final sX300IconCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sX300IconHooked:Z

.field private static volatile sX300LutHooked:Z


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 56
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    .line 57
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    .line 58
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/HookInstaller;->MODULE_LOGGED:Ljava/util/Set;

    .line 59
    const-string v12, "debug.aigc.test"

    const-string v13, "debug.aigc.mock"

    const-string v0, "debug.camera.mode.enable"

    const-string v1, "debug.movie.portrait.module.enable"

    const-string v2, "debug.video.enhance.v2"

    const-string v3, "debug.dolby.log.high.fps.enable"

    const-string v4, "debug.portrait.200mm"

    const-string v5, "debug.camera.debug.jovi"

    const-string v6, "debug.camera.dolby"

    const-string v7, "debug.camera.dolby.encode.enable"

    const-string v8, "debug.camera.dolby.switch.recording"

    const-string v9, "debug.camera.auto.video.hdr"

    const-string v10, "debug.camera.hdr.ten.plus"

    const-string v11, "debug.is8KEncoderOn"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/HookInstaller;->ENGINEERING_PROPS:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 718
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sNightDreamLutHooked:Z

    .line 832
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300DaoHooked:Z

    .line 1005
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300LutHooked:Z

    .line 1118
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300CaptureHooked:Z

    .line 1120
    const-string v13, "clear_blue"

    const-string v14, "stylecolor_humanities_black_and_white"

    const-string v1, "none"

    const-string v2, "humanity_life"

    const-string v3, "humanity_portrait"

    const-string v4, "humanity_street"

    const-string v5, "warm_light"

    const-string v6, "cold_shadow"

    const-string v7, "sunny"

    const-string v8, "ricoh_gr"

    const-string v9, "ricoh_positive"

    const-string v10, "cold_white"

    const-string v11, "humanities_fuji_nc"

    const-string v12, "positive"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_FILTER_ORDER:[Ljava/lang/String;

    .line 1126
    new-instance v1, Ljava/util/HashSet;

    const-string v2, "muted"

    const-string v3, "vibrant"

    const-string v4, "pack_film"

    const-string v5, "modern"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1127
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->NON_HUMAN_X300:Ljava/util/Set;

    .line 1128
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanPreferenceHooked:Z

    .line 1134
    const-string v8, "ricoh_positive"

    const-string v9, "cold_white"

    const-string v1, "humanity_life"

    const-string v2, "humanity_portrait"

    const-string v3, "humanity_street"

    const-string v4, "warm_light"

    const-string v5, "cold_shadow"

    const-string v6, "sunny"

    const-string v7, "ricoh_gr"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_FILTER_IDS:[Ljava/lang/String;

    .line 1138
    const-string v8, "17"

    const-string v9, "19"

    const-string v1, "16"

    const-string v2, "15"

    const-string v3, "14"

    const-string v4, "30"

    const-string v5, "31"

    const-string v6, "32"

    const-string v7, "13"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_CODES:[Ljava/lang/String;

    .line 1141
    const-string v8, "\u6d53\u90c1"

    const-string v9, "\u51b7\u767d"

    const-string v1, "\u4eba\u6587\u751f\u6d3b"

    const-string v2, "\u4eba\u6587\u8096\u50cf"

    const-string v3, "\u4eba\u6587\u8857\u5934"

    const-string v4, "\u6696\u5149"

    const-string v5, "\u51b7\u5f71"

    const-string v6, "\u6674\u5929"

    const-string v7, "\u8ffd\u5149"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_LABELS:[Ljava/lang/String;

    .line 1146
    const-string v8, "11"

    const-string v9, "0"

    const-string v1, "9"

    const-string v2, "9"

    const-string v3, "9"

    const-string v4, "1"

    const-string v5, "12"

    const-string v6, "3"

    const-string v7, "1"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_ICON_REFS:[Ljava/lang/String;

    .line 1150
    const-string v8, "polaroid_filter_fs_v4_text"

    const-string v9, "flash_color_cold_white_color"

    const/4 v1, 0x0

    const-string v2, "beauty_pf_humanistic"

    const/4 v3, 0x0

    const-string v4, "flash_color_warm_color"

    const/4 v5, 0x0

    const-string v6, "advanced_3a_hint_wb_fine"

    const/4 v7, 0x0

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_LABEL_RES:[Ljava/lang/String;

    .line 1155
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanColorStyleHooked:Z

    .line 1156
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleButtonIcons:Ljava/util/Map;

    .line 1768
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleIconHooked:Z

    .line 2011
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sLivePhotoLutHooked:Z

    .line 2111
    const-string v12, "muted"

    const-string v13, "vibrant"

    const-string v1, "humanity_life"

    const-string v2, "humanity_portrait"

    const-string v3, "humanity_street"

    const-string v4, "cold_shadow"

    const-string v5, "cold_white"

    const-string v6, "warm_light"

    const-string v7, "sunny"

    const-string v8, "pack_film"

    const-string v9, "ricoh_gr"

    const-string v10, "ricoh_positive"

    const-string v11, "modern"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->X300_ICON_IDS:[Ljava/lang/String;

    .line 2114
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sX300IconCache:Ljava/util/Map;

    .line 2115
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300IconHooked:Z

    .line 2691
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->s4kPreviewHooked:Z

    .line 2807
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sLutResetHooked:Z

    const/4 v1, 0x0

    .line 2808
    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sSetting:Ljava/lang/Object;

    .line 2977
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sPolaroidFilterHooked:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 41
    sput-boolean p0, Lcom/vivo/camera/unlock/HookInstaller;->sVideoLogModeHint:Z

    return p0
.end method

.method static synthetic access$100(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->onVideoMediaSaved(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static synthetic access$1000(Ljava/util/List;)V
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->sortPhotoFilterResult(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1100(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    invoke-static {p0, p1, p2, p3}, Lcom/vivo/camera/unlock/HookInstaller;->appendX300Filters(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1200(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->x300ApplyLutPath(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->extendHumanColorStyle(Ljava/lang/Object;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method static synthetic access$1400(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->currentHumanStyleCode(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->humanStyleFilterId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1700(Ljava/lang/String;)I
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->humanStyleX300Value(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Landroid/widget/ImageView;Ljava/lang/String;Landroid/content/Context;)Z
    .locals 0

    .line 41
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/HookInstaller;->applyHumanStyleIcon(Landroid/widget/ImageView;Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 0

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->humanStyleFramedButton(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$2000()Ljava/util/Set;
    .locals 1

    .line 41
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->NON_HUMAN_X300:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$2100()[Ljava/lang/String;
    .locals 1

    .line 41
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_FILTER_ORDER:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2200(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->xGetInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2300(I)I
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->x300CaptureValue(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->x300LutFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2500(Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->findX300Lut(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$2700(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->x300IconPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2800(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->x300LoadIcon(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2900()Z
    .locals 1

    .line 41
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->frontAlgoEnabled()Z

    move-result v0

    return v0
.end method

.method static synthetic access$300()Ljava/lang/ClassLoader;
    .locals 1

    .line 41
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method static synthetic access$3000()Z
    .locals 1

    .line 41
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->isDoubleOpen()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3102(Z)Z
    .locals 0

    .line 41
    sput-boolean p0, Lcom/vivo/camera/unlock/HookInstaller;->sLivePhotoOn:Z

    return p0
.end method

.method static synthetic access$3200()Ljava/util/Set;
    .locals 1

    .line 41
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->MODULE_LOGGED:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$400(I)I
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->humanitiesCaptureValue(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600()Ljava/util/Set;
    .locals 1

    .line 41
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$702(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 41
    sput-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sSetting:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/ClassLoader;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/HookInstaller;->tryInjectX300(Ljava/lang/ClassLoader;Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Ljava/util/List;)Z
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->isNormalPhotoFilterNames(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private static appendX300Filters(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)V
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ClassLoader;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v0, p3

    .line 2306
    invoke-static/range {p0 .. p0}, Lcom/vivo/camera/unlock/HookInstaller;->getCameraContext(Ljava/lang/ClassLoader;)Landroid/content/Context;

    move-result-object v29

    if-nez v29, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 2307
    :cond_0
    invoke-virtual/range {v29 .. v29}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 2308
    :goto_0
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 2309
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "id"

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 2312
    :try_start_0
    invoke-static {v5, v6}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 2313
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_1

    .line 2314
    check-cast v6, Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    goto :goto_1

    .line 2319
    :cond_2
    const-string v18, "muted"

    const-string v19, "vibrant"

    const-string v7, "humanity_life"

    const-string v8, "humanity_portrait"

    const-string v9, "humanity_street"

    const-string v10, "warm_light"

    const-string v11, "cold_shadow"

    const-string v12, "sunny"

    const-string v13, "ricoh_gr"

    const-string v14, "ricoh_positive"

    const-string v15, "cold_white"

    const-string v16, "pack_film"

    const-string v17, "modern"

    filled-new-array/range {v7 .. v19}, [Ljava/lang/String;

    move-result-object v31

    .line 2322
    const-string v18, "\u67d4\u7070"

    const-string v19, "\u6d53\u5f69"

    const-string v7, "\u4eba\u6587\u751f\u6d3b"

    const-string v8, "\u4eba\u6587\u8096\u50cf"

    const-string v9, "\u4eba\u6587\u8857\u5934"

    const-string v10, "\u6696\u5149"

    const-string v11, "\u51b7\u5f71"

    const-string v12, "\u6674\u5929"

    const-string v13, "\u8ffd\u5149"

    const-string v14, "\u6d53\u90c1"

    const-string v15, "\u51b7\u767d"

    const-string v16, "\u6495\u62c9\u7247"

    const-string v17, "\u5f53\u4ee3\u7535\u5f71"

    filled-new-array/range {v7 .. v19}, [Ljava/lang/String;

    move-result-object v30

    const/16 v7, 0xd

    .line 2325
    new-array v8, v7, [I

    fill-array-data v8, :array_0

    .line 2326
    new-array v9, v7, [I

    fill-array-data v9, :array_1

    .line 2327
    new-array v10, v7, [I

    fill-array-data v10, :array_2

    .line 2328
    const-string v22, "fun_filter_string_v31_portrait3"

    const-string v23, "bright_colors"

    const-string v11, "mini_vlog_music_shenghuo"

    const-string v12, "beauty_pf_humanistic"

    const-string v13, "beauty_pf_street"

    const-string v14, "flash_color_warm_color"

    const-string v15, "flash_color_cold_white_color"

    const-string v16, "advanced_3a_hint_wb_fine"

    const-string v17, "new_filter_name_old_dream"

    const-string v18, "polaroid_filter_fs_v4_text"

    const-string v19, "flash_color_cold_white_color"

    const-string v20, "pack_film"

    const-string v21, "new_filter_name_classicmovie"

    filled-new-array/range {v11 .. v23}, [Ljava/lang/String;

    move-result-object v26

    .line 2333
    const-string v23, "hyaline"

    const-string v24, "yummy"

    const-string v12, "classic_film"

    const-string v13, "old_dream"

    const-string v14, "asakusa"

    const-string v15, "provence"

    const-string v16, "cyberpunk"

    const-string v17, "old_dream"

    const-string v18, "feeling"

    const-string v19, "rosa"

    const-string v20, "clearsky"

    const-string v21, "retro_film"

    const-string v22, "classicmovie"

    filled-new-array/range {v12 .. v24}, [Ljava/lang/String;

    move-result-object v27

    .line 2336
    const-string v13, "stylecolor_humanities_black_and_white"

    invoke-interface {v3, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    const/4 v14, 0x0

    if-nez v13, :cond_3

    .line 2337
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_3

    .line 2338
    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    :cond_3
    move v15, v14

    move/from16 v25, v15

    :goto_2
    if-ge v15, v7, :cond_7

    .line 2342
    aget-object v7, v27, v15

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_4

    move-object v7, v13

    .line 2350
    :cond_4
    const-string v14, "selectMaskResID"

    const-string v1, "drawableType"

    move-object/from16 v18, v3

    const-string v3, "nameResID"

    const-string v4, "drawableID"

    if-eqz v7, :cond_5

    .line 2352
    :try_start_1
    invoke-static {v7, v4}, Lcom/vivo/camera/unlock/HookInstaller;->xGetInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v22, v8

    .line 2353
    :try_start_2
    invoke-static {v7, v1}, Lcom/vivo/camera/unlock/HookInstaller;->xGetInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v23, v9

    .line 2354
    :try_start_3
    invoke-static {v7, v3}, Lcom/vivo/camera/unlock/HookInstaller;->xGetInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2355
    :try_start_4
    invoke-static {v7, v14}, Lcom/vivo/camera/unlock/HookInstaller;->xGetInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_1
    move-object/from16 v23, v9

    goto :goto_3

    :catchall_2
    move-object/from16 v22, v8

    move-object/from16 v23, v9

    const/4 v5, 0x0

    :goto_3
    const/4 v8, 0x2

    :catchall_3
    const/4 v9, 0x0

    :catchall_4
    const/4 v7, 0x0

    goto :goto_4

    :cond_5
    move-object/from16 v22, v8

    move-object/from16 v23, v9

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    :goto_4
    move-object/from16 v24, v10

    if-eqz v2, :cond_6

    .line 2360
    aget-object v10, v26, v15

    if-eqz v10, :cond_6

    .line 2361
    const-string v11, "string"

    invoke-virtual/range {v29 .. v29}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v10, v11, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    if-eqz v10, :cond_6

    move v9, v10

    :cond_6
    const/4 v10, 0x0

    .line 2366
    new-array v11, v10, [Ljava/lang/Object;

    move-object/from16 v12, p1

    invoke-static {v12, v11}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 2367
    aget-object v10, v31, v15

    invoke-static {v11, v6, v10}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2368
    const-string v10, "name"

    move-object/from16 v28, v2

    aget-object v2, v30, v15

    invoke-static {v11, v10, v2}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2369
    invoke-static {v11, v3, v9}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2370
    const-string v2, "itemType"

    const/4 v3, 0x2

    invoke-static {v11, v2, v3}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2371
    invoke-static {v11, v1, v8}, Lcom/vivo/camera/unlock/HookInstaller;->xSetIntOpt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2372
    invoke-static {v11, v4, v5}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2373
    invoke-static {v11, v14, v7}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2374
    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, p2

    invoke-static {v2, v1}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2375
    const-string v3, "filterValue"

    aget v4, v22, v15

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2376
    const-string v3, "defaultLevel"

    aget v4, v23, v15

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2377
    const-string v3, "currentLevel"

    aget v4, v23, v15

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2378
    const-string v3, "filterFrontValue"

    aget v4, v24, v15

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 2379
    const-string v3, "specialTitle"

    const-string v4, ""

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2380
    const-string v3, "extra"

    invoke-static {v11, v3, v1}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2381
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v14, v25

    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v15, v15, 0x1

    move/from16 v25, v14

    move-object/from16 v3, v18

    move-object/from16 v8, v22

    move-object/from16 v9, v23

    move-object/from16 v10, v24

    move-object/from16 v2, v28

    const/16 v7, 0xd

    goto/16 :goto_2

    :cond_7
    move/from16 v14, v25

    .line 2384
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 filters appended: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x8b9
        0x8b8
        0x8b7
        0x1457
        0x1463
        0xeb
        0x8b6
        0x8ba
        0x8bc
        0x91e
        0xca
        0xc9
        0xc8
    .end array-data

    :array_1
    .array-data 4
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x50
        0x64
        0x64
        0x64
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0x0
        0x1457
        0x1463
        0xeb
        0x8b6
        0x8ba
        0x8bc
        0x91e
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static applyHumanStyleIcon(Landroid/widget/ImageView;Ljava/lang/String;Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1436
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->humanStyleFilterId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 1438
    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->x300IconPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1442
    invoke-static {v1, p1}, Lcom/vivo/camera/unlock/HookInstaller;->x300LoadIcon(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1444
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 1449
    :cond_0
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->nativeHumanStyleImageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 1453
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "drawable"

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, v3, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    .line 1455
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    move v0, v2

    :cond_1
    return v0
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    .line 3495
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v1, 0x1

    .line 3496
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 3497
    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method private static callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 3504
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 3505
    const-string p0, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static currentHumanStyleCode(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 1462
    const-string v0, "pref_humanities_colorful_key"

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 1467
    :try_start_0
    const-string v2, "findCameraPreferenceFromKey"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_0

    .line 1472
    :try_start_1
    const-string v3, "findListPreferenceFromKey"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v3, v0}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_0
    if-eqz v2, :cond_1

    .line 1480
    :try_start_2
    const-string p0, "getValue"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1481
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_1
    return-object v1
.end method

.method private static ensureCfg()V
    .locals 2

    .line 3051
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-nez v0, :cond_1

    .line 3052
    const-class v0, Lcom/vivo/camera/unlock/HookInstaller;

    monitor-enter v0

    .line 3053
    :try_start_0
    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-nez v1, :cond_0

    .line 3054
    invoke-static {}, Lcom/vivo/camera/unlock/UnlockConfig;->load()Lcom/vivo/camera/unlock/UnlockConfig;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    .line 3056
    :cond_0
    monitor-exit v0

    goto :goto_1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private static extendHumanColorStyle(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1488
    const-string v1, "mOriginalEntries"

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 1489
    const-string v3, "mOriginalEntryValues"

    invoke-static {v0, v3}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    if-eqz v2, :cond_1f

    if-eqz v4, :cond_1f

    .line 1490
    array-length v5, v2

    array-length v6, v4

    if-ne v5, v6, :cond_1f

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v6, :cond_1

    .line 1494
    const-string v9, "16"

    aget-object v10, v4, v8

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    if-ge v8, v5, :cond_0

    const-string v9, "\u4eba\u6587\u751f\u6d3b"

    aget-object v10, v2, v8

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1f

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1498
    :cond_1
    const-string v5, "mOriginalEntriesIds"

    invoke-static {v0, v5}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 1499
    const-string v9, "mOriginalIconIds"

    invoke-static {v0, v9}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [I

    .line 1500
    const-string v11, "mOriginalScendIconIds"

    invoke-static {v0, v11}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    .line 1501
    const-string v13, "mSelectedEntries"

    invoke-static {v0, v13}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Ljava/lang/String;

    if-eqz v8, :cond_2

    .line 1502
    array-length v15, v8

    if-eq v15, v6, :cond_2

    const/4 v8, 0x0

    :cond_2
    if-eqz v10, :cond_3

    .line 1505
    array-length v15, v10

    if-eq v15, v6, :cond_3

    const/4 v10, 0x0

    :cond_3
    if-eqz v12, :cond_4

    .line 1508
    array-length v15, v12

    if-eq v15, v6, :cond_4

    const/4 v12, 0x0

    :cond_4
    if-eqz v14, :cond_5

    .line 1511
    array-length v15, v14

    if-eq v15, v6, :cond_5

    const/4 v14, 0x0

    .line 1515
    :cond_5
    invoke-static/range {p1 .. p1}, Lcom/vivo/camera/unlock/HookInstaller;->getCameraContext(Ljava/lang/ClassLoader;)Landroid/content/Context;

    move-result-object v15

    if-nez v15, :cond_6

    const/4 v7, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto :goto_1

    :cond_6
    const/16 v16, 0x0

    .line 1516
    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    .line 1517
    invoke-virtual {v15}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    :goto_1
    move-object/from16 v17, v2

    .line 1518
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_CODES:[Ljava/lang/String;

    array-length v2, v2

    move-object/from16 v18, v4

    add-int v4, v2, v6

    move-object/from16 v19, v8

    .line 1521
    new-array v8, v4, [Ljava/lang/String;

    move-object/from16 v20, v10

    .line 1522
    new-array v10, v4, [Ljava/lang/String;

    move-object/from16 v21, v12

    if-nez v19, :cond_7

    const/4 v12, 0x0

    goto :goto_2

    .line 1523
    :cond_7
    new-array v12, v4, [I

    :goto_2
    move-object/from16 v22, v14

    if-nez v20, :cond_8

    const/4 v14, 0x0

    goto :goto_3

    .line 1524
    :cond_8
    new-array v14, v4, [I

    :goto_3
    move-object/from16 v23, v13

    if-nez v21, :cond_9

    const/4 v13, 0x0

    goto :goto_4

    .line 1525
    :cond_9
    new-array v13, v4, [I

    :goto_4
    move-object/from16 v24, v11

    if-nez v22, :cond_a

    const/4 v11, 0x0

    goto :goto_5

    .line 1526
    :cond_a
    new-array v11, v4, [Ljava/lang/String;

    :goto_5
    if-lez v6, :cond_b

    if-eqz v20, :cond_b

    move/from16 v25, v16

    goto :goto_6

    :cond_b
    const/16 v25, -0x1

    :goto_6
    move/from16 p1, v4

    move/from16 v4, v16

    :goto_7
    if-ge v4, v2, :cond_15

    .line 1530
    sget-object v26, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_LABELS:[Ljava/lang/String;

    aget-object v26, v26, v4

    aput-object v26, v8, v4

    .line 1531
    sget-object v26, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_CODES:[Ljava/lang/String;

    aget-object v26, v26, v4

    aput-object v26, v10, v4

    if-eqz v12, :cond_d

    .line 1534
    sget-object v26, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_LABEL_RES:[Ljava/lang/String;

    move/from16 v27, v2

    aget-object v2, v26, v4

    if-eqz v7, :cond_c

    if-eqz v2, :cond_c

    move/from16 v26, v4

    .line 1536
    const-string v4, "string"

    invoke-virtual {v7, v2, v4, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    goto :goto_8

    :cond_c
    move/from16 v26, v4

    move/from16 v2, v16

    .line 1538
    :goto_8
    aput v2, v12, v26

    goto :goto_9

    :cond_d
    move/from16 v27, v2

    move/from16 v26, v4

    :goto_9
    if-eqz v14, :cond_12

    if-ltz v25, :cond_e

    if-eqz v20, :cond_e

    .line 1541
    aget v29, v20, v25

    goto :goto_a

    :cond_e
    move/from16 v29, v16

    :goto_a
    move/from16 v4, v16

    :goto_b
    if-ge v4, v6, :cond_11

    if-eqz v20, :cond_f

    .line 1543
    sget-object v28, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_ICON_REFS:[Ljava/lang/String;

    aget-object v2, v28, v26

    move/from16 v28, v4

    aget-object v4, v18, v28

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1544
    aget v29, v20, v28

    goto :goto_c

    :cond_f
    move/from16 v28, v4

    :cond_10
    add-int/lit8 v28, v28, 0x1

    move/from16 v4, v28

    goto :goto_b

    .line 1548
    :cond_11
    :goto_c
    aput v29, v14, v26

    :cond_12
    if-eqz v13, :cond_13

    .line 1551
    aput v16, v13, v26

    :cond_13
    if-eqz v11, :cond_14

    .line 1554
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_LABELS:[Ljava/lang/String;

    aget-object v2, v2, v26

    aput-object v2, v11, v26

    :cond_14
    add-int/lit8 v26, v26, 0x1

    move/from16 v4, v26

    move/from16 v2, v27

    goto :goto_7

    :cond_15
    move/from16 v27, v2

    move/from16 v2, v16

    :goto_d
    if-ge v2, v6, :cond_1a

    add-int v4, v27, v2

    .line 1559
    aget-object v7, v17, v2

    aput-object v7, v8, v4

    .line 1560
    aget-object v7, v18, v2

    aput-object v7, v10, v4

    if-eqz v12, :cond_16

    .line 1562
    aget v7, v19, v2

    aput v7, v12, v4

    :cond_16
    if-eqz v14, :cond_17

    .line 1565
    aget v7, v20, v2

    aput v7, v14, v4

    :cond_17
    if-eqz v13, :cond_18

    .line 1568
    aget v7, v21, v2

    aput v7, v13, v4

    :cond_18
    if-eqz v11, :cond_19

    .line 1571
    aget-object v7, v22, v2

    aput-object v7, v11, v4

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 1574
    :cond_1a
    invoke-static {v0, v1, v8}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1575
    invoke-static {v0, v3, v10}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v12, :cond_1b

    .line 1577
    invoke-static {v0, v5, v12}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1b
    if-eqz v14, :cond_1c

    .line 1580
    invoke-static {v0, v9, v14}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1c
    if-eqz v13, :cond_1d

    move-object/from16 v1, v24

    .line 1583
    invoke-static {v0, v1, v13}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1d
    if-eqz v11, :cond_1e

    move-object/from16 v1, v23

    .line 1586
    invoke-static {v0, v1, v11}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1588
    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    move/from16 v2, v16

    new-array v2, v2, [Ljava/lang/Class;

    const-string v2, "loadLoaclDataItems"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 1589
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1590
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1591
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz v0, :cond_1f

    .line 1592
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "human color style extended -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " entries"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    :goto_0
    if-eqz p0, :cond_0

    .line 3483
    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 3485
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 3487
    :catchall_0
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private static findX300Lut(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 2099
    const-string v1, "filter_\\d+\\.png"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2102
    new-instance v1, Ljava/io/File;

    const-string v2, "/sdcard/Download/DSH-Go/X300LUTs/"

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2103
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2106
    new-instance v1, Ljava/io/File;

    const-string v2, "/sdcard/Download/"

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2107
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_1

    :cond_0
    move-object v1, v0

    :cond_1
    return-object v1
.end method

.method private static frontAlgoEnabled()Z
    .locals 1

    .line 2451
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v0, :cond_0

    .line 2452
    iget-boolean v0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static getCameraContext(Ljava/lang/ClassLoader;)Landroid/content/Context;
    .locals 4

    const/4 v0, 0x0

    .line 2258
    :try_start_0
    const-string v1, "com.android.camera.globalclass.AndroidContext"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 2259
    const-string v1, "instance"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2260
    const-string v3, "get"

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2261
    instance-of v1, p0, Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 2262
    check-cast p0, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method private static hook4kPreviewSize()V
    .locals 3

    .line 2699
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->s4kPreviewHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2702
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->s4kPreviewHooked:Z

    .line 2704
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingCameraCharacteristicsManager"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2705
    const-string v1, "getPreviewSize"

    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$45;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/HookInstaller$45;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2741
    const-string v0, "4K LUT preview size hook installed"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2743
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook 4k preview failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookAi200mp(Ljava/util/List;)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2510
    :try_start_0
    const-string v1, "com.android.camera.featureconfig.FeatureConfig_common"

    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 2511
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 2512
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2513
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    move-object v2, p0

    .line 2519
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2521
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_2
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 2522
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    .line 2523
    const-string v7, "isSupportAI200MP"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "isSupport200MP"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2524
    :cond_1
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_2

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_2

    .line 2525
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v0

    const-class v8, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v7, v8, :cond_2

    .line 2527
    :try_start_2
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$41;

    invoke-direct {v7, v6}, Lcom/vivo/camera/unlock/HookInstaller$41;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v1, v1, 0x1

    :catchall_1
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :catchall_2
    :cond_3
    goto :goto_1

    :cond_4
    if-lez v1, :cond_5

    .line 2556
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ai-200mp hooks: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_5
    return v1
.end method

.method private static hookAlwaysFalse(Ljava/util/List;Ljava/lang/String;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 2483
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2485
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 2486
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v6, v7, :cond_0

    .line 2488
    :try_start_1
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$40;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$40;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    :catchall_0
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return v1
.end method

.method private static hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p0, :cond_2

    .line 3139
    :try_start_0
    const-class v2, Ljava/lang/Object;

    if-eq p0, v2, :cond_2

    .line 3140
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 3141
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_0

    .line 3142
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$53;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$53;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3139
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 3151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hookAudioBool "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    if-nez v1, :cond_3

    .line 3153
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "audiofx method not found: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method private static hookAudioInt(Ljava/lang/Class;Ljava/lang/String;I)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I)I"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p0, :cond_2

    .line 3160
    :try_start_0
    const-class v2, Ljava/lang/Object;

    if-eq p0, v2, :cond_2

    .line 3161
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 3162
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_0

    .line 3163
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$54;

    invoke-direct {v6, p2}, Lcom/vivo/camera/unlock/HookInstaller$54;-><init>(I)V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3160
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 3172
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "hookAudioInt "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    if-nez v1, :cond_3

    .line 3174
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "audiofx int method not found: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method private static hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;",
            "Ljava/lang/String;",
            "Z)I"
        }
    .end annotation

    .line 3423
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 3425
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 3426
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_0

    .line 3427
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v7, :cond_0

    .line 3429
    :try_start_1
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$65;

    invoke-direct {v7, p1, p2}, Lcom/vivo/camera/unlock/HookInstaller$65;-><init>(Ljava/lang/String;Z)V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catchall_0
    move-exception v6

    .line 3444
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "hookMethod "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "#"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return v1
.end method

.method private static hookByNameTrue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)I
    .locals 9

    .line 3115
    const-string v0, "#"

    const/4 v1, 0x0

    .line 3117
    :try_start_0
    invoke-static {p0, v1, p2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v2, v1

    :goto_0
    if-eqz p2, :cond_2

    .line 3118
    :try_start_1
    const-class v3, Ljava/lang/Object;

    if-eq p2, v3, :cond_2

    .line 3119
    invoke-virtual {p2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 3120
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_0

    .line 3121
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$52;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/HookInstaller$52;-><init>()V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 3118
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_2

    :catchall_1
    move-exception p2

    move v2, v1

    .line 3130
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "hookByNameTrue "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " failed: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    if-nez v2, :cond_3

    .line 3132
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "settings method not found: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v2
.end method

.method private static hookFeatureConfigCreation(Ljava/lang/ClassLoader;)V
    .locals 4

    const/4 v0, 0x0

    .line 333
    :try_start_0
    const-string v1, "com.android.camera.featureconfig.configuration.loader.FeatureConfig_MEAT"

    .line 334
    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$5;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/HookInstaller$5;-><init>()V

    .line 333
    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 345
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook FeatureConfig_MEAT constructor failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 348
    :goto_0
    :try_start_1
    const-string v1, "com.android.camera.featureconfig.FeatureConfig"

    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 349
    const-string v0, "tryCreateInstance"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$6;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$6;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook FeatureConfig failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private static hookFilterCollectionTrigger(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    .line 2411
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 2413
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2414
    const-string v4, "getFilterCollectionType"

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v4, v5, :cond_0

    .line 2416
    :try_start_1
    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$38;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/HookInstaller$38;-><init>()V

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return-void
.end method

.method private static hookFilterPatchPoints(Ljava/lang/ClassLoader;)V
    .locals 4

    .line 2391
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingSupportManager"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 2392
    const-string v0, "resetFilters"

    const-string v2, "resetMovieLut"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    .line 2393
    aget-object v2, v0, v1

    .line 2394
    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$37;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$37;-><init>()V

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2404
    :cond_0
    const-string p0, "hooked filter list patch points"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 2406
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook SettingSupportManager failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private static hookForce4k120(Ljava/util/List;)I
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2755
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v1, v0

    :goto_0
    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2756
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 2757
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_1

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_1

    .line 2758
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v0

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_1

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    const/4 v8, 0x1

    aget-object v7, v7, v8

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_1

    .line 2761
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    .line 2762
    const-string v8, "videoAdvancedSupportUpFrameRate"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 2763
    const-string v9, "videoAdvancedSupportUpQuality"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v8, :cond_0

    if-eqz v9, :cond_1

    .line 2767
    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "#"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "#2#120"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2768
    sget-object v10, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    invoke-interface {v10, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 2771
    new-instance v9, Lcom/vivo/camera/unlock/HookInstaller$46;

    invoke-direct {v9, v8, v7}, Lcom/vivo/camera/unlock/HookInstaller$46;-><init>(ZLjava/lang/String;)V

    invoke-static {v6, v9}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    goto/16 :goto_0

    .line 2800
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "4K120 hook installed on "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " methods"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move v1, v0

    .line 2802
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hook 4k120 failed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_3
    return v1
.end method

.method private static hookForce4kSupport(Ljava/util/List;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 2640
    const-string v0, "#"

    const/4 v1, 0x0

    .line 2642
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v2, v1

    :goto_0
    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Class;

    .line 2643
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_1

    aget-object v7, v4, v6

    .line 2644
    const-string v8, "isNeedVideoFB"

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    const/4 v9, 0x1

    if-lt v8, v9, :cond_0

    .line 2645
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_0

    .line 2648
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2649
    sget-object v9, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 2652
    new-instance v8, Lcom/vivo/camera/unlock/HookInstaller$44;

    invoke-direct {v8}, Lcom/vivo/camera/unlock/HookInstaller$44;-><init>()V

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    goto :goto_0

    .line 2677
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "force 4K/FB hook installed on "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " methods"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move v2, v1

    .line 2679
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook force4kSupport failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 2682
    :goto_3
    :try_start_2
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz p0, :cond_3

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z

    if-eqz p0, :cond_3

    .line 2683
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hook4kPreviewSize()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception p0

    .line 2686
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook 4k preview call failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    :goto_4
    return v2
.end method

.method private static hookFrontAlgoOff(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 2436
    const-string v0, "isNeedPostAlgoProcessDisabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookFrontBool(Ljava/util/List;Ljava/lang/String;I)I

    move-result v0

    const-string v2, "isSupportDoFaceDistortionAlgo"

    .line 2437
    invoke-static {p0, v2, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookFrontBool(Ljava/util/List;Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v0, v2

    const-string v2, "isSupportBeautyStyleDisabled"

    .line 2438
    invoke-static {p0, v2, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookFrontBool(Ljava/util/List;Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v0, v2

    const-string v2, "isSupportVideoBlurAndBeauty"

    .line 2439
    invoke-static {p0, v2, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookFrontBool(Ljava/util/List;Ljava/lang/String;I)I

    move-result v1

    add-int/2addr v0, v1

    const-string v1, "checkAiSceneVersion"

    const/4 v2, 0x1

    .line 2440
    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/HookInstaller;->hookFrontBool(Ljava/util/List;Ljava/lang/String;I)I

    move-result v1

    add-int/2addr v0, v1

    const-string v1, "isFrontSupportAIStyleDisabled"

    .line 2441
    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAlwaysFalse(Ljava/util/List;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    const-string v1, "isSupportFrontVideoHDR"

    .line 2442
    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAlwaysFalse(Ljava/util/List;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    const-string v1, "isSupportFrontNightSceneRecommend"

    .line 2443
    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAlwaysFalse(Ljava/util/List;Ljava/lang/String;)I

    move-result p0

    add-int/2addr v0, p0

    if-lez v0, :cond_0

    .line 2445
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "front-algo-off hooks: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    return v0
.end method

.method private static hookFrontBool(Ljava/util/List;Ljava/lang/String;I)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;",
            "Ljava/lang/String;",
            "I)I"
        }
    .end annotation

    .line 2457
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2459
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 2460
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_0

    .line 2461
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-le v6, p2, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, p2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v6, v7, :cond_0

    .line 2463
    :try_start_1
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$39;

    invoke-direct {v6, p2}, Lcom/vivo/camera/unlock/HookInstaller$39;-><init>(I)V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    :catchall_0
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return v1
.end method

.method private static hookGenerateLog()V
    .locals 3

    .line 270
    :try_start_0
    const-string v0, "com.android.camera.featureconfig.FeatureConfig"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 271
    const-string v1, "generate"

    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$3;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/HookInstaller$3;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 278
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook generate failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookHeifDisable(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    const-string v0, "HEIF fully disabled: isSupportHeifEncode hooks="

    const/4 v1, 0x0

    .line 3229
    :try_start_0
    const-string v2, "com.android.camera.featureconfig.FeatureConfig_common"

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v2, v1, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 3230
    invoke-interface {p0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 3231
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3232
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    move-object v3, p0

    .line 3237
    :goto_0
    const-string p0, "isSupportHeifEncode"

    invoke-static {v3, p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    .line 3238
    sget-boolean v2, Lcom/vivo/camera/unlock/HookInstaller;->sHeifSettingHooked:Z

    if-nez v2, :cond_1

    const/4 v2, 0x1

    .line 3241
    sput-boolean v2, Lcom/vivo/camera/unlock/HookInstaller;->sHeifSettingHooked:Z

    .line 3243
    :try_start_1
    const-string v2, "com.android.camera.setting.SettingManager"

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v2, v1, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 3244
    const-string v2, "isSupportSetting"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$57;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$57;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3251
    const-string v2, "getSettingValueFromKey"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$58;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$58;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3258
    const-string v2, "getSettingBooleanValueWithCheck"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$59;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$59;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3265
    const-string v2, "changeSetting"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$60;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$60;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", setting key forced off"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 3274
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook HEIF disable failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method private static hookHumanColorStyle(Ljava/lang/ClassLoader;)V
    .locals 6

    .line 1597
    const-string v0, "gp.b"

    sget-boolean v1, Lcom/vivo/camera/unlock/HookInstaller;->sHumanColorStyleHooked:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 1600
    sput-boolean v1, Lcom/vivo/camera/unlock/HookInstaller;->sHumanColorStyleHooked:Z

    .line 1602
    :try_start_0
    const-string v1, "com.android.camera.setting.preference.UIListPreference"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1603
    const-string v3, "setLocalData"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$21;

    invoke-direct {v4, p0}, Lcom/vivo/camera/unlock/HookInstaller$21;-><init>(Ljava/lang/ClassLoader;)V

    invoke-static {v1, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1620
    const-string v1, "com.android.camera.setting.SettingManager"

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1621
    const-string v3, "changeSetting"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$22;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/HookInstaller$22;-><init>()V

    invoke-static {v1, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1639
    const-string v3, "getSettingValueFromKey"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$23;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/HookInstaller$23;-><init>()V

    invoke-static {v1, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1669
    const-string v1, "com.android.vcamera.mode.manager.t1"

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1670
    const-string v3, "y3"

    invoke-static {v1, v3}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1671
    const-string v3, "com.android.camera.addition.ColorfulAddition"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 1672
    const-string v4, "configPreviewParam"

    new-instance v5, Lcom/vivo/camera/unlock/HookInstaller$24;

    invoke-direct {v5, v1}, Lcom/vivo/camera/unlock/HookInstaller$24;-><init>(Ljava/lang/Object;)V

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1691
    const-string v4, "configSessionParam"

    new-instance v5, Lcom/vivo/camera/unlock/HookInstaller$25;

    invoke-direct {v5}, Lcom/vivo/camera/unlock/HookInstaller$25;-><init>()V

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1706
    const-string v4, "onSettingChanged"

    new-instance v5, Lcom/vivo/camera/unlock/HookInstaller$26;

    invoke-direct {v5, v1}, Lcom/vivo/camera/unlock/HookInstaller$26;-><init>(Ljava/lang/Object;)V

    invoke-static {v3, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1726
    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "v"

    .line 1725
    invoke-static {v1, v4}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1728
    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "x"

    .line 1727
    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1729
    const-string v2, "configCaptureParam"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$27;

    invoke-direct {v4, v1, v0}, Lcom/vivo/camera/unlock/HookInstaller$27;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v2, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1761
    const-string v0, "human color style hooks installed"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 1762
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookHumanStyleIcons(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1764
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook human color style failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookHumanPreferenceInject(Ljava/lang/ClassLoader;)V
    .locals 5

    .line 1881
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanPreferenceHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1884
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanPreferenceHooked:Z

    .line 1886
    :try_start_0
    const-string v0, "e5.a"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1887
    const-string v2, "com.android.camera.entity.FilterDataEntity"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 1888
    const-string v3, "com.android.camera.entity.FilterDataEntity$FilterExtra"

    invoke-static {v3, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1889
    const-string v3, "d"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$31;

    invoke-direct {v4, p0, v2, v1}, Lcom/vivo/camera/unlock/HookInstaller$31;-><init>(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)V

    invoke-static {v0, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1953
    const-string p0, "human preference filter hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1955
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook human preference filter failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookHumanStyleIcons(Ljava/lang/ClassLoader;)V
    .locals 5

    .line 1771
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleIconHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1774
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleIconHooked:Z

    const/4 v0, 0x0

    .line 1776
    :try_start_0
    const-string v1, "wh.b$a"

    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1777
    const-string v2, "onBind"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$28;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$28;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1806
    const-string v1, "human style card icon hook installed"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 1808
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "human style card icon hook failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 1811
    :goto_0
    :try_start_1
    const-string v1, "com.android.camera.humanities.ui.commonui.bottom.HumanitiesBottomBar"

    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1812
    const-string v2, "com.android.camera.ui.commonui.bottommoduleui.BaseBottomBar"

    invoke-static {v2, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 1813
    const-string v3, "updateButtonIcon"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$29;

    invoke-direct {v4, v1}, Lcom/vivo/camera/unlock/HookInstaller$29;-><init>(Ljava/lang/Class;)V

    invoke-static {v2, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1841
    const-string v1, "human style bottom icon hook installed"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    .line 1843
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "human style bottom icon hook failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 1846
    :goto_1
    :try_start_2
    const-string v1, "com.android.camera.ui.viewpageui.viewpage2.ui.BCameraBackground"

    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1847
    const-string v0, "e"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$30;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$30;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1871
    const-string p0, "human style background icon hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 1873
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "human style background icon hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_2
    return-void
.end method

.method private static hookHumanitiesCaptureBridge()V
    .locals 7

    .line 668
    :try_start_0
    const-string v0, "com.android.vcamera.mode.manager.t1"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 669
    const-string v1, "m1"

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 670
    const-string v3, "n1"

    invoke-static {v0, v3}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 671
    const-string v3, "gp.b"

    sget-object v4, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v3, v2, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 672
    const-string v4, "v"

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 673
    const-string v4, "fp.e"

    sget-object v5, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v4, v2, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 674
    const-string v5, "com.android.camera.cameradevice.api.param.CaptureParam"

    sget-object v6, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v5, v2, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 675
    const-string v5, "set"

    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$12;

    invoke-direct {v6, v3, v4, v1, v0}, Lcom/vivo/camera/unlock/HookInstaller$12;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 707
    const-string v0, "humanities capture bridge hooked"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 709
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook humanities bridge failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookIntConst(Ljava/util/List;Ljava/lang/String;I)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;",
            "Ljava/lang/String;",
            "I)I"
        }
    .end annotation

    .line 3456
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 3458
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 3459
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_0

    .line 3460
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-nez v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v7, :cond_0

    .line 3462
    :try_start_1
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$66;

    invoke-direct {v7, p2}, Lcom/vivo/camera/unlock/HookInstaller$66;-><init>(I)V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catchall_0
    move-exception v6

    .line 3469
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "hookMethod "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "#"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 3477
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "force "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " hooks)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method private static hookLivePhoto4k60(Ljava/util/List;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 3012
    :try_start_0
    const-string v2, "isNeedLivePhotoHighQuality"

    invoke-static {p0, v2, v0}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 3014
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "live4k60 hq hook err: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    move v2, v1

    .line 3017
    :goto_0
    :try_start_1
    const-string v3, "android.util.Size"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/16 v3, 0xf00

    .line 3018
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x870

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 3019
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 3020
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_2
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 3021
    const-string v7, "getLivePhotoRecordSize"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x3

    if-ne v7, v8, :cond_0

    .line 3024
    sget-object v7, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "#livephotoRecordSize4k"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 3027
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$51;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/HookInstaller$51;-><init>()V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    goto :goto_1

    :catchall_1
    move-exception p0

    .line 3042
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "live4k60 size hook err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 3044
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "live photo 4K30 hook count "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    return v2
.end method

.method private static hookLivePhotoFilterLut(Ljava/lang/ClassLoader;)V
    .locals 8

    .line 2020
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sLivePhotoLutHooked:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 2023
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sLivePhotoLutHooked:Z

    const/4 v1, 0x0

    .line 2025
    :try_start_0
    const-string v2, "com.android.camera.addition.livephoto.LivePhotoAddition"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 2026
    const-string v2, "getFilterLUTBean"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$33;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$33;-><init>()V

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2057
    const-string p0, "livephoto filter lut bean hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2059
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook livephoto filter lut failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 2063
    :goto_0
    :try_start_1
    const-class p0, Landroid/content/res/AssetManager;

    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v2, p0

    move v3, v1

    move v4, v3

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v5, p0, v3

    .line 2064
    const-string v6, "open"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const-class v6, Ljava/io/InputStream;

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 2067
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 2068
    array-length v7, v6

    if-lt v7, v0, :cond_0

    aget-object v6, v6, v1

    const-class v7, Ljava/lang/String;

    if-ne v6, v7, :cond_0

    .line 2071
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$34;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$34;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v4, v4, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2092
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "livephoto lut asset open hooks: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 2094
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook livephoto asset open failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void
.end method

.method private static hookLivePhotoStateTrack()V
    .locals 3

    .line 3182
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingManager"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 3183
    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$55;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$55;-><init>()V

    .line 3203
    const-string v2, "getSettingValueFromKey"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3204
    const-string v2, "getSettingBooleanValueWithCheck"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3205
    const-string v1, "changeSetting"

    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$56;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/HookInstaller$56;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 3219
    const-string v0, "live-photo state tracked"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 3221
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook live-photo state failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookLivePhotoSupport(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 2564
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2566
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 2567
    const-string v6, "isSupportLivePhoto"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_0

    .line 2568
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-lt v6, v7, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v0

    const-class v7, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v6, v7, :cond_0

    .line 2570
    :try_start_1
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$42;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$42;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    :catchall_0
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 2586
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "live-photo-in-photo hooks: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method private static hookLutResetBlock()V
    .locals 3

    .line 2837
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sLutResetHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2840
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sLutResetHooked:Z

    .line 2842
    :try_start_0
    const-string v0, "com.android.camera.setting.preference.ListPreference"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2843
    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$47;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$47;-><init>()V

    .line 2876
    const-string v2, "setValue"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2877
    const-string v2, "setOverrideValue"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2878
    const-string v0, "4k60exp LUT reset block hook installed"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2880
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "4k60exp hook failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookModuleOverrides(Ljava/util/List;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 3281
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    .line 3283
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Class;

    .line 3285
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 3286
    const-string v7, "isSupportModule"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_0

    .line 3287
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 3288
    array-length v8, v7

    const/4 v9, 0x2

    if-ne v8, v9, :cond_0

    const/4 v8, 0x1

    aget-object v7, v7, v8

    const-class v8, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v7, v8, :cond_0

    .line 3290
    :try_start_1
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$61;

    invoke-direct {v7, v0}, Lcom/vivo/camera/unlock/HookInstaller$61;-><init>(Lcom/vivo/camera/unlock/UnlockConfig;)V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v2, v2, 0x1

    :catchall_0
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    if-lez v2, :cond_3

    .line 3314
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "hidden-module override hooks: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v2
.end method

.method private static hookModuleQueryLog(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    .line 3320
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 3322
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 3323
    const-string v4, "isSupportModule"

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_0

    .line 3324
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const-class v5, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v4, v5, :cond_0

    .line 3326
    :try_start_1
    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$62;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/HookInstaller$62;-><init>()V

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return-void
.end method

.method private static hookMoreModuleInject(Ljava/lang/ClassLoader;)V
    .locals 4

    .line 515
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sMoreHooksInstalled:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 518
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sMoreHooksInstalled:Z

    const/4 v0, 0x0

    .line 521
    :try_start_0
    const-string v1, "com.android.camera.setting.SettingGroupsManager"

    .line 522
    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "findSettingGroupList"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$7;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$7;-><init>()V

    .line 521
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 578
    const-string v1, "more group patcher hooked"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 580
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook SettingGroupsManager failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 584
    :goto_0
    :try_start_1
    const-string v1, "com.android.camera.setting.SettingBusinessContext"

    .line 585
    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "filteredSubModule"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$8;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$8;-><init>()V

    .line 584
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 600
    const-string v1, "filteredSubModule unblocked for video_advanced"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    .line 602
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook filteredSubModule failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 606
    :goto_1
    :try_start_2
    const-string v1, "com.android.camera.ui.commonui.moreui.b"

    .line 607
    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "x"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$9;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$9;-><init>()V

    .line 606
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 615
    const-string v1, "moreui.b.x unblocked for video_advanced"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    .line 617
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook moreui.b.x failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 620
    :goto_2
    :try_start_3
    const-string v1, "com.android.camera.ui.commonui.moreui.j"

    .line 621
    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "P0"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$10;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$10;-><init>()V

    .line 620
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 629
    const-string v1, "moreui.j.P0 unblocked for video_advanced"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    .line 631
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook moreui.j.P0 failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 635
    :goto_3
    :try_start_4
    const-string v1, "com.android.camera.setting.SettingManager"

    .line 636
    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    const-string v0, "getSettingValueFromKey"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$11;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$11;-><init>()V

    .line 635
    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 654
    const-string p0, "more order string appender hooked"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p0

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook more order string failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_4
    return-void
.end method

.method private static hookMoreModuleOrder(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 774
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 776
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 777
    const-string v6, "getNewMoreModuleOrder"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    if-ne v6, v7, :cond_0

    .line 778
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v6, :cond_0

    .line 780
    :try_start_1
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$14;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$14;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    :catchall_0
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 800
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "more-module order hooks (video_advanced): "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method private static hookMovieLutImport()V
    .locals 4

    .line 2599
    :try_start_0
    const-string v0, "com.android.camera.featureconfig.configuration.database.MovieLutDateBase"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2600
    const-string v1, "new_movie_lut_names_string_v1"

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2601
    const-string v1, "com.android.camera.setting.SettingSupportManager"

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v1, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 2602
    const-string v2, "resetMovieLut"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$43;

    invoke-direct {v3, v0}, Lcom/vivo/camera/unlock/HookInstaller$43;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2627
    const-string v0, "movie LUT import hook installed"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2629
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook movie LUT import failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookNightDreamLightLut(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 721
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sNightDreamLutHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 724
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sNightDreamLutHooked:Z

    .line 726
    :try_start_0
    const-string v0, "com.android.camera.utils.glrender.NightStyleFilterType"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 728
    const-string v0, "getTagNightFilter"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$13;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$13;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 743
    const-string p0, "night dream-light LUT redirect hooked"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 745
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook night dream-light LUT redirect failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookPolaroidFilter()V
    .locals 3

    .line 2981
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sPolaroidFilterHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2984
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sPolaroidFilterHooked:Z

    .line 2986
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingBusinessContext"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2987
    const-string v1, "filteredSubModule"

    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$50;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/HookInstaller$50;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2999
    const-string v0, "polaroid filter hook installed"

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 3001
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook polaroid filter failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookPolaroidMoreOrder(Ljava/util/List;)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2942
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v1, v0

    :goto_0
    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2943
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 2944
    const-string v7, "getNewMoreModuleOrder"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_0

    .line 2947
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "#moreorder#polaroid"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2948
    sget-object v8, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 2951
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$49;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/HookInstaller$49;-><init>()V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    goto :goto_0

    .line 2970
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "polaroid more-order hook on "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " methods"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move v1, v0

    .line 2972
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hook polaroid more order failed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_3
    return v1
.end method

.method private static hookSettingSupportWhitelist(Lcom/vivo/camera/unlock/UnlockConfig;)V
    .locals 4

    const-string v0, "setting support whitelist hooked (videoPro="

    .line 809
    :try_start_0
    const-string v1, "com.android.camera.setting.SettingManager"

    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v3, 0x0

    .line 810
    invoke-static {v1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isSupportSetting"

    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$15;

    invoke-direct {v3, p0}, Lcom/vivo/camera/unlock/HookInstaller$15;-><init>(Lcom/vivo/camera/unlock/UnlockConfig;)V

    .line 809
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 825
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", logMode="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 827
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook SettingManager.isSupportSetting failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookSystemProperties(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 286
    :try_start_0
    const-string v0, "com.android.camera.utils.SystemProperties"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    const-string v0, "get"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$4;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$4;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 298
    const-string p0, "hooked SystemProperties#get"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hook SystemProperties failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookVideoLogAutoMark()V
    .locals 9

    .line 129
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sVideoLogAutoMarkHooked:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 132
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sVideoLogAutoMarkHooked:Z

    const/4 v1, 0x0

    .line 134
    :try_start_0
    const-string v2, "com.android.camera.setting.SettingDependManager"

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v2, v1, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 135
    const-string v3, "isVideoLogModeOn"

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$1;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/HookInstaller$1;-><init>()V

    invoke-static {v2, v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 145
    const-string v3, "setting"

    invoke-static {v3, v2}, Lcom/vivo/camera/unlock/HookInstaller;->logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 148
    :goto_0
    :try_start_1
    const-string v2, "wb.y$b"

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v2, v1, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 149
    new-instance v3, Lcom/vivo/camera/unlock/HookInstaller$2;

    invoke-direct {v3}, Lcom/vivo/camera/unlock/HookInstaller$2;-><init>()V

    .line 160
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v4, v2

    move v5, v1

    :goto_1
    if-ge v1, v4, :cond_1

    aget-object v6, v2, v1

    .line 161
    const-string v7, "onMediaSaved"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v7, v0, :cond_0

    .line 165
    :try_start_2
    invoke-static {v6, v3}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :catchall_1
    move-exception v6

    .line 168
    :try_start_3
    const-string v7, "hook_method"

    invoke-static {v7, v6}, Lcom/vivo/camera/unlock/HookInstaller;->logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 171
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "log auto-mark: save hook installed on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " method(s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 173
    const-string v1, "save_hook"

    invoke-static {v1, v0}, Lcom/vivo/camera/unlock/HookInstaller;->logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    return-void
.end method

.method private static hookX300CaptureBridge(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 1960
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300CaptureHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1963
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300CaptureHooked:Z

    .line 1965
    :try_start_0
    const-string v0, "fp.e"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1966
    const-string v2, "com.android.vcamera.command.function.capture.FilterCaptureCommand"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1967
    const-string v1, "execute"

    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$32;

    invoke-direct {v2, v0}, Lcom/vivo/camera/unlock/HookInstaller$32;-><init>(Ljava/lang/Class;)V

    invoke-static {p0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2005
    const-string p0, "x300 capture bridge hooked"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2007
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 capture bridge hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookX300FilterDao(Ljava/lang/ClassLoader;)V
    .locals 6

    .line 835
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300DaoHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 838
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300DaoHooked:Z

    .line 840
    :try_start_0
    const-string v1, "com.android.camera.datacenter.dao.impl.FilterDao"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 841
    const-string v3, "com.android.camera.entity.FilterDataEntity"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 842
    const-string v4, "com.android.camera.entity.FilterDataEntity$FilterExtra"

    invoke-static {v4, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 843
    const-string v4, "init"

    new-instance v5, Lcom/vivo/camera/unlock/HookInstaller$16;

    invoke-direct {v5, p0}, Lcom/vivo/camera/unlock/HookInstaller$16;-><init>(Ljava/lang/ClassLoader;)V

    invoke-static {v1, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 862
    const-string v4, "getDefaultFilterAll"

    new-instance v5, Lcom/vivo/camera/unlock/HookInstaller$17;

    invoke-direct {v5, p0, v3, v2}, Lcom/vivo/camera/unlock/HookInstaller$17;-><init>(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)V

    invoke-static {v1, v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 904
    const-string v1, "e5.a"

    const-string v2, "c"

    const-string v3, "e5.a.c"

    const/4 v4, 0x2

    invoke-static {p0, v1, v2, v4, v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300Injector(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 905
    const-string v1, "e5.a"

    const-string v2, "d"

    const-string v3, "e5.a.d"

    invoke-static {p0, v1, v2, v0, v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300Injector(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 906
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300LutPaths(Ljava/lang/ClassLoader;)V

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300FilterLutBridge(Ljava/lang/ClassLoader;)V

    .line 907
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300Icons(Ljava/lang/ClassLoader;)V

    .line 908
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300CaptureBridge(Ljava/lang/ClassLoader;)V

    .line 909
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookLivePhotoFilterLut(Ljava/lang/ClassLoader;)V

    .line 910
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookHumanPreferenceInject(Ljava/lang/ClassLoader;)V

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookX100FilterDataInject(Ljava/lang/ClassLoader;)V

    .line 911
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookHumanColorStyle(Ljava/lang/ClassLoader;)V

    .line 912
    const-string p0, "x300 filter hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 914
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 filter hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookX300Icons(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 2149
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300IconHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2152
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300IconHooked:Z

    .line 2154
    :try_start_0
    const-string v0, "com.android.camera.ui.moduleui.additionui.filter.n"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 2155
    const-string v0, "onBind"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$35;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$35;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 2194
    const-string p0, "x300 icon hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 icon hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookX300Injector(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2202
    :try_start_0
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 2203
    new-instance v0, Lcom/vivo/camera/unlock/HookInstaller$36;

    invoke-direct {v0, p3, p0, p4}, Lcom/vivo/camera/unlock/HookInstaller$36;-><init>(ILjava/lang/ClassLoader;Ljava/lang/String;)V

    invoke-static {p1, p2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2224
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "x300 injector hook failed "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookX300LutPaths(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 1056
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300LutHooked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1059
    sput-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300LutHooked:Z

    .line 1061
    :try_start_0
    const-string v0, "v7.b"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1062
    new-instance v2, Lcom/vivo/camera/unlock/HookInstaller$18;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/HookInstaller$18;-><init>()V

    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1071
    const-string v0, "v7.c"

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1072
    const-string v0, "a"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$19;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$19;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1081
    const-string v0, "b"

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$20;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$20;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1090
    const-string p0, "x300 lut path hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1092
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 lut path hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static hookZeissConfigFilter(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 3347
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 3349
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 3350
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getZeissConfigList"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 3351
    const-class v6, Ljava/util/List;

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v6, :cond_0

    .line 3353
    :try_start_1
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$63;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$63;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catchall_0
    move-exception v5

    .line 3372
    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "hook getZeissConfigList failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return v1
.end method

.method private static hookZeissZoomMapFilter(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 3383
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 3385
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 3386
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getZeissLengthZoomConfigMap"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 3387
    const-class v6, Ljava/util/Map;

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v6, :cond_0

    .line 3389
    :try_start_1
    new-instance v6, Lcom/vivo/camera/unlock/HookInstaller$64;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/HookInstaller$64;-><init>()V

    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catchall_0
    move-exception v5

    .line 3412
    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "hook getZeissLengthZoomConfigMap failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    goto :goto_0

    :cond_2
    return v1
.end method

.method private static hookZoom4k60(Ljava/util/List;)I
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2892
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v1, v0

    :goto_0
    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 2893
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 2894
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_1

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_1

    .line 2895
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v0

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_1

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    const/4 v8, 0x1

    aget-object v7, v7, v8

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_1

    .line 2898
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    .line 2899
    const-string v8, "videoAdvancedSupportUpFrameRate"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 2900
    const-string v9, "videoAdvancedSupportUpQuality"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v8, :cond_0

    if-eqz v9, :cond_1

    .line 2904
    :cond_0
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "#"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "#2#zoom4k60"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2905
    sget-object v10, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    invoke-interface {v10, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 2908
    new-instance v7, Lcom/vivo/camera/unlock/HookInstaller$48;

    invoke-direct {v7, v8, v9}, Lcom/vivo/camera/unlock/HookInstaller$48;-><init>(ZZ)V

    invoke-static {v6, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    goto/16 :goto_0

    .line 2931
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "4K60 zoom hook installed on "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " methods"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move v1, v0

    .line 2933
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hook zoom4k60 failed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_3
    return v1
.end method

.method private static humanStyleButtonFrame(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1210
    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleButtonFrame:Landroid/graphics/Bitmap;

    if-nez v1, :cond_2

    .line 1214
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1217
    const-string v2, "btn_colormode_nc"

    const-string v3, "btn_colormode_bw_land"

    const-string v4, "btn_colormode_vb"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    const/4 v6, 0x3

    if-ge v4, v6, :cond_0

    .line 1219
    aget-object v5, v2, v4

    .line 1220
    const-string v6, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    if-eqz v5, :cond_1

    .line 1228
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1229
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1230
    invoke-static {v1, v5, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1231
    sput-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleButtonFrame:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 1232
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v2, :cond_2

    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v0, v2, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 1234
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "debug_button_base.png"

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1235
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1236
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v1, v2, v3, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1237
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 1238
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "human style button base: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " id="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " size="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1239
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1238
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1245
    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    const-string v2, "human_style_button_frame_err"

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1246
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "human style button frame load failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_1
    move-object v1, v0

    :catchall_1
    :cond_2
    :goto_1
    return-object v1
.end method

.method private static humanStyleFilterId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    const/4 v1, 0x0

    .line 1388
    :goto_0
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_CODES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 1389
    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1390
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->HUMAN_STYLE_FILTER_IDS:[Ljava/lang/String;

    aget-object v0, p0, v1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method

.method private static humanStyleFramedButton(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "human style official button: "

    const-string v2, "human_style_official_"

    const-string v3, "debug_button_"

    if-eqz v0, :cond_4

    .line 1258
    sget-object v5, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleButtonIcons:Ljava/util/Map;

    monitor-enter v5

    .line 1259
    :try_start_0
    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    if-eqz v6, :cond_0

    .line 1261
    monitor-exit v5

    return-object v6

    .line 1263
    :cond_0
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1264
    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->officialHumanButtonName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x64

    move-object/from16 v9, p1

    if-eqz v7, :cond_3

    .line 1266
    invoke-static {v7, v9}, Lcom/vivo/camera/unlock/HookInstaller;->loadOfficialHumanButton(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 1268
    monitor-enter v5

    .line 1269
    :try_start_1
    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    if-eqz v6, :cond_1

    .line 1271
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1272
    monitor-exit v5

    return-object v6

    .line 1274
    :cond_1
    invoke-interface {v5, v0, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1275
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1276
    sget-object v4, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v4, :cond_2

    sget-object v4, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v4, v4, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz v4, :cond_2

    .line 1278
    :try_start_2
    new-instance v4, Ljava/io/File;

    invoke-virtual {v9}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".png"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1279
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1280
    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v10, v5, v8, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1281
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 1282
    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1284
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1283
    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_2
    move-object v6, v10

    return-object v6

    .line 1275
    :goto_0
    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_0

    .line 1292
    :cond_3
    invoke-static {v9}, Lcom/vivo/camera/unlock/HookInstaller;->humanStyleButtonFrame(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_4

    .line 1296
    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->x300IconPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1300
    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->x300LoadIcon(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_5

    :cond_4
    const/4 v6, 0x0

    return-object v6

    .line 1304
    :cond_5
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    .line 1305
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v17

    mul-int v2, v13, v17

    .line 1306
    new-array v11, v2, [I

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x0

    move/from16 v16, v13

    .line 1307
    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move/from16 v2, v17

    const/4 v3, -0x1

    move v12, v2

    move v6, v3

    move v7, v13

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v2, :cond_b

    mul-int v15, v14, v13

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v13, :cond_a

    add-int v17, v15, v8

    .line 1315
    aget v17, v11, v17

    ushr-int/lit8 v5, v17, 0x18

    and-int/lit16 v5, v5, 0xff

    const/16 v4, 0x10

    if-le v5, v4, :cond_9

    if-ge v8, v7, :cond_6

    move v7, v8

    :cond_6
    if-le v8, v3, :cond_7

    move v3, v8

    :cond_7
    if-ge v14, v12, :cond_8

    move v12, v14

    :cond_8
    if-le v14, v6, :cond_9

    move v6, v14

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_a
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_b
    if-lt v3, v7, :cond_13

    if-lt v6, v12, :cond_13

    .line 1326
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1327
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v8, 0x0

    const/4 v11, 0x0

    .line 1328
    invoke-virtual {v5, v10, v8, v8, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1330
    new-instance v8, Landroid/graphics/RectF;

    int-to-float v7, v7

    int-to-float v10, v12

    const/4 v11, 0x1

    add-int/2addr v3, v11

    int-to-float v3, v3

    add-int/2addr v6, v11

    int-to-float v6, v6

    invoke-direct {v8, v7, v10, v3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1331
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v3, v6

    .line 1332
    new-instance v6, Landroid/graphics/Paint;

    const/4 v7, 0x3

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 1333
    new-instance v7, Landroid/graphics/PorterDuffXfermode;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v7, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1337
    const-string v7, "humanity_life"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    const-string v7, "humanity_portrait"

    .line 1338
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    const-string v7, "humanity_street"

    .line 1339
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    .line 1351
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v10, v7

    div-float/2addr v10, v3

    .line 1352
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1353
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-le v3, v10, :cond_c

    .line 1354
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 1356
    :cond_c
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    sub-int/2addr v10, v3

    div-int/lit8 v10, v10, 0x2

    .line 1357
    new-instance v11, Landroid/graphics/Rect;

    add-int/2addr v3, v10

    const/4 v12, 0x0

    invoke-direct {v11, v12, v10, v7, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_3

    .line 1340
    :cond_d
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/high16 v10, 0x43080000    # 136.0f

    mul-float/2addr v7, v10

    const/high16 v10, 0x43600000    # 224.0f

    div-float/2addr v7, v10

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    if-lt v7, v11, :cond_e

    .line 1341
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-le v7, v10, :cond_f

    .line 1342
    :cond_e
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    :cond_f
    int-to-float v10, v7

    mul-float/2addr v10, v3

    .line 1344
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1345
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-le v3, v10, :cond_10

    .line 1346
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 1348
    :cond_10
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    sub-int/2addr v10, v3

    div-int/lit8 v10, v10, 0x2

    .line 1349
    new-instance v11, Landroid/graphics/Rect;

    add-int/2addr v3, v10

    const/4 v12, 0x0

    invoke-direct {v11, v10, v12, v3, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1359
    :goto_3
    invoke-virtual {v5, v1, v11, v8, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1360
    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v3, :cond_11

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v3, v3, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz v3, :cond_11

    .line 1362
    :try_start_4
    new-instance v3, Ljava/io/File;

    invoke-virtual {v9}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "debug_button_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1363
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1364
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x64

    invoke-virtual {v4, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1365
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 1366
    sget-object v5, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "human_style_button_dbg_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 1367
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "human style button composite: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " base="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " src="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1368
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1367
    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1373
    :catchall_2
    :cond_11
    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sHumanStyleButtonIcons:Ljava/util/Map;

    monitor-enter v1

    .line 1374
    :try_start_5
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    if-eqz v6, :cond_12

    .line 1376
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1377
    monitor-exit v1

    goto :goto_5

    .line 1379
    :cond_12
    invoke-interface {v1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1380
    monitor-exit v1

    move-object v6, v4

    goto :goto_5

    :goto_4
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw v0

    :catchall_3
    move-exception v0

    goto :goto_4

    :cond_13
    const/4 v11, 0x0

    move-object v6, v11

    :goto_5
    return-object v6

    .line 1263
    :goto_6
    :try_start_6
    monitor-exit v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_6
.end method

.method private static humanStyleX300Value(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1400
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "humanity_life"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v2, 0xa

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "humanity_portrait"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v2, 0x9

    goto :goto_0

    :sswitch_2
    const-string v1, "humanity_gelatin_silver"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v2, 0x8

    goto :goto_0

    :sswitch_3
    const-string v1, "ricoh_positive"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x7

    goto :goto_0

    :sswitch_4
    const-string v1, "warm_light"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x6

    goto :goto_0

    :sswitch_5
    const-string v1, "humanity_street"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x5

    goto :goto_0

    :sswitch_6
    const-string v1, "cold_shadow"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :sswitch_7
    const-string v1, "sunny"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_8
    const-string v1, "cold_white"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :sswitch_9
    const-string v1, "ricoh_gr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :sswitch_a
    const-string v1, "stylecolor_new_zeiss_nature"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move v2, v0

    :cond_0
    :goto_0
    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/16 v0, 0x8b9

    goto :goto_1

    :pswitch_1
    const/16 v0, 0x8b8

    goto :goto_1

    :pswitch_2
    const/16 v0, 0x8bb

    goto :goto_1

    :pswitch_3
    const/16 v0, 0x8ba

    goto :goto_1

    :pswitch_4
    const/16 v0, 0x1457

    goto :goto_1

    :pswitch_5
    const/16 v0, 0x8b7

    goto :goto_1

    :pswitch_6
    const/16 v0, 0x1463

    goto :goto_1

    :pswitch_7
    const/16 v0, 0xeb

    goto :goto_1

    :pswitch_8
    const/16 v0, 0x8bc

    goto :goto_1

    :pswitch_9
    const/16 v0, 0x8b6

    goto :goto_1

    :pswitch_a
    const/16 v0, 0x8c2

    :cond_1
    :goto_1
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x5c4c88ec -> :sswitch_a
        -0x5c0f087b -> :sswitch_9
        -0x1824dcf2 -> :sswitch_8
        0x68b6917 -> :sswitch_7
        0xcb1fedb -> :sswitch_6
        0x14b3c1a1 -> :sswitch_5
        0x2c9e72dc -> :sswitch_4
        0x612ba913 -> :sswitch_3
        0x76630424 -> :sswitch_2
        0x77803db9 -> :sswitch_1
        0x7b9cf01a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static humanitiesCaptureValue(I)I
    .locals 1

    const/16 v0, 0xeb

    if-eq p0, v0, :cond_4

    const/16 v0, 0x8c2

    if-eq p0, v0, :cond_3

    const/16 v0, 0x91e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1457

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1463

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_0
    const/16 p0, 0x77

    goto :goto_0

    :pswitch_1
    const/16 p0, 0x70

    goto :goto_0

    :pswitch_2
    const/16 p0, 0xa3

    goto :goto_0

    :pswitch_3
    const/16 p0, 0x90

    goto :goto_0

    :pswitch_4
    const/16 p0, 0x8f

    goto :goto_0

    :pswitch_5
    const/16 p0, 0x76

    goto :goto_0

    :pswitch_6
    const/16 p0, 0x74

    goto :goto_0

    :pswitch_7
    const/16 p0, 0x6b

    goto :goto_0

    :pswitch_8
    const/16 p0, 0x6a

    goto :goto_0

    :pswitch_9
    const/16 p0, 0x67

    goto :goto_0

    :cond_0
    const/16 p0, 0x75

    goto :goto_0

    :cond_1
    const/16 p0, 0x7b

    goto :goto_0

    :cond_2
    const/16 p0, 0x71

    goto :goto_0

    :cond_3
    const/16 p0, 0xa7

    goto :goto_0

    :cond_4
    const/16 p0, 0x88

    :goto_0
    return p0

    :pswitch_data_0
    .packed-switch 0x8ad
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8b6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static install(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 2

    .line 71
    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    sput-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    # v1.7.36: gate CameraSense + native BlueImageTone palette by module UI switches.
    invoke-static {}, Lcom/vivo/camera/unlock/UnlockConfig;->load()Lcom/vivo/camera/unlock/UnlockConfig;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->cameraSense:Z

    if-eqz v1, :cond_no_camera_sense

    invoke-static {p0}, Lcom/vivo/camera/unlock/NativePaletteHook;->installCameraSense(Ljava/lang/ClassLoader;)V

    :cond_no_camera_sense
    iget-boolean v1, v0, Lcom/vivo/camera/unlock/UnlockConfig;->nativePalette:Z

    if-eqz v1, :cond_no_native_palette

    invoke-static {p0}, Lcom/vivo/camera/unlock/NativePaletteHook;->installNativePalette(Ljava/lang/ClassLoader;)V

    :cond_no_native_palette
    .line 73
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookSystemProperties(Ljava/lang/ClassLoader;)V

    .line 74
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookFeatureConfigCreation(Ljava/lang/ClassLoader;)V

    .line 75
    invoke-static {}, Lcom/vivo/camera/unlock/UnlockConfig;->load()Lcom/vivo/camera/unlock/UnlockConfig;

    move-result-object p0

    sput-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    .line 76
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "loaded, "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 77
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookNightDreamLightLut(Ljava/lang/ClassLoader;)V

    .line 78
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z

    if-nez p0, :cond_0

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z

    if-eqz p0, :cond_1

    .line 80
    :cond_0
    :try_start_0
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v1, v1, Lcom/vivo/camera/unlock/UnlockConfig;->movieBlur4k:Z

    invoke-static {p0, v0, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->install(Ljava/lang/ClassLoader;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "movie extension install failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 86
    :cond_1
    :goto_0
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z

    if-eqz p0, :cond_2

    .line 87
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookHumanitiesCaptureBridge()V

    .line 89
    :cond_2
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z

    if-nez p0, :cond_3

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->humanities:Z

    if-nez p0, :cond_3

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->superPanorama:Z

    if-eqz p0, :cond_4

    .line 90
    :cond_3
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookMoreModuleInject(Ljava/lang/ClassLoader;)V

    .line 92
    :cond_4
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->setX300Enabled(Z)V

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z

    if-eqz p0, :cond_style_x

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/StyleHook;->install(Ljava/lang/ClassLoader;)V

    :cond_style_x
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterButtonHook;->install(Ljava/lang/ClassLoader;)V

    .line 93
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z

    if-eqz p0, :cond_5

    .line 94
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookFilterPatchPoints(Ljava/lang/ClassLoader;)V

    .line 95
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->patch(Ljava/lang/ClassLoader;)V

    .line 97
    :cond_5
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->x300Filters:Z

    if-eqz p0, :cond_6

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z

    if-eqz p0, :cond_6

    .line 98
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookX300FilterDao(Ljava/lang/ClassLoader;)V

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterExtra;->apply(Ljava/lang/ClassLoader;)V

    .line 100
    :cond_6
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutImport:Z

    if-eqz p0, :cond_7

    .line 101
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookMovieLutImport()V

    .line 103
    :cond_7
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutImport:Z

    if-nez p0, :cond_8

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->movieLutExt:Z

    if-eqz p0, :cond_9

    .line 104
    :cond_8
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hook4kPreviewSize()V

    .line 106
    :cond_9
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->log30lut:Z

    if-eqz p0, :cond_a

    .line 107
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookLutResetBlock()V

    .line 109
    :cond_a
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z

    if-nez p0, :cond_b

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z

    if-eqz p0, :cond_c

    .line 110
    :cond_b
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookVideoLogAutoMark()V

    .line 111
    :cond_c
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v1, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkAll:Z

    iget-object p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->watermarkModel:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/vivo/camera/unlock/WatermarkHook;->install(Ljava/lang/ClassLoader;ZLjava/lang/String;)V

    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {v0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->install(Ljava/lang/ClassLoader;)V

    .line 112
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->lateJoin()V

    .line 113
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz p0, :cond_d

    .line 114
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookGenerateLog()V

    :cond_d
    return-void
.end method

.method public static installAudiofx(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 5

    const-string v0, "audiofx hooks installed: "

    const-string v1, "audiofx class not found: "

    .line 3082
    :try_start_0
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->ensureCfg()V

    .line 3083
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_3

    .line 3087
    :try_start_1
    const-string v3, "com.vivo.audiofx.d"

    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const/4 v4, 0x0

    invoke-static {v3, v4, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3093
    :try_start_2
    iget-boolean v1, v2, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z

    if-eqz v1, :cond_0

    .line 3094
    const-string v1, "w0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v4

    .line 3095
    const-string v3, "x0"

    invoke-static {p0, v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v3

    add-int/2addr v4, v3

    .line 3097
    :cond_0
    iget-boolean v1, v2, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z

    if-eqz v1, :cond_1

    .line 3098
    const-string v1, "D0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v4, v1

    .line 3099
    const-string v1, "L"

    const/4 v3, 0x3

    invoke-static {p0, v1, v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioInt(Ljava/lang/Class;Ljava/lang/String;I)I

    move-result v1

    add-int/2addr v4, v1

    .line 3101
    :cond_1
    iget-boolean v1, v2, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z

    if-eqz v1, :cond_2

    .line 3102
    const-string v1, "I0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v4, v1

    .line 3103
    const-string v1, "E0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v4, v1

    .line 3104
    const-string v1, "K0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v4, v1

    .line 3105
    const-string v1, "z0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v4, v1

    .line 3106
    const-string v1, "B0"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->hookAudioBool(Ljava/lang/Class;Ljava/lang/String;)I

    move-result p0

    add-int/2addr v4, p0

    .line 3108
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (holo="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v2, Lcom/vivo/camera/unlock/UnlockConfig;->sysHolo:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " spatial="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v2, Lcom/vivo/camera/unlock/UnlockConfig;->sysSpatial:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " audioext="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v2, Lcom/vivo/camera/unlock/UnlockConfig;->sysAudioExt:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 3089
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 3110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "installAudiofx failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static installOnConfig(Ljava/lang/Object;)V
    .locals 8

    if-eqz p0, :cond_1f

    .line 370
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-nez v0, :cond_1

    .line 372
    const-class v1, Lcom/vivo/camera/unlock/HookInstaller;

    monitor-enter v1

    .line 373
    :try_start_0
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-nez v0, :cond_0

    .line 374
    invoke-static {}, Lcom/vivo/camera/unlock/UnlockConfig;->load()Lcom/vivo/camera/unlock/UnlockConfig;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    .line 376
    :cond_0
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    .line 377
    monitor-exit v1

    goto :goto_1

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 379
    :cond_1
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 380
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 381
    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->INSTALLED:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 384
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v1

    :goto_2
    if-eqz v4, :cond_2

    .line 385
    const-class v5, Ljava/lang/Object;

    if-eq v4, v5, :cond_2

    .line 386
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 385
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_2

    :cond_2
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 390
    :try_start_1
    const-string v6, "mIMeatFeatureConfig"

    invoke-static {v1, v6}, Lcom/vivo/camera/unlock/HookInstaller;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 392
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 393
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    .line 396
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "read mIMeatFeatureConfig failed: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_3
    :goto_3
    if-eqz v5, :cond_4

    .line 399
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_4
    if-eqz v1, :cond_4

    const-class v6, Ljava/lang/Object;

    if-eq v1, v6, :cond_4

    .line 400
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_4

    .line 403
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "config class = "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", delegate = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v5, :cond_5

    const-string v5, "null"

    goto :goto_5

    :cond_5
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    :goto_5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", project="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "getProject"

    .line 404
    invoke-static {p0, v5}, Lcom/vivo/camera/unlock/HookInstaller;->callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 403
    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 406
    iget-object p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->overrides:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v5, v1

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 407
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-static {v3, v7, v6}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result v6

    add-int/2addr v5, v6

    goto :goto_6

    .line 409
    :cond_6
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->fakeBatchTime:Z

    if-eqz p0, :cond_7

    .line 410
    const-string p0, "productBatchTime"

    iget v6, v0, Lcom/vivo/camera/unlock/UnlockConfig;->batchTimeValue:I

    invoke-static {v3, p0, v6}, Lcom/vivo/camera/unlock/HookInstaller;->hookIntConst(Ljava/util/List;Ljava/lang/String;I)I

    move-result p0

    add-int/2addr v5, p0

    .line 412
    :cond_7
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z

    if-eqz p0, :cond_8

    .line 413
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookMoreModuleOrder(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 415
    :cond_8
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z

    if-eqz p0, :cond_9

    .line 416
    const-string p0, "getAdvanceLogVersion"

    const/4 v6, 0x2

    invoke-static {v3, p0, v6}, Lcom/vivo/camera/unlock/HookInstaller;->hookIntConst(Ljava/util/List;Ljava/lang/String;I)I

    move-result p0

    add-int/2addr v5, p0

    .line 418
    :cond_9
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoAllZoom:Z

    if-eqz p0, :cond_a

    .line 419
    const-string p0, "isLivePhotoAllZoomSupport"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 421
    :cond_a
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoInPhoto:Z

    if-eqz p0, :cond_b

    .line 422
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookLivePhotoSupport(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 424
    :cond_b
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->humanitiesFilmStyle:Z

    if-eqz p0, :cond_c

    .line 425
    const-string p0, "isHumanitiesSupportFilmColorStyle"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 427
    :cond_c
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->photoClassicMovie:Z

    if-eqz p0, :cond_d

    .line 428
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookFilterCollectionTrigger(Ljava/util/List;)V

    .line 430
    :cond_d
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoFilter:Z

    if-eqz p0, :cond_e

    .line 431
    const-string p0, "isLivephotoSupportFilter"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 433
    :cond_e
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->backPortraitFlash:Z

    if-eqz p0, :cond_f

    .line 434
    const-string p0, "isSupportBackPortraitFlash"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 436
    :cond_f
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->colorMergeStyle:Z

    if-eqz p0, :cond_10

    .line 437
    const-string p0, "isSupportColorMergeStyle"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 439
    :cond_10
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->livePhotoVideoP3:Z

    if-eqz p0, :cond_11

    .line 440
    const-string p0, "isLivePhotoVideoUseP3"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 442
    :cond_11
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->xdrFullScene:Z

    if-eqz p0, :cond_12

    .line 443
    const-string p0, "isSupportXdrFullScene"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 445
    :cond_12
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->motionTrack4k60:Z

    if-eqz p0, :cond_13

    .line 446
    const-string p0, "isMotionTrackSupport4k60Lite"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 448
    :cond_13
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->miniVlogAI:Z

    if-eqz p0, :cond_14

    .line 449
    const-string p0, "isSupportMiniVlogAIMatte"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 450
    const-string p0, "isSupportMiniVlogARDance"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 451
    const-string p0, "isSupportMiniVlogCartoonPortrait"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 452
    const-string p0, "isSupportMiniVlogHdr"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 453
    const-string p0, "isSupportMiniVlogAIAutoEdit"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 455
    :cond_14
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->blurCoverAnimation:Z

    if-eqz p0, :cond_15

    .line 456
    const-string p0, "isSupportBlurCoverAnimation"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 458
    :cond_15
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->portraitHidden:Z

    if-eqz p0, :cond_17

    .line 459
    const-string p0, "isSupportPortraitSketch"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 460
    const-string p0, "isSupportPortraitSunset"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 461
    const-string p0, "isSupportStarrySkyPortrait"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 462
    const-string p0, "isSupportPartyPortrait"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 463
    const-string p0, "isSupportPortraitModeBlurLevel"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 464
    const-string p0, "isSupportPortraitFormulaConfig"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 465
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookZeissConfigFilter(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 466
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookZeissZoomMapFilter(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 468
    :try_start_2
    const-string p0, "com.android.camera.featureconfig.FeatureManager"

    sget-object v6, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    invoke-static {p0, v1, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 469
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_7
    if-eqz p0, :cond_16

    .line 470
    const-class v6, Ljava/lang/Object;

    if-eq p0, v6, :cond_16

    .line 471
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 470
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_7

    .line 473
    :cond_16
    const-string p0, "isSupportStarrySkyPortrait"

    invoke-static {v1, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 474
    const-string p0, "isSupportPortraitModeBlurLevel"

    invoke-static {v1, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    add-int/2addr v5, p0

    goto :goto_8

    :catchall_2
    move-exception p0

    .line 476
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "portrait FeatureManager hooks failed: "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 478
    :goto_8
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "portrait hidden hooks: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 480
    :cond_17
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->lowBatteryFlashV2:Z

    if-eqz p0, :cond_18

    .line 481
    const-string p0, "isSupportLowBatteryFlashV2"

    invoke-static {v3, p0, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookBoolean(Ljava/util/List;Ljava/lang/String;Z)I

    move-result p0

    add-int/2addr v5, p0

    .line 483
    :cond_18
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->frontAlgoOff:Z

    if-eqz p0, :cond_19

    .line 484
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookFrontAlgoOff(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 486
    :cond_19
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->force4k:Z

    if-eqz p0, :cond_1a

    .line 487
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookForce4kSupport(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 489
    :cond_1a
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->live4k60:Z

    if-eqz p0, :cond_1b

    .line 490
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookLivePhoto4k60(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 492
    :cond_1b
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->ai200mp:Z

    if-eqz p0, :cond_1c

    .line 493
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookAi200mp(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 495
    :cond_1c
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookHeifDisable(Ljava/util/List;)V

    .line 496
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookLivePhotoStateTrack()V

    .line 497
    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->hookSettingSupportWhitelist(Lcom/vivo/camera/unlock/UnlockConfig;)V

    .line 498
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->forcePolaroid:Z

    if-eqz p0, :cond_1d

    .line 499
    iget-object p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->moduleOverrides:Ljava/util/Map;

    const-string v1, "polaroid"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookPolaroidMoreOrder(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 501
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->hookPolaroidFilter()V

    .line 503
    :cond_1d
    iget-object p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->moduleOverrides:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1e

    .line 504
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookModuleOverrides(Ljava/util/List;)I

    move-result p0

    add-int/2addr v5, p0

    .line 506
    :cond_1e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "installed "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " method hooks on "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    .line 507
    iget-boolean p0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz p0, :cond_1f

    .line 508
    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->hookModuleQueryLog(Ljava/util/List;)V

    :cond_1f
    return-void
.end method

.method public static installSettings(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 5

    const-string v0, "settings hooks installed: "

    .line 3063
    :try_start_0
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->ensureCfg()V

    .line 3064
    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v1, :cond_2

    .line 3067
    iget-boolean v2, v1, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z

    if-eqz v2, :cond_0

    .line 3068
    const-string v2, "com.vivo.settings.wifi.utils.VivoWifiUtils"

    const-string v3, "isSupportSla"

    iget-object v4, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v2, v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->hookByNameTrue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 3070
    :goto_0
    iget-boolean v3, v1, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z

    if-eqz v3, :cond_1

    .line 3071
    const-string v3, "com.vivo.settings.VivoUtils"

    const-string v4, "isSupportArtppCompilationEnhancement"

    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v3, v4, p0}, Lcom/vivo/camera/unlock/HookInstaller;->hookByNameTrue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)I

    move-result p0

    add-int/2addr v2, p0

    .line 3073
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (sla="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v1, Lcom/vivo/camera/unlock/UnlockConfig;->sysSla:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " artpp="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v1, Lcom/vivo/camera/unlock/UnlockConfig;->sysArtpp:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 3075
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "installSettings failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static isDoubleOpen()Z
    .locals 10

    .line 2812
    const-string v0, "getSettingValueFromKey"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->sSetting:Ljava/lang/Object;

    if-eqz v2, :cond_1

    .line 2815
    sget-object v2, Lcom/vivo/camera/unlock/HookInstaller;->sSetting:Ljava/lang/Object;

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v1

    const-class v6, [Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v4, v7

    const-string v8, "pref_camera_movie_lut_key"

    new-array v9, v1, [Ljava/lang/Class;

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v2, v0, v4, v8}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2818
    sget-object v4, Lcom/vivo/camera/unlock/HookInstaller;->sSetting:Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Class;

    aput-object v5, v3, v1

    aput-object v6, v3, v7

    const-string v5, "pref_video_advanced_log_mode"

    new-array v6, v1, [Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v0, v3, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v2, :cond_1

    .line 2821
    const-string v3, "none"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2824
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2825
    const-string v2, "true"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "on"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    :cond_0
    move v1, v7

    :catchall_0
    :cond_1
    return v1
.end method

.method private static isNormalPhotoFilterNames(Ljava/util/List;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 922
    const-string v1, "grace"

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "nightwind"

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static isVideoLogSave(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    .line 228
    :try_start_0
    const-string v1, "a"

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 230
    const-string v1, "i"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 231
    const-string v1, "mSettingManager"

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 232
    const-string v1, "getCurrentModuleId"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 233
    const-string v2, "getModuleId"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 234
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 235
    const-string v2, "video"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    const-string v2, "video_advanced"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 236
    :cond_0
    const-string v1, "getSettingValueFromKey"

    const-string v2, "pref_video_advanced_log_mode"

    new-array v4, v0, [Ljava/lang/Class;

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 238
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 239
    const-string v1, "1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "true"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "on"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    :cond_1
    move v0, v3

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 245
    const-string v1, "state"

    invoke-static {v1, p0}, Lcom/vivo/camera/unlock/HookInstaller;->logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v0

    :cond_2
    :goto_0
    if-nez v3, :cond_3

    .line 250
    sget-boolean v0, Lcom/vivo/camera/unlock/HookInstaller;->sVideoLogModeHint:Z

    :cond_3
    return v0
.end method

.method private static lateJoin()V
    .locals 3

    .line 256
    :try_start_0
    const-string v0, "com.android.camera.featureconfig.FeatureConfig"

    sget-object v1, Lcom/vivo/camera/unlock/HookInstaller;->sCl:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 257
    const-string v1, "instance"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 258
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v1, 0x0

    .line 259
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 261
    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->installOnConfig(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 264
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "late-join failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static loadOfficialHumanButton(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 5

    const-string v0, "/sdcard/Download/DSH-Go/X300Icons/"

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 1187
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 1188
    const-string v3, "drawable"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p0, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 1190
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v4, 0x0

    .line 1191
    iput-boolean v4, v3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1192
    invoke-static {v2, p1, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_2

    .line 1200
    :catchall_0
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".png"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_1
    move-object p1, v1

    :cond_2
    :goto_0
    return-object p1
.end method

.method static declared-synchronized log(Ljava/lang/String;)V
    .locals 4

    const-string v0, "[VivoCamUnlock] "

    const-class v1, Lcom/vivo/camera/unlock/HookInstaller;

    monitor-enter v1

    .line 3509
    :try_start_0
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3510
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    const-string v3, "VivoCamUnlock"
    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3511
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3512
    monitor-exit v1

    return-void

    .line 3511
    :goto_0
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :goto_1
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_1
.end method

.method private static logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 119
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "auto_mark_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "log auto-mark "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static nativeHumanStyleImageName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1420
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "12"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x6

    goto :goto_0

    :sswitch_1
    const-string v1, "11"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x5

    goto :goto_0

    :sswitch_2
    const-string v1, "9"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :sswitch_3
    const-string v1, "3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_4
    const-string v1, "2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :sswitch_5
    const-string v1, "1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :sswitch_6
    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 1427
    :pswitch_0
    const-string v0, "colormode_vb_item"

    goto :goto_1

    .line 1426
    :pswitch_1
    const-string v0, "colormode_cc_item"

    goto :goto_1

    .line 1422
    :pswitch_2
    const-string v0, "colormode_fuji_nc_item"

    goto :goto_1

    .line 1425
    :pswitch_3
    const-string v0, "colormode_zeiss_item"

    goto :goto_1

    .line 1423
    :pswitch_4
    const-string v0, "colormode_black_and_white_item"

    goto :goto_1

    .line 1421
    :pswitch_5
    const-string v0, "colormode_film_item"

    goto :goto_1

    .line 1424
    :pswitch_6
    const-string v0, "colormode_bright_item"

    :cond_1
    :goto_1
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x30 -> :sswitch_6
        0x31 -> :sswitch_5
        0x32 -> :sswitch_4
        0x33 -> :sswitch_3
        0x39 -> :sswitch_2
        0x620 -> :sswitch_1
        0x621 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static officialHumanButtonName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1164
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "humanity_life"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v2, 0x8

    goto :goto_0

    :sswitch_1
    const-string v1, "humanity_portrait"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x7

    goto :goto_0

    :sswitch_2
    const-string v1, "ricoh_positive"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x6

    goto :goto_0

    :sswitch_3
    const-string v1, "warm_light"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x5

    goto :goto_0

    :sswitch_4
    const-string v1, "humanity_street"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :sswitch_5
    const-string v1, "cold_shadow"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_6
    const-string v1, "sunny"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :sswitch_7
    const-string v1, "cold_white"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :sswitch_8
    const-string v1, "ricoh_gr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 1169
    :pswitch_0
    const-string v0, "btn_colormode_zeiss_land"

    goto :goto_1

    .line 1176
    :pswitch_1
    const-string v0, "btn_colormode_vb"

    goto :goto_1

    .line 1167
    :pswitch_2
    const-string v0, "btn_colormode_ricoh_gr"

    :cond_1
    :goto_1
    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x5c0f087b -> :sswitch_8
        -0x1824dcf2 -> :sswitch_7
        0x68b6917 -> :sswitch_6
        0xcb1fedb -> :sswitch_5
        0x14b3c1a1 -> :sswitch_4
        0x2c9e72dc -> :sswitch_3
        0x612ba913 -> :sswitch_2
        0x77803db9 -> :sswitch_1
        0x7b9cf01a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private static onVideoMediaSaved(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 7

    .line 179
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_1

    .line 180
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    instance-of v0, v0, [Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v3

    check-cast v0, [Ljava/lang/Object;

    goto :goto_0

    .line 182
    :cond_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lt v0, v2, :cond_1

    .line 183
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_8

    .line 186
    array-length v3, v0

    if-lt v3, v2, :cond_8

    .line 189
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->isVideoLogSave(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 192
    const-string p0, ""

    if-le v3, v1, :cond_2

    .line 193
    aget-object v1, v0, v1

    instance-of v4, v1, Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 194
    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/vivo/camera/unlock/AutoMark;->sanitizeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 196
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    if-le v3, v2, :cond_3

    aget-object v0, v0, v2

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 197
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/vivo/camera/unlock/AutoMark;->sanitizeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 199
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 200
    const-class v2, Lcom/vivo/camera/unlock/HookInstaller;

    monitor-enter v2

    .line 201
    :try_start_0
    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->sLastAutoMarkFile:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-wide v3, Lcom/vivo/camera/unlock/HookInstaller;->sLastAutoMarkAt:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x2ee0

    cmp-long v3, v3, v5

    if-gez v3, :cond_4

    .line 202
    monitor-exit v2

    goto :goto_2

    .line 204
    :cond_4
    sput-object p0, Lcom/vivo/camera/unlock/HookInstaller;->sLastAutoMarkFile:Ljava/lang/String;

    .line 205
    sput-wide v0, Lcom/vivo/camera/unlock/HookInstaller;->sLastAutoMarkAt:J

    .line 206
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    invoke-static {}, Landroid/app/AndroidAppHelper;->currentApplication()Landroid/app/Application;

    move-result-object v0

    if-nez v0, :cond_5

    .line 209
    const-string p0, "context"

    new-instance v0, Ljava/lang/Throwable;

    const-string v1, "no application context"

    invoke-direct {v0, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/HookInstaller;->logAutoMarkError(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    .line 212
    :cond_5
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.vivo.camera.unlock.ACTION_AUTO_MARK_LOG"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 213
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.vivo.camera.unlock"

    const-string v4, "com.vivo.camera.unlock.AutoMarkReceiver"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 215
    const-string v2, "token"

    const-string v3, "vcu-auto-log-9c4f2e7a"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 217
    const-string v2, "file"

    invoke-virtual {v1, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_6
    const/16 v2, 0x20

    .line 219
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 220
    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "log auto-mark broadcast: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string p0, "<latest>"

    :cond_7
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    goto :goto_2

    .line 206
    :goto_1
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_8
    :goto_2
    return-void
.end method

.method public static overrideProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 305
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 309
    iget-object v2, v0, Lcom/vivo/camera/unlock/UnlockConfig;->extraProps:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 310
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-gtz v3, :cond_5

    .line 313
    :cond_0
    iget-object v2, v0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    const-string v2, "ro.product.model.bbk"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 314
    iget-object v2, v0, Lcom/vivo/camera/unlock/UnlockConfig;->spoofModel:Ljava/lang/String;

    goto :goto_1

    .line 316
    :cond_1
    iget-boolean v2, v0, Lcom/vivo/camera/unlock/UnlockConfig;->forceCN:Z

    if-eqz v2, :cond_2

    const-string v2, "ro.vivo.product.overseas"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 317
    const-string v2, "no"

    goto :goto_1

    .line 319
    :cond_2
    iget-boolean v0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->engineeringMode:Z

    if-eqz v0, :cond_4

    .line 320
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->ENGINEERING_PROPS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v0, v3

    .line 321
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 322
    const-string v2, "true"

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move-object v2, v1

    :cond_5
    :goto_1
    return-object v2
.end method

.method private static sortPhotoFilterResult(Ljava/util/List;)V
    .locals 7

    if-eqz p0, :cond_b

    .line 930
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 933
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "id"

    if-eqz v1, :cond_1

    .line 934
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 939
    :try_start_0
    invoke-static {v1, v2}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 940
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/vivo/camera/unlock/FilterPatcher;->isRemovedPhotoFilter(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 941
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    goto :goto_0

    .line 946
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x0

    .line 949
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 950
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.android.camera.entity.FilterDataEntity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 953
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 954
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 959
    :try_start_1
    invoke-static {v3, v2}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 960
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 961
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    goto :goto_1

    .line 966
    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 967
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 968
    invoke-static {}, Lcom/vivo/camera/unlock/FilterPatcher;->photoFilterOrder()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 969
    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 971
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 972
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_4
    goto :goto_2

    .line 975
    :cond_5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 980
    :try_start_2
    invoke-static {v4, v2}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 981
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_6

    invoke-virtual {v3, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v5, :cond_7

    .line 986
    :catchall_2
    :cond_6
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    goto :goto_3

    .line 988
    :cond_8
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ne v0, v3, :cond_9

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 989
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 990
    invoke-interface {p0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 992
    :cond_9
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz p0, :cond_b

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz p0, :cond_b

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    const-string v0, "photo_filter_order"

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 993
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 994
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 996
    :try_start_3
    invoke-static {v3, v2}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    goto :goto_4

    .line 1000
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "photo filter order "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method private static tryInjectX300(Ljava/lang/ClassLoader;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 6

    .line 2230
    const-string v0, "com.android.camera.entity.FilterDataEntity"

    :try_start_0
    instance-of v1, p1, Ljava/util/List;

    if-eqz v1, :cond_2

    .line 2233
    check-cast p1, Ljava/util/List;

    .line 2234
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    .line 2237
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 2238
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2241
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2242
    const-string v4, "humanity_life"

    const-string v5, "id"

    invoke-static {v3, v5}, Lcom/vivo/camera/unlock/HookInstaller;->xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_0
    goto :goto_0

    .line 2246
    :cond_1
    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2247
    const-string v2, "com.android.camera.entity.FilterDataEntity$FilterExtra"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 2248
    invoke-static {p0, v0, v1, p1}, Lcom/vivo/camera/unlock/HookInstaller;->appendX300Filters(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 2250
    sget-object p1, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300_try_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2251
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "x300 tryInject failed via "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static x300ApplyLutPath(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 6

    const-string v0, "x300 lut "

    const-string v1, "x300_lut_"

    const-string v2, "/sdcard/Download/"

    const-string v3, "/sdcard/Download/DSH-Go/X300LUTs/"

    if-eqz p0, :cond_1

    .line 1032
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->x300LutFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1037
    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1038
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1039
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1040
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v3, v2

    .line 1044
    :cond_0
    const-string v2, "b"

    invoke-static {p0, v2, v3}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1045
    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz p0, :cond_1

    sget-object p0, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 1046
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1049
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->LOGGED:Ljava/util/Set;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "x300_lut_err_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1050
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 lut path failed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static x300CaptureValue(I)I
    .locals 1

    const/16 v0, 0xeb

    if-eq p0, v0, :cond_4

    const/16 v0, 0x8c2

    if-eq p0, v0, :cond_3

    const/16 v0, 0x91e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1457

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1463

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_0
    const/16 p0, 0x77

    goto :goto_0

    :pswitch_1
    const/16 p0, 0x70

    goto :goto_0

    :pswitch_2
    const/16 p0, 0xa3

    goto :goto_0

    :pswitch_3
    const/16 p0, 0x90

    goto :goto_0

    :pswitch_4
    const/16 p0, 0x8f

    goto :goto_0

    :pswitch_5
    const/16 p0, 0x76

    goto :goto_0

    :pswitch_6
    const/16 p0, 0x74

    goto :goto_0

    :pswitch_7
    const/16 p0, 0x8d

    goto :goto_0

    :pswitch_8
    const/16 p0, 0x8e

    goto :goto_0

    :pswitch_9
    const/16 p0, 0x98

    goto :goto_0

    :cond_0
    const/16 p0, 0x75

    goto :goto_0

    :cond_1
    const/16 p0, 0x7b

    goto :goto_0

    :cond_2
    const/16 p0, 0x71

    goto :goto_0

    :cond_3
    const/16 p0, 0xa7

    goto :goto_0

    :cond_4
    const/16 p0, 0x88

    :goto_0
    return p0

    :pswitch_data_0
    .packed-switch 0xc8
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8b6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static x300IconPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2118
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->X300_ICON_IDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2119
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2120
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/sdcard/Download/DSH-Go/X300Icons/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2121
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    .line 2124
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/sdcard/Download/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2125
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v0, p0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private static x300LoadIcon(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 2135
    sget-object v0, Lcom/vivo/camera/unlock/HookInstaller;->sX300IconCache:Ljava/util/Map;

    monitor-enter v0

    .line 2136
    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 2138
    monitor-exit v0

    goto :goto_0

    .line 2140
    :cond_0
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2142
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2144
    :cond_1
    monitor-exit v0

    :goto_0
    return-object v1

    .line 2145
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method private static x300LutFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1008
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "5219"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0xe

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "5207"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "2334"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0xc

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "2242"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0xb

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "2236"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "2235"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0x9

    goto :goto_0

    :sswitch_6
    const-string v0, "2234"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :sswitch_7
    const-string v0, "2233"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x7

    goto :goto_0

    :sswitch_8
    const-string v0, "2232"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x6

    goto :goto_0

    :sswitch_9
    const-string v0, "2231"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x5

    goto :goto_0

    :sswitch_a
    const-string v0, "2230"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :sswitch_b
    const-string v0, "235"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :sswitch_c
    const-string v0, "202"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :sswitch_d
    const-string v0, "201"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :sswitch_e
    const-string v0, "200"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    packed-switch v1, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_1

    .line 1013
    :pswitch_0
    const-string p0, "filter_5219.png"

    goto :goto_1

    .line 1015
    :pswitch_1
    const-string p0, "filter_5207.png"

    goto :goto_1

    .line 1017
    :pswitch_2
    const-string p0, "filter_2334.png"

    goto :goto_1

    .line 1020
    :pswitch_3
    const-string p0, "filter_2242.png"

    goto :goto_1

    .line 1014
    :pswitch_4
    const-string p0, "filter_2236.png"

    goto :goto_1

    .line 1009
    :pswitch_5
    const-string p0, "filter_2235.png"

    goto :goto_1

    .line 1019
    :pswitch_6
    const-string p0, "filter_2234.png"

    goto :goto_1

    .line 1010
    :pswitch_7
    const-string p0, "filter_2233.png"

    goto :goto_1

    .line 1011
    :pswitch_8
    const-string p0, "filter_2232.png"

    goto :goto_1

    .line 1012
    :pswitch_9
    const-string p0, "filter_2231.png"

    goto :goto_1

    .line 1018
    :pswitch_a
    const-string p0, "filter_2230.png"

    goto :goto_1

    .line 1016
    :pswitch_b
    const-string p0, "filter_235.png"

    goto :goto_1

    .line 1021
    :pswitch_c
    const-string p0, "filter_202.png"

    goto :goto_1

    .line 1022
    :pswitch_d
    const-string p0, "filter_201.png"

    goto :goto_1

    .line 1023
    :pswitch_e
    const-string p0, "filter_200.png"

    :goto_1
    return-object p0

    :sswitch_data_0
    .sparse-switch
        0xc1b2 -> :sswitch_e
        0xc1b3 -> :sswitch_d
        0xc1b4 -> :sswitch_c
        0xc214 -> :sswitch_b
        0x177c9d -> :sswitch_a
        0x177c9e -> :sswitch_9
        0x177c9f -> :sswitch_8
        0x177ca0 -> :sswitch_7
        0x177ca1 -> :sswitch_6
        0x177ca2 -> :sswitch_5
        0x177ca3 -> :sswitch_4
        0x177cbe -> :sswitch_3
        0x178062 -> :sswitch_2
        0x18d964 -> :sswitch_1
        0x18d985 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static xGetInt(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2279
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 2283
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2284
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 2281
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static xGetObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2270
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 2274
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2275
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2272
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2297
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 2301
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2302
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    return-void

    .line 2299
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static xSetIntOpt(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1

    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/HookInstaller;->xSetInt(Ljava/lang/Object;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    return-void
.end method

.method private static xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2288
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/HookInstaller;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 2292
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2293
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 2290
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static hookX100FilterDataInject(Ljava/lang/ClassLoader;)V
    .locals 5

    :try_start_0
    const-string v0, "j4.a"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "com.android.camera.entity.FilterDataEntity"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "com.android.camera.entity.FilterDataEntity$FilterExtra"

    invoke-static {v3, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    new-instance v4, Lcom/vivo/camera/unlock/HookInstaller$31;

    invoke-direct {v4, p0, v2, v3}, Lcom/vivo/camera/unlock/HookInstaller$31;-><init>(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)V

    const-string v2, "d"

    invoke-static {v0, v2, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "x100 filter data inject hook installed"

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "x100 filter data hook failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookX300FilterLutBridge(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "u6.b"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Lcom/vivo/camera/unlock/HookInstaller$67;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/HookInstaller$67;-><init>()V

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "x300 filter lut bridge hooked: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "x300 filter lut bridge failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static x300ApplyFilterInfo(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 4

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    :try_start_0
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->x300LutFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/sdcard/Download/DSH-Go/X300LUTs/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/sdcard/Download/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    const-string v2, "a"

    invoke-static {p0, v2, v0}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "b"

    invoke-static {p0, v2, v1}, Lcom/vivo/camera/unlock/HookInstaller;->xSetObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    return-void
.end method
