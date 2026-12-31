.class public final Lcom/vivo/camera/unlock/StyleHook;
.super Ljava/lang/Object;
.source "StyleHook.java"


# static fields
.field private static final PORTRAIT_FRONT:[Ljava/lang/String;

.field private static final PORTRAIT_REAR:[Ljava/lang/String;

.field private static final SCENERY:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "[VivoCamUnlock] "

.field private static sCtx:Landroid/content/Context;

.field private static sInstalled:Z

.field private static final sLoggedModes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 19
    const/4 v0, 0x0

    sput-boolean v0, Lcom/vivo/camera/unlock/StyleHook;->sInstalled:Z

    .line 20
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/vivo/camera/unlock/StyleHook;->sLoggedModes:Ljava/util/Set;

    .line 23
    const/16 v1, 0xc

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "new_texture_for_polaroid_fs_v4"

    aput-object v2, v1, v0

    const-string v2, "new_texture_for_polaroid_fs_v40"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "new_texture_for_polaroid_fr"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const-string v2, "new_texture_for_polaroid_bll"

    const/4 v5, 0x3

    aput-object v2, v1, v5

    const-string v2, "holiday_v2"

    const/4 v6, 0x4

    aput-object v2, v1, v6

    const-string v2, "ricoh_gr_blue"

    const/4 v7, 0x5

    aput-object v2, v1, v7

    const/4 v2, 0x6

    const-string v8, "hanabi_filter"

    aput-object v8, v1, v2

    const/4 v9, 0x7

    const-string v10, "ricoh_gr_green"

    aput-object v10, v1, v9

    const-string v11, "french_impression"

    const/16 v12, 0x8

    aput-object v11, v1, v12

    const-string v11, "ccd_vintage_rear"

    const/16 v13, 0x9

    aput-object v11, v1, v13

    const-string v11, "back_low_light_portrait"

    const/16 v14, 0xa

    aput-object v11, v1, v14

    const/16 v11, 0xb

    const-string v15, "stylecolor_nature"

    aput-object v15, v1, v11

    sput-object v1, Lcom/vivo/camera/unlock/StyleHook;->PORTRAIT_REAR:[Ljava/lang/String;

    .line 38
    new-array v1, v14, [Ljava/lang/String;

    const-string v11, "new_texture_for_polaroid_fs_v4_front"

    aput-object v11, v1, v0

    const-string v11, "new_texture_for_polaroid_fs_v40_front"

    aput-object v11, v1, v3

    const-string v11, "new_texture_for_polaroid_fr_front"

    aput-object v11, v1, v4

    const-string v4, "new_texture_for_polaroid_bll_front"

    aput-object v4, v1, v5

    const-string v4, "warm_sun"

    aput-object v4, v1, v6

    aput-object v8, v1, v7

    aput-object v10, v1, v2

    const-string v2, "ccd_vintage_front"

    aput-object v2, v1, v9

    const-string v2, "front_low_light_portrait"

    aput-object v2, v1, v12

    aput-object v15, v1, v13

    sput-object v1, Lcom/vivo/camera/unlock/StyleHook;->PORTRAIT_FRONT:[Ljava/lang/String;

    .line 51
    new-array v1, v3, [Ljava/lang/String;

    aput-object v15, v1, v0

    sput-object v1, Lcom/vivo/camera/unlock/StyleHook;->SCENERY:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .registers 1

    .line 17
    sget-object v0, Lcom/vivo/camera/unlock/StyleHook;->PORTRAIT_FRONT:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .registers 1

    .line 17
    sget-object v0, Lcom/vivo/camera/unlock/StyleHook;->PORTRAIT_REAR:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .registers 1

    .line 17
    sget-object v0, Lcom/vivo/camera/unlock/StyleHook;->SCENERY:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/String;)Z
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/vivo/camera/unlock/StyleHook;->isStyleAvailable(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/StyleHook;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/Set;
    .registers 1

    .line 17
    sget-object v0, Lcom/vivo/camera/unlock/StyleHook;->sLoggedModes:Ljava/util/Set;

    return-object v0
.end method

.method private static getAppContext()Landroid/content/Context;
    .registers 5

    .line 764
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.AndroidAppHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 765
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 766
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 767
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 768
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_21

    check-cast v1, Landroid/content/Context;
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    move-object v0, v1

    :cond_21
    return-object v0

    .line 769
    :catchall_22
    move-exception v1

    .line 770
    return-object v0
.end method

.method public static declared-synchronized install(Ljava/lang/ClassLoader;)V
    .registers 17

    const-class v1, Lcom/vivo/camera/unlock/StyleHook;

    monitor-enter v1

    .line 58
    :try_start_3
    sget-boolean v0, Lcom/vivo/camera/unlock/StyleHook;->sInstalled:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_fc

    if-eqz v0, :cond_9

    monitor-exit v1

    return-void

    .line 59
    :cond_9
    const/4 v2, 0x1

    :try_start_a
    sput-boolean v2, Lcom/vivo/camera/unlock/StyleHook;->sInstalled:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_fc

    .line 61
    :try_start_c
    invoke-static {}, Lcom/vivo/camera/unlock/StyleHook;->getAppContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/StyleHook;->sCtx:Landroid/content/Context;

    .line 62
    const/4 v3, 0x6

    new-array v4, v3, [Ljava/lang/String;

    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT"

    aput-object v0, v4, v2

    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX"

    const/4 v6, 0x2

    aput-object v0, v4, v6

    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT"

    const/4 v6, 0x3

    aput-object v0, v4, v6

    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC"

    const/4 v6, 0x4

    aput-object v0, v4, v6

    const-string v0, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC$$MEAT"

    const/4 v7, 0x5

    aput-object v0, v4, v7

    .line 70
    new-instance v7, Lcom/vivo/camera/unlock/StyleHook$1;

    invoke-direct {v7}, Lcom/vivo/camera/unlock/StyleHook$1;-><init>()V

    .line 114
    nop

    .line 115
    move v8, v5

    move v9, v8

    :goto_3a
    if-ge v8, v3, :cond_b5

    aget-object v10, v4, v8
    :try_end_3e
    .catchall {:try_start_c .. :try_end_3e} :catchall_e3

    .line 117
    move-object/from16 v11, p0

    :try_start_40
    invoke-static {v10, v5, v11}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 118
    nop

    .line 119
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v12, v0

    move v13, v5

    :goto_4b
    if-ge v13, v12, :cond_6e

    aget-object v14, v0, v13

    .line 120
    const-string v15, "getStyleVersion"

    invoke-virtual {v14}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-virtual {v14}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v2

    array-length v2, v2

    if-ne v2, v6, :cond_6a

    .line 121
    invoke-static {v14, v7}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 122
    add-int/lit8 v9, v9, 0x1

    .line 123
    nop

    .line 124
    const/4 v0, 0x1

    goto :goto_6f

    .line 119
    :cond_6a
    add-int/lit8 v13, v13, 0x1

    const/4 v2, 0x1

    goto :goto_4b

    :cond_6e
    move v0, v5

    .line 127
    :goto_6f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[VivoCamUnlock] style hook class "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v12, " found="

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_8f
    .catchall {:try_start_40 .. :try_end_8f} :catchall_90

    .line 130
    goto :goto_b1

    .line 128
    :catchall_90
    move-exception v0

    .line 129
    :try_start_91
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[VivoCamUnlock] style hook class "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, " err="

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 115
    :goto_b1
    add-int/lit8 v8, v8, 0x1

    const/4 v2, 0x1

    goto :goto_3a

    .line 132
    :cond_b5
    move-object/from16 v11, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VivoCamUnlock] style hook installed="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 136
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installStyleSupportHook(Ljava/lang/ClassLoader;)V

    .line 139
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installFrontFlashGuardHook(Ljava/lang/ClassLoader;)V

    .line 140
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installPortraitFrontStyleHook(Ljava/lang/ClassLoader;)V

    .line 141
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installPortraitFrontStyleClickHook(Ljava/lang/ClassLoader;)V

    .line 142
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installPortraitFrontStyleDiagHook(Ljava/lang/ClassLoader;)V

    .line 143
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installPortraitCameraTypeGuardHook(Ljava/lang/ClassLoader;)V

    .line 144
    invoke-static {v11}, Lcom/vivo/camera/unlock/StyleHook;->installZoomUiCrashGuardHook(Ljava/lang/ClassLoader;)V
    :try_end_e2
    .catchall {:try_start_91 .. :try_end_e2} :catchall_e3

    .line 147
    goto :goto_fa

    .line 145
    :catchall_e3
    move-exception v0

    .line 146
    :try_start_e4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[VivoCamUnlock] style hook install error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_fa
    .catchall {:try_start_e4 .. :try_end_fa} :catchall_fc

    .line 148
    :goto_fa
    monitor-exit v1

    return-void

    .line 57
    :catchall_fc
    move-exception v0

    :try_start_fd
    monitor-exit v1
    :try_end_fe
    .catchall {:try_start_fd .. :try_end_fe} :catchall_fc

    throw v0
.end method

.method private static installFilterCollectionHook(Ljava/lang/ClassLoader;)V
    .registers 15

    .line 717
    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT"

    aput-object v4, v1, v2

    const/4 v2, 0x2

    const-string v4, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX"

    aput-object v4, v1, v2

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT"

    const/4 v4, 0x3

    aput-object v2, v1, v4

    const/4 v2, 0x4

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC"

    aput-object v5, v1, v2

    const/4 v2, 0x5

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC$$MEAT"

    aput-object v5, v1, v2

    const/4 v2, 0x6

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324HA$$MEAT"

    aput-object v5, v1, v2

    .line 726
    new-instance v2, Lcom/vivo/camera/unlock/StyleHook$14;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/StyleHook$14;-><init>()V

    .line 740
    nop

    .line 741
    move v5, v3

    move v6, v5

    :goto_2e
    if-ge v5, v0, :cond_81

    aget-object v7, v1, v5

    .line 743
    :try_start_32
    invoke-static {v7, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    .line 744
    invoke-virtual {v8}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v8

    array-length v9, v8

    move v10, v3

    :goto_3c
    if-ge v10, v9, :cond_5c

    aget-object v11, v8, v10

    .line 745
    const-string v12, "getFilterCollectionType"

    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_59

    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    array-length v12, v12

    if-ne v12, v4, :cond_59

    .line 746
    invoke-static {v11, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_56
    .catchall {:try_start_32 .. :try_end_56} :catchall_5d

    .line 747
    add-int/lit8 v6, v6, 0x1

    .line 748
    goto :goto_5c

    .line 744
    :cond_59
    add-int/lit8 v10, v10, 0x1

    goto :goto_3c

    .line 753
    :cond_5c
    :goto_5c
    goto :goto_7e

    .line 751
    :catchall_5d
    move-exception v8

    .line 752
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[VivoCamUnlock] filter collection hook class "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " err="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 741
    :goto_7e
    add-int/lit8 v5, v5, 0x1

    goto :goto_2e

    .line 755
    :cond_81
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[VivoCamUnlock] portrait filter collection hooks installed="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 756
    return-void
.end method

.method private static installFrontFlashGuardHook(Ljava/lang/ClassLoader;)V
    .registers 9

    .line 384
    :try_start_0
    const-string v0, "com.android.camera.setting.preference.UIListPreference"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 386
    new-instance v0, Lcom/vivo/camera/unlock/StyleHook$7;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/StyleHook$7;-><init>()V

    .line 411
    nop

    .line 412
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v2, p0

    move v3, v1

    move v4, v3

    :goto_14
    if-ge v3, v2, :cond_4a

    aget-object v5, p0, v3

    .line 413
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    .line 414
    const-string v7, "setValue"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2c

    const-string v7, "setOverrideValue"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_47

    .line 415
    :cond_2c
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_47

    .line 416
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v1

    const-class v7, Ljava/lang/String;

    if-ne v6, v7, :cond_47

    .line 417
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 418
    invoke-static {v5, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 419
    add-int/lit8 v4, v4, 0x1

    .line 412
    :cond_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 422
    :cond_4a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[VivoCamUnlock] front flash guard hooks installed="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_61

    .line 425
    goto :goto_78

    .line 423
    :catchall_61
    move-exception p0

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] front flash guard install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 426
    :goto_78
    return-void
.end method

.method private static installLivePhotoHook(Ljava/lang/ClassLoader;)V
    .registers 15

    .line 675
    const/16 v0, 0x8

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_common"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT"

    aput-object v5, v1, v2

    const/4 v2, 0x5

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC"

    aput-object v5, v1, v2

    const/4 v2, 0x6

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX_SC$$MEAT"

    aput-object v5, v1, v2

    const/4 v2, 0x7

    const-string v5, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324HA$$MEAT"

    aput-object v5, v1, v2

    .line 685
    new-instance v2, Lcom/vivo/camera/unlock/StyleHook$13;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/StyleHook$13;-><init>()V

    .line 697
    nop

    .line 698
    move v5, v3

    move v6, v5

    :goto_34
    if-ge v5, v0, :cond_87

    aget-object v7, v1, v5

    .line 700
    :try_start_38
    invoke-static {v7, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    .line 701
    invoke-virtual {v8}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v8

    array-length v9, v8

    move v10, v3

    :goto_42
    if-ge v10, v9, :cond_62

    aget-object v11, v8, v10

    .line 702
    const-string v12, "isSupportLivePhoto"

    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5f

    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    array-length v12, v12

    if-ne v12, v4, :cond_5f

    .line 703
    invoke-static {v11, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_5c
    .catchall {:try_start_38 .. :try_end_5c} :catchall_63

    .line 704
    add-int/lit8 v6, v6, 0x1

    .line 705
    goto :goto_62

    .line 701
    :cond_5f
    add-int/lit8 v10, v10, 0x1

    goto :goto_42

    .line 710
    :cond_62
    :goto_62
    goto :goto_84

    .line 708
    :catchall_63
    move-exception v8

    .line 709
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[VivoCamUnlock] live photo hook class "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " err="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 698
    :goto_84
    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    .line 712
    :cond_87
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[VivoCamUnlock] portrait live photo hooks installed="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 713
    return-void
.end method

.method private static installPortraitCameraTypeGuardHook(Ljava/lang/ClassLoader;)V
    .registers 7

    .line 477
    :try_start_0
    const-string v0, "com.android.camera.portrait.setting.a"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 478
    const-string v2, "com.android.camera.setting.api.PreferenceList"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_56

    .line 481
    :try_start_d
    const-string v2, "doCheckChangeCameraType"

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v1

    const-class v1, Ljava/util/List;

    const/4 v4, 0x1

    aput-object v1, v3, v4

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v1, v3, v5

    const-class v1, Ljava/lang/String;

    const/4 v5, 0x3

    aput-object v1, v3, v5

    const/4 v1, 0x4

    aput-object p0, v3, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_2c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_d .. :try_end_2c} :catch_3e
    .catchall {:try_start_d .. :try_end_2c} :catchall_56

    .line 486
    nop

    .line 487
    :try_start_2d
    invoke-virtual {p0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 488
    new-instance v0, Lcom/vivo/camera/unlock/StyleHook$9;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/StyleHook$9;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 521
    const-string p0, "[VivoCamUnlock] portrait camera type guard hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 524
    goto :goto_6d

    .line 483
    :catch_3e
    move-exception p0

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] portrait camera type guard target not found: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_2d .. :try_end_55} :catchall_56

    .line 485
    return-void

    .line 522
    :catchall_56
    move-exception p0

    .line 523
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] portrait camera type guard install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 525
    :goto_6d
    return-void
.end method

.method private static installPortraitFrontPreResetHook(Ljava/lang/ClassLoader;)V
    .registers 7

    .line 313
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingSupportManager"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 315
    nop

    .line 316
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    move v2, v1

    :goto_e
    if-ge v2, v0, :cond_39

    aget-object v3, p0, v2

    .line 317
    const-string v4, "filterSettingForModule"

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 318
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_36

    const-class v4, Ljava/util/Map;

    .line 319
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 320
    nop

    .line 321
    goto :goto_3a

    .line 316
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_39
    const/4 v3, 0x0

    .line 324
    :goto_3a
    if-nez v3, :cond_42

    .line 325
    const-string p0, "[VivoCamUnlock] portrait front pre-reset hook target not found"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 326
    return-void

    .line 328
    :cond_42
    const/4 p0, 0x1

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 329
    new-instance p0, Lcom/vivo/camera/unlock/StyleHook$6;

    invoke-direct {p0}, Lcom/vivo/camera/unlock/StyleHook$6;-><init>()V

    invoke-static {v3, p0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 370
    const-string p0, "[VivoCamUnlock] portrait front pre-reset support map hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_0 .. :try_end_53} :catchall_54

    .line 373
    goto :goto_6b

    .line 371
    :catchall_54
    move-exception p0

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] portrait front pre-reset hook install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 374
    :goto_6b
    return-void
.end method

.method private static installPortraitFrontStyleClickHook(Ljava/lang/ClassLoader;)V
    .registers 10

    .line 576
    :try_start_0
    const-string v0, "com.android.camera.ui.moduleui.additionui.styleui.p"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 578
    const-string v2, "com.android.camera.entity.StyleDataEntity"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 579
    new-instance v2, Lcom/vivo/camera/unlock/StyleHook$11;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/StyleHook$11;-><init>()V

    .line 614
    nop

    .line 615
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v3, v0

    move v4, v1

    move v5, v4

    :goto_1a
    if-ge v4, v3, :cond_52

    aget-object v6, v0, v4

    .line 616
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    .line 617
    const-string v8, "p"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_32

    const-string v8, "u"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f

    .line 618
    :cond_32
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_4f

    .line 619
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v1

    invoke-virtual {p0, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_4f

    .line 620
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 621
    invoke-static {v6, v2}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 622
    add-int/lit8 v5, v5, 0x1

    .line 615
    :cond_4f
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 625
    :cond_52
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[VivoCamUnlock] portrait front style click hooks installed="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_68
    .catchall {:try_start_0 .. :try_end_68} :catchall_69

    .line 628
    goto :goto_80

    .line 626
    :catchall_69
    move-exception p0

    .line 627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] portrait front style click hook install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 629
    :goto_80
    return-void
.end method

.method private static installPortraitFrontStyleDiagHook(Ljava/lang/ClassLoader;)V
    .registers 6

    .line 431
    :try_start_0
    const-string v0, "com.android.camera.addition.style.StyleAddition"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 432
    const-string v2, "com.android.camera.setting.api.PreferenceList"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 433
    const-string v2, "onSettingChanged"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    aput-object p0, v4, v1

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 434
    invoke-virtual {p0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 435
    new-instance v0, Lcom/vivo/camera/unlock/StyleHook$8;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/StyleHook$8;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 461
    const-string p0, "[VivoCamUnlock] portrait front style onset diag hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 464
    goto :goto_40

    .line 462
    :catchall_29
    move-exception p0

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] portrait front style onset diag install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 465
    :goto_40
    return-void
.end method

.method private static installPortraitFrontStyleHook(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 639
    :try_start_0
    const-string v0, "com.android.camera.ui.moduleui.additionui.menuoption.BaseMenuManager"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 641
    const-string v0, "isTwoTabStyleMenuOption"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 642
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 643
    new-instance v0, Lcom/vivo/camera/unlock/StyleHook$12;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/StyleHook$12;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 667
    const-string p0, "[VivoCamUnlock] portrait front style menu hook installed (two-tab bypass)"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    .line 670
    goto :goto_38

    .line 668
    :catchall_21
    move-exception p0

    .line 669
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] portrait front style menu hook install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 671
    :goto_38
    return-void
.end method

.method private static installStyleSupportHook(Ljava/lang/ClassLoader;)V
    .registers 10

    .line 158
    const-string v0, "com.android.camera.setting.SettingManager"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 159
    const-string v4, "isSupportSetting"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 160
    new-instance v4, Lcom/vivo/camera/unlock/StyleHook$2;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/StyleHook$2;-><init>()V

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 184
    const-string v3, "[VivoCamUnlock] portrait front style support hook installed"

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_22

    .line 187
    goto :goto_39

    .line 185
    :catchall_22
    move-exception v3

    .line 186
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[VivoCamUnlock] portrait front style support hook install error: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 194
    :goto_39
    const/4 v3, 0x2

    :try_start_3a
    const-string v4, "com.android.camera.setting.SettingBusinessContext"

    invoke-static {v4, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 196
    const-string v5, "setModuleSupportPreference"

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x3

    aput-object v7, v6, v8

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 198
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 199
    new-instance v5, Lcom/vivo/camera/unlock/StyleHook$3;

    invoke-direct {v5}, Lcom/vivo/camera/unlock/StyleHook$3;-><init>()V

    invoke-static {v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 236
    const-string v4, "[VivoCamUnlock] portrait front style support map hook installed"

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_3a .. :try_end_6a} :catchall_6b

    .line 239
    goto :goto_82

    .line 237
    :catchall_6b
    move-exception v4

    .line 238
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[VivoCamUnlock] portrait front style support map hook install error: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 242
    :goto_82
    :try_start_82
    const-string v4, "com.android.camera.addition.style.StyleAddition"

    invoke-static {v4, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 243
    const-string v5, "configPreviewParam"

    new-array v6, v3, [Ljava/lang/Class;

    const-string v7, "com.android.camera.utils.cameradevice.param.CameraParam"

    .line 244
    invoke-static {v7, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v6, v2

    const-string v7, "com.android.camera.cameradevice.api.param.PreviewParam"

    .line 245
    invoke-static {v7, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v6, v1

    .line 243
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 246
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 247
    new-instance v5, Lcom/vivo/camera/unlock/StyleHook$4;

    invoke-direct {v5}, Lcom/vivo/camera/unlock/StyleHook$4;-><init>()V

    invoke-static {v4, v5}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 273
    const-string v4, "[VivoCamUnlock] portrait front style preview diag hook installed"

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_b0
    .catchall {:try_start_82 .. :try_end_b0} :catchall_b1

    .line 276
    goto :goto_c8

    .line 274
    :catchall_b1
    move-exception v4

    .line 275
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[VivoCamUnlock] portrait front style preview diag install error: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 279
    :goto_c8
    :try_start_c8
    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 280
    const-string v0, "changeSetting"

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v2

    const-class v2, Ljava/lang/String;

    aput-object v2, v3, v1

    invoke-virtual {p0, v0, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 281
    new-instance v0, Lcom/vivo/camera/unlock/StyleHook$5;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/StyleHook$5;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 298
    const-string p0, "[VivoCamUnlock] style setting change log hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_e9
    .catchall {:try_start_c8 .. :try_end_e9} :catchall_ea

    .line 301
    goto :goto_101

    .line 299
    :catchall_ea
    move-exception p0

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] style setting change log hook error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 302
    :goto_101
    return-void
.end method

.method private static installZoomUiCrashGuardHook(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 530
    :try_start_0
    const-string v0, "ii.k"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 531
    const-string v0, "k2"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 532
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 533
    new-instance v0, Lcom/vivo/camera/unlock/StyleHook$10;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/StyleHook$10;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 561
    const-string p0, "[VivoCamUnlock] zoom ui crash guard hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    .line 564
    goto :goto_38

    .line 562
    :catchall_21
    move-exception p0

    .line 563
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] zoom ui crash guard install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 565
    :goto_38
    return-void
.end method

.method private static isStyleAvailable(Ljava/lang/String;)Z
    .registers 6

    .line 775
    sget-object v0, Lcom/vivo/camera/unlock/StyleHook;->sCtx:Landroid/content/Context;

    .line 776
    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 778
    :cond_6
    :try_start_6
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 779
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cfg_style_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v3, "array"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, p0, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 780
    const/4 v0, 0x0

    if-nez p0, :cond_2b

    return v0

    .line 781
    :cond_2b
    invoke-virtual {v2, p0}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 782
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->length()I

    move-result v2

    if-lez v2, :cond_36

    move v0, v1

    .line 783
    :cond_36
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_39
    .catchall {:try_start_6 .. :try_end_39} :catchall_3a

    .line 784
    return v0

    .line 785
    :catchall_3a
    move-exception p0

    .line 786
    return v1
.end method

.method private static logOnce(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 759
    sget-object v0, Lcom/vivo/camera/unlock/StyleHook;->sLoggedModes:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 760
    :cond_b
    return-void
.end method
