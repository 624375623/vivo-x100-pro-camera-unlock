.class public final Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;
    }
.end annotation


# static fields
.field private static final ENTRIES:[Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

.field private static final FALLBACK_ICON_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/X300Icons/"

.field private static final ICONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/X500MovieLUTIcons/"

.field private static final LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LUT_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/X500MovieLUTs/"

.field private static final LUT_FILES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final REQUEST_CODE_IMPORT_LUTS:I = 0x4c55

.field private static final TAG:Ljava/lang/String; = "[X90MovieLutExt]"

.field private static final USER_LUT_CACHE_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/UserMovieLUTs/.cache"

.field private static final USER_LUT_DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go/UserMovieLUTs"

.field private static final USER_LUT_IDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final USER_LUT_MAX:I = 0x32

.field private static final USER_LUT_PATHS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final USER_LUT_VALUE_BASE:I = 0x1f4

.field private static volatile s4kTargetHeight:I

.field private static volatile s4kTargetWidth:I

.field private static volatile sBlur4k:Z

.field private static volatile sInstalled:Z

.field private static volatile sLutExt:Z

.field private static volatile sResultHooked:Z

.field private static volatile sSettingManager:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/16 v0, 0x19

    .line 78
    new-array v0, v0, [Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v5, "new_filter_natural_portrait.png"

    const-string v6, "ic_filter_name_natural_portrait.webp"

    const-string v2, "x500_natural_portrait"

    const-string v3, "\u81ea\u7136\u4eba\u50cf"

    const/16 v4, 0xb3

    invoke-direct/range {v1 .. v6}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_warm_time.png"

    const-string v8, "ic_filter_name_warm_time.webp"

    const-string v4, "x500_warm_time"

    const-string v5, "\u6e29\u99a8\u65f6\u5149"

    const/16 v6, 0xb5

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_summer_sea.png"

    const-string v8, "ic_filter_name_summer_sea_breeze.webp"

    const-string v4, "x500_summer_sea_breeze"

    const-string v5, "\u590f\u65e5\u6d77\u98ce"

    const/16 v6, 0xaf

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x2

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_retro.png"

    const-string v8, "ic_filter_name_retro_color.webp"

    const-string v4, "x500_retro_color"

    const-string v5, "\u590d\u53e4\u8272\u5f69"

    const/16 v6, 0xad

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x3

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_hk_night.png"

    const-string v8, "ic_filter_name_harbor_wind_night.webp"

    const-string v4, "x500_harbor_wind_night"

    const-string v5, "\u6e2f\u98ce\u591c\u8272"

    const/16 v6, 0xb1

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x4

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_cold_white.png"

    const-string v8, "ic_movie_lut_name_cold_glue.webp"

    const-string v4, "x500_cold_white"

    const-string v5, "\u51b7\u767d"

    const/16 v6, 0xbb

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x5

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_negative.png"

    const-string v8, "ic_movie_lut_name_fuji_nc.webp"

    const-string v4, "x500_negative"

    const-string v5, "\u8d1f\u7247"

    const/16 v6, 0xba

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x6

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_positive_lut.png"

    const-string v8, "ic_movie_lut_name_positive.webp"

    const-string v4, "x500_positive"

    const-string v5, "\u6b63\u7247"

    const/16 v6, 0xbe

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x7

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_clear_blue_lut.png"

    const-string v8, "ic_movie_lut_name_clear_blue.webp"

    const-string v4, "x500_clear_blue"

    const-string v5, "\u6e05\u900f\u84dd\u8c03"

    const/16 v6, 0xbf

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x8

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_grapefruit.png"

    const-string v8, "filter_new_type_lut_xiyou.webp"

    const-string v4, "x500_grapefruit"

    const-string v5, "\u897f\u67da"

    const/16 v6, 0xb8

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x9

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_nightwind.png"

    const-string v8, "filter_new_type_lut_wanfeng.webp"

    const-string v4, "x500_night_wind"

    const-string v5, "\u665a\u98ce"

    const/16 v6, 0xb9

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0xa

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_marca.png"

    const-string v8, "filter_new_type_lut_makalong.webp"

    const-string v4, "x500_marca"

    const-string v5, "\u9a6c\u5361\u9f99"

    const/16 v6, 0xb7

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0xb

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_yogurt.png"

    const-string v8, "filter_new_type_lut_youge.webp"

    const-string v4, "x500_yogurt"

    const-string v5, "\u4f18\u683c"

    const/16 v6, 0xb6

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0xc

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_color_vivid.png"

    const-string v8, "stylecolor_bright_item_en.webp"

    const-string v4, "x500_stylecolor_vivid"

    const-string v5, "\u9c9c\u660e"

    const/16 v6, 0xbd

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0xd

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_stylecolor_film.png"

    const-string v8, "stylecolor_film_item.webp"

    const-string v4, "x500_stylecolor_film"

    const-string v5, "\u8d28\u611f"

    const/16 v6, 0xc2

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0xe

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_black_and_white.png"

    const-string v8, "stylecolor_black_and_white_item.webp"

    const-string v4, "x500_black_and_white"

    const-string v5, "\u9ed1\u767d"

    const/16 v6, 0xc1

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0xf

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_fushi_cc.png"

    const-string v8, "ic_filter_name_retro_color.webp"

    const-string v4, "x500_fushi_cc"

    const-string v5, "\u6d53\u90c1"

    const/16 v6, 0xc4

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x10

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_filter_ricoh_gr.png"

    const-string v8, "stylecolor_ricoh_gr_item.webp"

    const-string v4, "x500_ricoh_gr"

    const-string v5, "\u8ffd\u5149"

    const/16 v6, 0xc6

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x11

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_new_zeiss_nature.png"

    const-string v8, "ic_filter_new_zeiss_nature_item.webp"

    const-string v4, "x500_new_zeiss_nature"

    const-string v5, "\u81ea\u7136"

    const/16 v6, 0xc5

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x12

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_modern_film.png"

    const-string v8, "ic_movie_lut_name_modern.webp"

    const-string v4, "x500_modern_film"

    const-string v5, "\u4e2d\u6027\u767d"

    const/16 v6, 0x193

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x13

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_sunny_day.png"

    const-string v8, "ic_movie_lut_name_sunnyday.webp"

    const-string v4, "x500_sunny_day"

    const-string v5, "\u6674\u5929"

    const/16 v6, 0x194

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x14

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_daylight_film.png"

    const-string v8, "ic_movie_lut_name_daylight_film.webp"

    const-string v4, "x500_daylight_film"

    const-string v5, "\u65e5\u5149\u80f6\u7247"

    const/16 v6, 0x199

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x15

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_cold_silver_salt.png"

    const-string v8, "ic_movie_lut_name_cool_silver.webp"

    const-string v4, "x500_cold_silver_salt"

    const-string v5, "\u6e05\u51b7\u94f6\u76d0"

    const/16 v6, 0x198

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x16

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_5207.png"

    const-string v8, "ic_filter_name_retro_color.webp"

    const-string v4, "x90exp_warm_movie"

    const-string v5, "\u6696\u5149"

    const/16 v6, 0x192

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x17

    aput-object v3, v0, v4

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    const-string v7, "new_movie_lut_5219.png"

    const-string v8, "ic_filter_name_retro_color.webp"

    const-string v4, "x500_cold_shadow_movie"

    const-string v5, "\u51b7\u5f71"

    const/16 v6, 0x191

    invoke-direct/range {v3 .. v8}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/16 v4, 0x18

    aput-object v3, v0, v4

    sput-object v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ENTRIES:[Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    .line 131
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->LUT_FILES:Ljava/util/Map;

    .line 132
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_PATHS:Ljava/util/Map;

    .line 133
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_IDS:Ljava/util/Map;

    .line 134
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ICONS:Ljava/util/Map;

    .line 135
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    sput-object v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->LOGGED:Ljava/util/Set;

    .line 136
    sput-boolean v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sInstalled:Z

    .line 137
    sput-boolean v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sLutExt:Z

    .line 138
    sput-boolean v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sBlur4k:Z

    .line 139
    sput-boolean v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sResultHooked:Z

    const/16 v1, 0xf00

    .line 141
    sput v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->s4kTargetWidth:I

    const/16 v1, 0x870

    .line 142
    sput v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->s4kTargetHeight:I

    .line 145
    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 146
    iget-object v4, v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->lutFile:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 147
    sget-object v4, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->LUT_FILES:Ljava/util/Map;

    iget v5, v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->value:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    iget-object v3, v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->lutFile:Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->addEntries(Ljava/lang/Object;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V
    .locals 0

    .line 51
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->confirmDeleteLut(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1100(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V
    .locals 0

    .line 51
    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->deleteUserLutFile(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1200(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->applyLutPath(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/String;)Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->findEntry(Ljava/lang/String;)Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;)Landroid/graphics/Bitmap;
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->loadIcon(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->applyNormalVideoRecordTypeAfterY1(Ljava/lang/Object;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method static synthetic access$1600(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->currentVideoLook(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Ljava/lang/Object;)Z
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->isSupported4k30(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->forcePreviewSize(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900()I
    .locals 1

    .line 51
    sget v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->s4kTargetWidth:I

    return v0
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2000()I
    .locals 1

    .line 51
    sget v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->s4kTargetHeight:I

    return v0
.end method

.method static synthetic access$300(Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/app/Activity;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->launchLutPicker(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/Object;Landroid/app/Activity;)V
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->showDeleteLutDialog(Ljava/lang/Object;Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->showLutQuickMenu(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->handlePickedLuts(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$800(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->queryDisplayName(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static addEntries(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 201
    const-string v0, "mSetting"

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 205
    sput-object p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sSettingManager:Ljava/lang/Object;

    .line 206
    const-string v0, "getCurrentModuleId"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 207
    const-string v2, "getModuleId"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 208
    const-string v2, "video"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "video_advanced"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 211
    :cond_0
    const-string v2, "findListPreferenceFromKey"

    const-string v3, "pref_camera_movie_lut_key"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 215
    const-string v2, "getPreferenceData"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 216
    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :cond_c

    .line 219
    check-cast v2, Ljava/util/List;

    .line 220
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 222
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    .line 224
    sget-object v5, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_PATHS:Ljava/util/Map;

    monitor-enter v5

    .line 225
    :try_start_0
    invoke-interface {v5}, Ljava/util/Map;->clear()V

    .line 226
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 227
    sget-object v6, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_IDS:Ljava/util/Map;

    monitor-enter v6

    .line 228
    :try_start_1
    invoke-interface {v6}, Ljava/util/Map;->clear()V

    .line 229
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v5, 0x0

    move v6, v1

    move v7, v6

    .line 230
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_5

    .line 231
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 236
    :try_start_2
    const-string v9, "id"

    invoke-static {v8, v9}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 237
    instance-of v10, v9, Ljava/lang/String;

    if-eqz v10, :cond_4

    .line 238
    move-object v10, v9

    check-cast v10, Ljava/lang/String;

    .line 239
    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 240
    const-string v11, "provence"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    move-object v5, v8

    .line 243
    :cond_1
    const-string v8, "add"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, "diy_"

    invoke-virtual {v10, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    :cond_2
    if-ge v6, v4, :cond_3

    move v4, v6

    .line 246
    :cond_3
    const-string v8, "add"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v8, :cond_4

    const/4 v7, 0x1

    :catchall_0
    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_5
    if-nez v5, :cond_6

    .line 253
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    .line 254
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 256
    :cond_6
    sget-object v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ENTRIES:[Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    array-length v6, v2

    move v8, v1

    :goto_1
    if-ge v8, v6, :cond_a

    aget-object v9, v2, v8

    .line 257
    iget-object v10, v9, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    invoke-interface {v3, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    .line 261
    :try_start_3
    invoke-static {v9, v5}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newEntity(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    .line 262
    const-string v11, "getPreferenceData"

    new-array v12, v1, [Ljava/lang/Object;

    invoke-static {p0, v11, v12}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 263
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-gt v4, v12, :cond_7

    if-gez v4, :cond_8

    .line 264
    :cond_7
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v4

    .line 266
    :cond_8
    const-string v11, "addPreferenceData"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v10, v12}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {p0, v11, v10}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    .line 268
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "added "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v9, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " value="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v9, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->value:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v10

    .line 270
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "append_err_"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, v9, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "append "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v9, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " failed: "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v11, v9}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 273
    :cond_a
    invoke-static {p0, v5, v4, v3, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->addUserEntries(Ljava/lang/Object;Ljava/lang/Object;ILjava/util/Set;Ljava/lang/String;)I

    if-nez v7, :cond_b

    .line 276
    :try_start_4
    const-string v2, "getPreferenceData"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 277
    invoke-static {p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newAddEntity(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v4

    .line 278
    const-string v5, "addPreferenceData"

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v5, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "added import entry ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v2

    .line 281
    const-string v4, "add_entry_err"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "add import entry failed: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    :cond_b
    :goto_3
    const-string v2, "dsh_delete"

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 286
    :try_start_5
    const-string v2, "getPreferenceData"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 287
    invoke-static {p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newDeleteEntity(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object p1

    .line 288
    const-string v2, "addPreferenceData"

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v2, p1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "added delete entry ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    .line 291
    const-string p1, "delete_entry_err"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "add delete entry failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_4
    return-void

    .line 229
    :goto_5
    :try_start_6
    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw p0

    :catchall_4
    move-exception p0

    goto :goto_5

    .line 226
    :goto_6
    :try_start_7
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    throw p0

    :catchall_5
    move-exception p0

    goto :goto_6
.end method

.method private static addUserEntries(Ljava/lang/Object;Ljava/lang/Object;ILjava/util/Set;Ljava/lang/String;)I
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    if-eqz v2, :cond_1

    .line 396
    new-instance v0, Ljava/io/File;

    const-string v4, "/sdcard/Download/DSH-Go/UserMovieLUTs"

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 397
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_0

    .line 398
    const-string v0, "user_dir_err"

    const-string v1, "create user LUT dir failed: /sdcard/Download/DSH-Go/UserMovieLUTs"

    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 401
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_2

    :cond_1
    :goto_0
    move/from16 v7, p2

    return v7

    .line 405
    :cond_2
    new-instance v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$2;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$2;-><init>()V

    invoke-static {v4, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 412
    array-length v5, v4

    const/4 v6, 0x0

    move/from16 v7, p2

    move v8, v6

    move v9, v8

    :goto_1
    if-ge v8, v5, :cond_b

    aget-object v17, v4, v8

    const/16 v10, 0x32

    if-ge v9, v10, :cond_b

    if-eqz v17, :cond_a

    .line 416
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_a

    .line 419
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 420
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_a

    const-string v11, "."

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_a

    .line 423
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 426
    const-string v12, ".cube"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 427
    invoke-static/range {v17 .. v17}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ensureConvertedCube(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    .line 428
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    add-int/lit8 v12, v12, -0x5

    invoke-virtual {v10, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    .line 429
    :cond_3
    const-string v12, ".png"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_a

    .line 430
    invoke-static/range {v17 .. v17}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->isLutPng(Ljava/io/File;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 431
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v11, "user_bad_png_"

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "skip non-1024x32 LUT PNG: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 434
    :cond_4
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    .line 435
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    add-int/lit8 v12, v12, -0x4

    invoke-virtual {v10, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    :goto_2
    if-eqz v11, :cond_a

    .line 442
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_5

    .line 443
    const-string v12, "user_lut"

    .line 445
    :cond_5
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0x12

    if-le v13, v14, :cond_6

    .line 446
    invoke-virtual {v12, v6, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    :cond_6
    add-int/lit16 v13, v9, 0x1f4

    .line 449
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "dsh_user_"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x1

    .line 451
    :goto_3
    invoke-interface {v3, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_7

    .line 452
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v6, "dsh_user_"

    invoke-direct {v14, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v15, 0x1

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    move v15, v6

    goto :goto_3

    .line 455
    :cond_7
    :try_start_0
    invoke-static {v2, v14, v12, v13}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newUserEntity(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v6

    .line 456
    sget-object v15, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_PATHS:Ljava/util/Map;

    monitor-enter v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 457
    :try_start_1
    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    monitor-exit v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 459
    :try_start_2
    const-string v0, "getPreferenceData"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const/4 v11, 0x0

    :try_start_3
    new-array v15, v11, [Ljava/lang/Object;

    invoke-static {v1, v0, v15}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-ltz v7, :cond_8

    .line 460
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v15

    if-le v7, v15, :cond_9

    .line 461
    :cond_8
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    .line 463
    :cond_9
    const-string v0, "addPreferenceData"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v6, v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v1, v0, v6}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    .line 465
    invoke-interface {v3, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 466
    sget-object v6, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_IDS:Ljava/util/Map;

    monitor-enter v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 467
    :try_start_4
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v0, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    add-int/lit8 v9, v9, 0x1

    .line 470
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "added user LUT "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " value="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v12, p4

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_8

    .line 468
    :goto_4
    :try_start_6
    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    const/4 v11, 0x0

    .line 458
    :goto_5
    :try_start_8
    monitor-exit v15
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    goto :goto_6

    :catchall_3
    move-exception v0

    goto :goto_5

    :catchall_4
    move-exception v0

    const/4 v11, 0x0

    .line 472
    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v13, "user_add_err_"

    invoke-direct {v6, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "add user LUT failed "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ": "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_a
    :goto_7
    move v11, v6

    :goto_8
    add-int/lit8 v8, v8, 0x1

    move v6, v11

    goto/16 :goto_1

    :cond_b
    if-lez v9, :cond_c

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "user LUT count="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :cond_c
    return v7
.end method

.method private static applyLutPath(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 5

    const-string v0, "mapped movieValue "

    const-string v1, "path_"

    if-eqz p0, :cond_1

    .line 1246
    sget-object v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_PATHS:Ljava/util/Map;

    monitor-enter v2

    .line 1247
    :try_start_0
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1248
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_0

    .line 1250
    sget-object v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->LUT_FILES:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 1252
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/sdcard/Download/DSH-Go/X500MovieLUTs/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_0
    if-eqz v3, :cond_1

    .line 1259
    :try_start_1
    const-string v2, "b"

    invoke-static {p0, v2, v3}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1260
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1262
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "path_err_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "map failed for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void

    .line 1248
    :goto_1
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_1
.end method

.method private static applyNormalVideoRecordTypeAfterY1(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1331
    const-string v0, "mSettingManager"

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1332
    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->currentVideoLook(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1336
    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->isSupported4k30(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1339
    const-string v0, "com.android.camera.constant.video.RecordType"

    const/4 v2, 0x0

    invoke-static {v0, v2, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 1340
    const-string v0, "GL_RECORDER"

    invoke-static {p1, v0}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1341
    const-string v0, "F"

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1342
    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1343
    invoke-static {p0, v0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1344
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "normal-video Y1 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " forced GL_RECORDER (was "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static buildLutTexture([FI)Landroid/graphics/Bitmap;
    .locals 12

    const v0, 0x8000

    .line 1143
    :try_start_0
    new-array v1, v0, [I

    const/4 v0, 0x3

    .line 1144
    new-array v7, v0, [F

    const/4 v0, 0x0

    move v8, v0

    :goto_0
    const/16 v9, 0x20

    if-ge v8, v9, :cond_2

    move v10, v0

    :goto_1
    if-ge v10, v9, :cond_1

    move v11, v0

    :goto_2
    if-ge v11, v9, :cond_0

    int-to-float v4, v11

    const/high16 v3, 0x41f80000    # 31.0f

    div-float/2addr v4, v3

    int-to-float v5, v8

    div-float/2addr v5, v3

    int-to-float v6, v10

    div-float/2addr v6, v3

    move-object v2, p0

    move v3, p1

    .line 1150
    invoke-static/range {v2 .. v7}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sampleCube([FIFFF[F)V

    .line 1151
    aget p0, v7, v0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->clamp8(F)I

    move-result p0

    const/4 p1, 0x1

    .line 1152
    aget p1, v7, p1

    invoke-static {p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->clamp8(F)I

    move-result p1

    const/4 v4, 0x2

    .line 1153
    aget v4, v7, v4

    invoke-static {v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->clamp8(F)I

    move-result v4

    shl-int/lit8 v5, v8, 0xa

    shl-int/lit8 v6, v10, 0x5

    add-int/2addr v5, v6

    add-int/2addr v5, v11

    .line 1154
    invoke-static {p0, p1, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    aput p0, v1, v5

    add-int/lit8 v11, v11, 0x1

    move-object p0, v2

    move p1, v3

    goto :goto_2

    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1158
    :cond_2
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 p1, 0x400

    invoke-static {p1, v9, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/16 v6, 0x400

    const/16 v7, 0x20

    const/4 v2, 0x0

    const/16 v3, 0x400

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1159
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1162
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "build LUT texture failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "cube_build_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_3
    return-object v0
.end method

.method private static clamp8(F)I
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-ltz v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    :cond_0
    move p0, v0

    :cond_1
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    .line 1169
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static confirmDeleteLut(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V
    .locals 3

    const-string v0, "\u786e\u5b9a\u5220\u9664 \""

    .line 927
    :try_start_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5220\u9664 LUT"

    .line 928
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 929
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"\uff1f"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5220\u9664"

    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;

    invoke-direct {v2, p0, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;-><init>(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V

    .line 930
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    .line 936
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 937
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 939
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "delete LUT confirm failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "delete_confirm_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static currentFilterId(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    .line 1458
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-class v3, [Ljava/lang/Class;

    aput-object v3, v0, v1

    const-string v1, "pref_camera_filter_key"

    new-array v2, v2, [Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getSettingValueFromKey"

    invoke-static {p0, v2, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1460
    const-string p0, "none"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static currentLutId(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    .line 1452
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-class v3, [Ljava/lang/Class;

    aput-object v3, v0, v1

    const-string v1, "pref_camera_movie_lut_key"

    new-array v2, v2, [Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getSettingValueFromKey"

    invoke-static {p0, v2, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1454
    const-string p0, "none"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static currentStyleBlurId(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    .line 1464
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-class v3, [Ljava/lang/Class;

    aput-object v3, v0, v1

    const-string v1, "pref_custom_style_blur_key"

    new-array v2, v2, [Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getSettingValueFromKey"

    invoke-static {p0, v2, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1466
    const-string p0, "none"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static currentVideoLook(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 1361
    sget-boolean v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sLutExt:Z

    if-eqz v0, :cond_1

    .line 1362
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->currentLutId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1363
    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->isMovieLutSelected(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1364
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "LUT "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1366
    :cond_0
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->currentFilterId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1367
    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->isVideoFilterSelected(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1368
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "filter "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1371
    :cond_1
    sget-boolean v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sBlur4k:Z

    if-eqz v0, :cond_2

    .line 1372
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->currentStyleBlurId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1373
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->isStyleBlurSelected(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1374
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "styleBlur "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static deleteUserLutFile(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V
    .locals 8

    .line 944
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 946
    sget-object v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_IDS:Ljava/util/Map;

    monitor-enter v1

    .line 947
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 948
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-nez v2, :cond_0

    .line 950
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dsh_user_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_0
    if-eqz p0, :cond_1

    .line 956
    :try_start_1
    const-string v1, "m"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    :goto_0
    const/4 v1, 0x1

    const/4 v3, 0x0

    if-nez p0, :cond_2

    .line 961
    :try_start_2
    sget-object p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sSettingManager:Ljava/lang/Object;

    :cond_2
    if-eqz p0, :cond_3

    .line 964
    const-string v4, "getSettingValueFromKey"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v3

    const-class v6, [Ljava/lang/Class;

    aput-object v6, v5, v1

    const-string v6, "pref_camera_movie_lut_key"

    new-array v7, v3, [Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {p0, v4, v5, v6}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 966
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 967
    const-string v2, "changeSetting"

    const-string v4, "pref_camera_movie_lut_key"

    const-string v5, "none"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 971
    const-string v2, "delete_clear_sel_err"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "clear selected LUT failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    .line 975
    :cond_3
    :goto_1
    :try_start_3
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 977
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "delete_file_err_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "delete file failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    .line 979
    :goto_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "delete user LUT "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ok="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    .line 980
    sget-object p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->USER_LUT_IDS:Ljava/util/Map;

    monitor-enter p0

    .line 981
    :try_start_4
    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 982
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v3, :cond_4

    .line 984
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u5df2\u5220\u9664 "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\uff0c\u8bf7\u5173\u95ed\u5e76\u91cd\u65b0\u6253\u5f00\u76f8\u673a\u5237\u65b0\u5217\u8868"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 985
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_3

    .line 987
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u5220\u9664\u5931\u8d25\uff1a"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void

    .line 982
    :goto_4
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p1

    :catchall_3
    move-exception p1

    goto :goto_4

    .line 948
    :goto_5
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw p0

    :catchall_4
    move-exception p0

    goto :goto_5
.end method

.method private static ensureActivityResultHook(Landroid/app/Activity;)V
    .locals 7

    .line 701
    sget-boolean v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sResultHooked:Z

    if-nez v0, :cond_3

    .line 704
    const-class v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;

    monitor-enter v0

    .line 705
    :try_start_0
    sget-boolean v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sResultHooked:Z

    if-eqz v1, :cond_0

    .line 706
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_3

    .line 710
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    if-eqz p0, :cond_1

    if-nez v1, :cond_1

    .line 713
    :try_start_2
    const-string v3, "onActivityResult"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    const-class v2, Landroid/content/Intent;

    const/4 v5, 0x2

    aput-object v2, v4, v5

    invoke-virtual {p0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 716
    :catchall_0
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    :goto_1
    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 720
    const-string p0, "result_method_missing"

    const-string v1, "LUT picker: onActivityResult not found"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 721
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    .line 723
    :cond_2
    :try_start_5
    new-instance p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$7;

    invoke-direct {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$7;-><init>()V

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 744
    sput-boolean v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sResultHooked:Z

    .line 745
    const-string p0, "LUT picker result hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 747
    :try_start_6
    const-string v1, "result_hook_err"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LUT picker result hook failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    :goto_2
    monitor-exit v0

    :cond_3
    :goto_3
    return-void

    :goto_4
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0

    :catchall_2
    move-exception p0

    goto :goto_4
.end method

.method private static ensureConvertedCube(Ljava/io/File;)Ljava/lang/String;
    .locals 12

    const-string v0, "PNG encode failed: "

    const-string v1, "write converted LUT failed: "

    const-string v2, "cube_png_err_"

    const-string v3, "cube_write_err_"

    .line 1027
    new-instance v4, Ljava/io/File;

    const-string v5, "/sdcard/Download/DSH-Go/UserMovieLUTs/.cache"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1028
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1029
    const-string p0, "user_cache_err"

    const-string v0, "create LUT cache dir failed"

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    return-object v6

    .line 1032
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1033
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ".png"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1034
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1035
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v4

    const-wide/16 v8, 0x0

    if-eqz v4, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v4, v4, v8

    if-lez v4, :cond_1

    .line 1036
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    return-object v6

    :cond_1
    const/4 v4, 0x1

    .line 1038
    new-array v4, v4, [I

    .line 1039
    invoke-static {p0, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->parseCubeFile(Ljava/io/File;[I)[F

    move-result-object v5

    if-eqz v5, :cond_5

    const/4 v10, 0x0

    .line 1040
    aget v4, v4, v10

    const/4 v10, 0x2

    if-lt v4, v10, :cond_5

    .line 1044
    invoke-static {v5, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->buildLutTexture([FI)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 1050
    :try_start_0
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1051
    :try_start_1
    sget-object v10, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v11, 0x64

    invoke-virtual {v4, v10, v11, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 1052
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1055
    :cond_2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1062
    :try_start_2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1066
    :catchall_0
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1068
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p0, v0, v8

    if-lez p0, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_0

    :catchall_2
    move-exception v0

    move-object v5, v6

    .line 1057
    :goto_0
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v5, :cond_3

    .line 1062
    :goto_1
    :try_start_4
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1066
    :catchall_3
    :cond_3
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    :catchall_4
    move-exception p0

    if-eqz v5, :cond_4

    .line 1062
    :try_start_5
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 1066
    :catchall_5
    :cond_4
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1067
    throw p0

    .line 1041
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cube_unsupported_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unsupported cube: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-object v6
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    :goto_0
    if-eqz p0, :cond_1

    .line 684
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 685
    check-cast p0, Landroid/app/Activity;

    goto :goto_1

    .line 687
    :cond_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 688
    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    move-object p0, v0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private static findEntry(Ljava/lang/String;)Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;
    .locals 5

    .line 1560
    sget-object v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ENTRIES:[Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 1561
    iget-object v4, v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :cond_1
    return-object v3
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

    .line 1629
    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 1631
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1633
    :catchall_0
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private static forcePreviewSize(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1531
    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1535
    const-string v1, "getWidth"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-static {v0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1536
    const-string v3, "getHeight"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-static {v0, v3, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1537
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v4, 0xf00

    if-ge v3, v4, :cond_1

    .line 1540
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1541
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-lez v3, :cond_1

    if-lez v5, :cond_1

    int-to-double v5, v5

    const-wide/high16 v7, 0x40ae000000000000L    # 3840.0

    mul-double/2addr v5, v7

    int-to-double v7, v3

    div-double/2addr v5, v7

    .line 1545
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v3, v5

    if-ge v1, v0, :cond_0

    move v9, v4

    move v4, v3

    move v3, v9

    .line 1548
    :cond_0
    sput v4, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->s4kTargetWidth:I

    .line 1549
    sput v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->s4kTargetHeight:I

    .line 1550
    const-string v5, "android.util.Size"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    const/4 v2, 0x1

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    .line 1551
    invoke-virtual {v5, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 1552
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1553
    invoke-virtual {p0, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1554
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "preview4k_"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "normal-video 4K preview size forced: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1611
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 1615
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1616
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1613
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static handlePickedLuts(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 3

    .line 753
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 754
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    .line 756
    :goto_0
    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-ge p1, v2, :cond_2

    .line 757
    invoke-virtual {v1, p1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 759
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 762
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 763
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 765
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 768
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 769
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;

    invoke-direct {v2, v0, p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;-><init>(Ljava/util/List;Landroid/content/ContentResolver;Landroid/app/Activity;)V

    const-string p0, "dsh-lut-import"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 847
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_3
    return-void
.end method

.method private static hookGlRecorderSize(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 1483
    :try_start_0
    const-string v0, "com.android.camera.glrender.GLRenderController"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1484
    const-string v0, "startGLRecording"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$18;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$18;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1524
    const-string p0, "GL recorder-size hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1526
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GL recorder-size hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookIcons(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 1268
    :try_start_0
    const-string v0, "com.android.camera.ui.moduleui.additionui.filter.h"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1269
    const-string v0, "onBind"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$15;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$15;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1298
    const-string p0, "icon hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1300
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "icon hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookLutImportPicker(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 488
    :try_start_0
    const-string v0, "com.android.camera.ui.moduleui.additionui.movielut.r"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 490
    const-string v0, "H"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$3;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$3;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 532
    const-string p0, "LUT import picker hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 534
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LUT import picker hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookLutLongPress(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 560
    :try_start_0
    const-string v0, "com.android.camera.ui.moduleui.additionui.movielut.f"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 562
    const-string v0, "onBindViewHolder"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 612
    const-string p0, "LUT long-press shortcut hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 614
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LUT long-press shortcut hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookLutPaths(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 1206
    :try_start_0
    const-string v0, "x7.b"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1207
    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$12;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$12;-><init>()V

    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1216
    const-string v0, "x7.c"

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1217
    const-string v0, "a"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$13;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$13;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1226
    const-string v0, "b"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$14;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$14;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1235
    const-string p0, "LUT path templates hooked"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LUT path hooks failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookMovieBlur4k(Ljava/lang/ClassLoader;)V
    .locals 7

    .line 641
    const/16 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT"

    const/4 v1, 0x0

    aput-object v2, v0, v1

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    const/4 v1, 0x1

    aput-object v2, v0, v1

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT"

    const/4 v1, 0x2

    aput-object v2, v0, v1

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX"

    const/4 v1, 0x3

    aput-object v2, v0, v1

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2227$$MEAT"

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2227"

    const/4 v1, 0x5

    aput-object v2, v0, v1

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_common"

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x7

    if-ge v2, v3, :cond_0

    .line 645
    aget-object v3, v0, v2

    .line 647
    :try_start_0
    invoke-static {v3, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 648
    const-string v5, "getVideoBlurVersion"

    new-instance v6, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$6;

    invoke-direct {v6}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$6;-><init>()V

    invoke-static {v4, v5, v6}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 674
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "movie blur 4K30 hook installed on "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    .line 676
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "movie blur 4K30 hook failed on "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static hookNormalVideoPreviewSize(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 1419
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingCameraCharacteristicsManager"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1420
    const-string v0, "getPreviewSize"

    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$17;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$17;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1445
    const-string p0, "normal-video 4K LUT preview-size hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1447
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "normal-video 4K LUT preview-size hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookNormalVideoRecordType(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 1313
    :try_start_0
    const-string v0, "ve.j"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1314
    const-string v1, "Y1"

    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$16;

    invoke-direct {v2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$16;-><init>(Ljava/lang/ClassLoader;)V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1324
    const-string p0, "normal-video Y1 record-type hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1326
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "normal-video Y1 record-type hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static hookResetMovieLut(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 183
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingSupportManager"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 184
    const-string v1, "resetMovieLut"

    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$1;

    invoke-direct {v2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$1;-><init>(Ljava/lang/ClassLoader;)V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 194
    const-string p0, "resetMovieLut hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resetMovieLut hook failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static install(Ljava/lang/ClassLoader;ZZ)V
    .locals 1

    .line 156
    sget-boolean v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sInstalled:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 159
    sput-boolean v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sInstalled:Z

    .line 160
    sput-boolean p1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sLutExt:Z

    .line 161
    sput-boolean p2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->sBlur4k:Z

    if-eqz p1, :cond_0

    .line 163
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookResetMovieLut(Ljava/lang/ClassLoader;)V

    .line 164
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookLutPaths(Ljava/lang/ClassLoader;)V

    .line 165
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookIcons(Ljava/lang/ClassLoader;)V

    .line 166
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookLutImportPicker(Ljava/lang/ClassLoader;)V

    .line 167
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookLutLongPress(Ljava/lang/ClassLoader;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 170
    :goto_0
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookNormalVideoRecordType(Ljava/lang/ClassLoader;)V

    .line 171
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookNormalVideoPreviewSize(Ljava/lang/ClassLoader;)V

    .line 172
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookGlRecorderSize(Ljava/lang/ClassLoader;)V

    :cond_1
    if-eqz p2, :cond_2

    .line 175
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookMovieBlur4k(Ljava/lang/ClassLoader;)V

    .line 177
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "movie LUT extension loaded; entries="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ENTRIES:[Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    array-length v0, v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " lut="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " blur4k="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method private static isLutPng(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    .line 1017
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 1018
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1019
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1020
    iget p0, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/16 v3, 0x400

    if-ne p0, v3, :cond_0

    iget p0, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x20

    if-ne p0, v1, :cond_0

    move v0, v2

    :catchall_0
    :cond_0
    return v0
.end method

.method private static isMovieLutSelected(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 1349
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "add"

    .line 1350
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "divider"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "dsh_delete"

    .line 1351
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isStyleBlurSelected(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 1470
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "default"

    .line 1471
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isSupported4k30(Ljava/lang/Object;)Z
    .locals 9

    .line 1387
    const-string v0, "getSettingValueFromKey"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "getCurrentCameraIdInfo"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1388
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "isFront"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-static {v2, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1389
    const-string v2, "pref_video_quality_front_key_value"

    goto :goto_0

    :cond_0
    const-string v2, "pref_video_quality_back_key_value"

    :goto_0
    const/4 v3, 0x2

    .line 1390
    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v1

    const-class v6, [Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v4, v7

    new-array v8, v1, [Ljava/lang/Class;

    filled-new-array {v2, v8}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v0, v4, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1392
    new-array v3, v3, [Ljava/lang/Class;

    aput-object v5, v3, v1

    aput-object v6, v3, v7

    const-string v4, "pref_video_frame_rate_key_value"

    new-array v5, v1, [Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v0, v3, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1394
    const-string v0, "8"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_2

    .line 1399
    :try_start_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move p0, v1

    :goto_1
    if-eqz p0, :cond_1

    const/16 v0, 0x1e

    if-gt p0, v0, :cond_2

    :cond_1
    move v1, v7

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 1405
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "4K/fps check failed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "4k30_check_err"

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_2
    return v1
.end method

.method private static isVideoFilterSelected(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 1355
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "add"

    .line 1356
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "divider"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static launchLutPicker(Landroid/app/Activity;)V
    .locals 3

    .line 540
    :try_start_0
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ensureActivityResultHook(Landroid/app/Activity;)V

    .line 541
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 542
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 543
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 544
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 545
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v1, 0x4c55

    .line 546
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 547
    const-string v0, "LUT import picker launched"

    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 549
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LUT picker launch failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "picker_launch_err"

    invoke-static {v1, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const-string v0, "\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668\u5931\u8d25"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private static loadIcon(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;)Landroid/graphics/Bitmap;
    .locals 4

    .line 1569
    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->iconFile:Ljava/lang/String;

    .line 1570
    sget-object v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ICONS:Ljava/util/Map;

    monitor-enter v0

    .line 1571
    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 1573
    monitor-exit v0

    goto :goto_2

    .line 1575
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1576
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/sdcard/Download/DSH-Go/X500MovieLUTIcons/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "/sdcard/Download/DSH-Go/X300Icons/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/sdcard/Download/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v2, v1, :cond_2

    .line 1577
    aget-object v1, v0, v2

    .line 1578
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1580
    sget-object v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->ICONS:Ljava/util/Map;

    monitor-enter v3

    .line 1581
    :try_start_1
    invoke-interface {v3, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1582
    monitor-exit v3

    goto :goto_2

    :goto_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1586
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "icon_missing_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "icon missing: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_2
    return-object v1

    .line 1575
    :goto_3
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_3
.end method

.method private static log(Ljava/lang/String;)V
    .locals 2

    .line 1646
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[X90MovieLutExt] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1648
    :try_start_0
    const-string v0, "X90MovieLutExt"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static logOnce(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1640
    sget-object v0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1641
    invoke-static {p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static newAddEntity(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 327
    const-string v0, "com.android.camera.entity.MovieLutDataEntity"

    const/4 v1, 0x0

    .line 337
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 327
    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 328
    const-string v3, "com.android.camera.entity.MovieLutDataEntity$MovieLutExtra"

    invoke-static {v3, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 329
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 330
    const-string v1, "id"

    const-string v4, "add"

    invoke-static {v0, v1, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 331
    const-string v1, "movie_effect_filter_add"

    const v4, 0x7f110e62

    const-string v5, "com.android.camera.res.R$string"

    invoke-static {p0, v5, v1, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->staticResId(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 332
    const-string v4, "ic_movie_effect_add"

    const v5, 0x7f081340

    const-string v6, "com.android.camera.res.R$drawable"

    invoke-static {p0, v6, v4, v5}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->staticResId(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    .line 333
    const-string v4, "name"

    const-string v5, "\u5bfc\u5165"

    invoke-static {v0, v4, v5}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 334
    const-string v4, "nameResID"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v4, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x3

    .line 335
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "itemType"

    invoke-static {v0, v4, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 336
    const-string v1, "drawableID"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 337
    const-string p0, "selectMaskResID"

    invoke-static {v0, p0, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 338
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 339
    const-string v1, "movieValue"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 340
    const-string v1, "movieValueForLog"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 341
    const-string v1, "defaultLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 342
    const-string v1, "currentLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 343
    const-string v1, "defaultSkinLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 344
    const-string v1, "currentSkinLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 345
    const-string v1, "currentRatioLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 346
    const-string v1, "isCube"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 347
    const-string v1, "extra"

    invoke-static {v0, v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method private static newDeleteEntity(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 361
    const-string v0, "com.android.camera.entity.MovieLutDataEntity"

    const/4 v1, 0x0

    .line 371
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 361
    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 362
    const-string v3, "com.android.camera.entity.MovieLutDataEntity$MovieLutExtra"

    invoke-static {v3, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 363
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 364
    const-string v1, "id"

    const-string v4, "dsh_delete"

    invoke-static {v0, v1, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 365
    const-string v1, "name"

    const-string v4, "\u5220\u9664"

    invoke-static {v0, v1, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 366
    const-string v1, "desc_delete"

    const v4, 0x7f110571

    .line 367
    const-string v5, "com.android.camera.res.R$string"

    invoke-static {p0, v5, v1, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->staticResId(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 366
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "nameResID"

    invoke-static {v0, v4, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x2

    .line 368
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "itemType"

    invoke-static {v0, v4, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 369
    const-string v1, "ic_movie_effect_remove"

    const v4, 0x7f081351

    .line 370
    const-string v5, "com.android.camera.res.R$drawable"

    invoke-static {p0, v5, v1, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->staticResId(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    .line 369
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v1, "drawableID"

    invoke-static {v0, v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 371
    const-string p0, "selectMaskResID"

    invoke-static {v0, p0, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 372
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 373
    const-string v1, "movieValue"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 374
    const-string v1, "movieValueForLog"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 375
    const-string v1, "defaultLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 376
    const-string v1, "currentLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 377
    const-string v1, "defaultSkinLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 378
    const-string v1, "currentSkinLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 379
    const-string v1, "currentRatioLevel"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 380
    const-string v1, "isCube"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 381
    const-string v1, "extra"

    invoke-static {v0, v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method private static newEntity(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 297
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 298
    const-string v1, "com.android.camera.entity.MovieLutDataEntity"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 299
    const-string v3, "com.android.camera.entity.MovieLutDataEntity$MovieLutExtra"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 300
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v3}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 301
    const-string v3, "id"

    iget-object v4, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 302
    const-string v3, "name"

    iget-object v4, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->name:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v3, 0x2

    .line 303
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "itemType"

    invoke-static {v1, v4, v3}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 304
    const-string v3, "nameResID"

    invoke-static {p1, v3, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->refInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 305
    const-string v3, "drawableID"

    invoke-static {p1, v3, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->refInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 306
    const-string v3, "selectMaskResID"

    invoke-static {p1, v3, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->refInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1, v3, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 307
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 308
    iget v0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->value:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "movieValue"

    invoke-static {p1, v2, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 309
    iget p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->value:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v0, "movieValueForLog"

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const/16 p0, 0x64

    .line 310
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v0, "defaultLevel"

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 311
    const-string v0, "currentLevel"

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 312
    const-string v0, "defaultSkinLevel"

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 313
    const-string v0, "currentSkinLevel"

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 314
    const-string v0, "currentRatioLevel"

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 315
    const-string p0, "isCube"

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 316
    const-string p0, "extra"

    invoke-static {v1, p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v1
.end method

.method private static varargs newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1600
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 1601
    new-array p1, v1, [Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 1602
    invoke-virtual {p0, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 1603
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    .line 1605
    :cond_0
    new-array v0, v2, [Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->getEnclosingClass()Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 1606
    invoke-virtual {p0, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 1607
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static newUserEntity(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 992
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 993
    const-string v1, "com.android.camera.entity.MovieLutDataEntity"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 994
    const-string v3, "com.android.camera.entity.MovieLutDataEntity$MovieLutExtra"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 995
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v3}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 996
    const-string v3, "id"

    invoke-static {v1, v3, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 997
    const-string p1, "name"

    invoke-static {v1, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x2

    .line 998
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "itemType"

    invoke-static {v1, p2, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 999
    const-string p1, "nameResID"

    invoke-static {p0, p1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->refInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v1, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1000
    const-string p1, "drawableID"

    invoke-static {p0, p1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->refInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v1, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1001
    const-string p1, "selectMaskResID"

    invoke-static {p0, p1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->refInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v1, p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1002
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1003
    const-string p1, "movieValue"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1004
    const-string p1, "movieValueForLog"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const/16 p1, 0x64

    .line 1005
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "defaultLevel"

    invoke-static {p0, p2, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1006
    const-string p2, "currentLevel"

    invoke-static {p0, p2, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1007
    const-string p2, "defaultSkinLevel"

    invoke-static {p0, p2, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1008
    const-string p2, "currentSkinLevel"

    invoke-static {p0, p2, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1009
    const-string p2, "currentRatioLevel"

    invoke-static {p0, p2, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1010
    const-string p1, "isCube"

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, p1, p2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1011
    const-string p1, "extra"

    invoke-static {v1, p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v1
.end method

.method private static parseCubeFile(Ljava/io/File;[I)[F
    .locals 14

    const/4 v0, 0x0

    .line 1074
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v4, v0

    move v5, v2

    move v6, v3

    move v7, v6

    .line 1080
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    if-eqz v5, :cond_1

    .line 1083
    const-string v5, "\ufeff"

    invoke-virtual {v8, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1084
    invoke-virtual {v8, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    :cond_0
    move v5, v3

    .line 1087
    :cond_1
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1088
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    const-string v9, "#"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 1091
    invoke-virtual {v8, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 1092
    invoke-static {v9}, Ljava/lang/Character;->isLetter(C)Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v10, "\\s+"

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v9, :cond_3

    .line 1093
    :try_start_2
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 1094
    const-string v13, "LUT_3D_SIZE"

    invoke-virtual {v9, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 1095
    invoke-virtual {v8, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1096
    array-length v7, v4

    if-lt v7, v12, :cond_6

    .line 1099
    aget-object v4, v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-lt v7, v12, :cond_6

    const/16 v4, 0x81

    if-gt v7, v4, :cond_6

    mul-int v4, v7, v7

    mul-int/2addr v4, v7

    mul-int/2addr v4, v11

    .line 1103
    new-array v4, v4, [F

    goto :goto_1

    .line 1104
    :cond_2
    const-string v8, "LUT_1D_SIZE"

    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto/16 :goto_3

    :cond_3
    if-eqz v4, :cond_4

    .line 1109
    array-length v9, v4

    if-ge v6, v9, :cond_4

    .line 1112
    invoke-virtual {v8, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1113
    array-length v9, v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-lt v9, v11, :cond_4

    add-int/lit8 v9, v6, 0x1

    .line 1117
    :try_start_3
    aget-object v10, v8, v3

    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v10

    aput v10, v4, v6
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    add-int/lit8 v10, v6, 0x2

    .line 1118
    :try_start_4
    aget-object v11, v8, v2

    invoke-static {v11}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v11

    aput v11, v4, v9
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    add-int/lit8 v6, v6, 0x3

    .line 1119
    :try_start_5
    aget-object v8, v8, v12

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    aput v8, v4, v10
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catch_0
    move v6, v10

    goto :goto_1

    :catch_1
    move v6, v9

    :catch_2
    :cond_4
    :goto_1
    goto/16 :goto_0

    :cond_5
    if-eqz v4, :cond_6

    .line 1123
    :try_start_6
    array-length v2, v4

    if-ne v6, v2, :cond_6

    .line 1126
    aput v7, p1, v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1134
    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catchall_0
    return-object v4

    :catchall_1
    move-exception p1

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object v1, v0

    .line 1129
    :goto_2
    :try_start_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cube_parse_err_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "parse cube failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    if-eqz v1, :cond_7

    .line 1134
    :cond_6
    :goto_3
    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    :cond_7
    return-object v0

    :catchall_4
    move-exception p0

    if-eqz v1, :cond_8

    :try_start_a
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 1138
    :catchall_5
    :cond_8
    throw p0
.end method

.method private static queryDisplayName(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .line 851
    const-string v0, "_display_name"

    const/4 v1, 0x0

    .line 853
    :try_start_0
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    :try_start_1
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_0

    .line 855
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 856
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 858
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_3

    .line 865
    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_1

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :catchall_0
    move-object v3, p1

    :catchall_1
    move-object p0, v1

    :catchall_2
    if-eqz p0, :cond_1

    :goto_0
    :try_start_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 870
    :catchall_3
    :cond_1
    invoke-virtual {v3}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    move-object p1, v1

    goto :goto_1

    :cond_2
    const/16 p0, 0x2f

    .line 874
    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    const-string v0, "%2F"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-ltz p0, :cond_3

    add-int/lit8 p0, p0, 0x1

    .line 875
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p0, v0, :cond_3

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :catchall_4
    :cond_3
    :goto_1
    return-object p1
.end method

.method private static refInt(Ljava/lang/Object;Ljava/lang/String;I)I
    .locals 0

    .line 1592
    :try_start_0
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1593
    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return p2
.end method

.method private static sampleCube([FIFFF[F)V
    .locals 20

    const/high16 v0, 0x3f800000    # 1.0f

    move/from16 v1, p2

    .line 1173
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v3, p1, -0x1

    int-to-float v4, v3

    mul-float/2addr v1, v4

    move/from16 v5, p3

    .line 1174
    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v5, v4

    move/from16 v6, p4

    .line 1175
    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, v4

    float-to-int v4, v1

    float-to-int v6, v5

    float-to-int v7, v2

    add-int/lit8 v8, v4, 0x1

    .line 1179
    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int/lit8 v9, v6, 0x1

    .line 1180
    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v9

    add-int/lit8 v10, v7, 0x1

    .line 1181
    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v10, v4

    sub-float/2addr v1, v10

    int-to-float v10, v6

    sub-float/2addr v5, v10

    int-to-float v10, v7

    sub-float/2addr v2, v10

    const/4 v10, 0x0

    :goto_0
    const/4 v11, 0x3

    if-ge v10, v11, :cond_0

    mul-int v12, v7, p1

    add-int v13, v12, v6

    mul-int v13, v13, p1

    add-int v14, v13, v4

    mul-int/2addr v14, v11

    add-int/2addr v14, v10

    add-int/2addr v13, v8

    mul-int/2addr v13, v11

    add-int/2addr v13, v10

    add-int/2addr v12, v9

    mul-int v12, v12, p1

    add-int v15, v12, v4

    mul-int/2addr v15, v11

    add-int/2addr v15, v10

    add-int/2addr v12, v8

    mul-int/2addr v12, v11

    add-int/2addr v12, v10

    mul-int v16, v3, p1

    add-int v17, v16, v6

    mul-int v17, v17, p1

    add-int v18, v17, v4

    mul-int/lit8 v18, v18, 0x3

    add-int v18, v18, v10

    add-int v17, v17, v8

    mul-int/lit8 v17, v17, 0x3

    add-int v17, v17, v10

    add-int v16, v16, v9

    mul-int v16, v16, p1

    add-int v19, v16, v4

    mul-int/lit8 v19, v19, 0x3

    add-int v19, v19, v10

    add-int v16, v16, v8

    mul-int/lit8 v16, v16, 0x3

    add-int v16, v16, v10

    .line 1194
    aget v11, p0, v14

    sub-float v14, v0, v1

    mul-float/2addr v11, v14

    aget v13, p0, v13

    mul-float/2addr v13, v1

    add-float/2addr v11, v13

    .line 1195
    aget v13, p0, v15

    mul-float/2addr v13, v14

    aget v12, p0, v12

    mul-float/2addr v12, v1

    add-float/2addr v13, v12

    .line 1196
    aget v12, p0, v18

    mul-float/2addr v12, v14

    aget v15, p0, v17

    mul-float/2addr v15, v1

    add-float/2addr v12, v15

    .line 1197
    aget v15, p0, v19

    mul-float/2addr v15, v14

    aget v14, p0, v16

    mul-float/2addr v14, v1

    add-float/2addr v15, v14

    sub-float v14, v0, v5

    mul-float/2addr v11, v14

    mul-float/2addr v13, v5

    add-float/2addr v11, v13

    mul-float/2addr v12, v14

    mul-float/2addr v15, v5

    add-float/2addr v12, v15

    sub-float v13, v0, v2

    mul-float/2addr v11, v13

    mul-float/2addr v12, v2

    add-float/2addr v11, v12

    .line 1200
    aput v11, p5, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1620
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 1624
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1625
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1622
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static showDeleteLutDialog(Ljava/lang/Object;Landroid/app/Activity;)V
    .locals 8

    .line 880
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Download/DSH-Go/UserMovieLUTs"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 881
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 883
    new-array v0, v1, [Ljava/io/File;

    .line 885
    :cond_0
    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$9;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$9;-><init>()V

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 891
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 892
    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v0, v4

    if-eqz v5, :cond_2

    .line 893
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 896
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 897
    const-string v7, ".cube"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 898
    :cond_1
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 901
    :cond_3
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 902
    const-string p0, "\u6ca1\u6709\u53ef\u5220\u9664\u7684\u81ea\u5b9a\u4e49 LUT"

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 905
    :cond_4
    new-array v0, v1, [Ljava/io/File;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/io/File;

    .line 906
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/String;

    .line 907
    :goto_1
    array-length v3, v0

    if-ge v1, v3, :cond_5

    .line 908
    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 910
    :cond_5
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5220\u9664\u81ea\u5b9a\u4e49 LUT"

    .line 911
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;

    invoke-direct {v3, p0, p1, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;-><init>(Ljava/lang/Object;Landroid/app/Activity;[Ljava/io/File;)V

    .line 912
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 918
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 919
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 921
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "delete LUT dialog failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "delete_dialog_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private static showLutQuickMenu(Landroid/app/Activity;)V
    .locals 3

    .line 620
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "LUT \u7ba1\u7406"

    .line 621
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5bfc\u5165 LUT"

    const-string v2, "\u5220\u9664 LUT"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$5;

    invoke-direct {v2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$5;-><init>(Landroid/app/Activity;)V

    .line 622
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 633
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 634
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 636
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LUT quick menu failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "quick_menu_err"

    invoke-static {v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static staticResId(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    const/4 v0, 0x0

    .line 353
    :try_start_0
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x0

    .line 354
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return p3
.end method
