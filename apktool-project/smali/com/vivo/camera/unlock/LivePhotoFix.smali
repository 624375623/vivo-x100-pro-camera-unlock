.class public final Lcom/vivo/camera/unlock/LivePhotoFix;
.super Ljava/lang/Object;
.source "LivePhotoFix.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "[VivoCamUnlock] "

.field private static sInstalled:Z

.field private static sLoggedError:Z

.field private static sLoggedFix:Z

.field private static sLoggedNull:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lcom/vivo/camera/unlock/LivePhotoFix;->sInstalled:Z

    .line 23
    sput-boolean v0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedFix:Z

    .line 24
    sput-boolean v0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedNull:Z

    .line 25
    sput-boolean v0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedError:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 20
    sget-boolean v0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedFix:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 20
    sput-boolean p0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedFix:Z

    return p0
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 20
    sget-boolean v0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedError:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 20
    sput-boolean p0, Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedError:Z

    return p0
.end method

.method public static declared-synchronized install(Ljava/lang/ClassLoader;)V
    .registers 9

    const-class v0, Lcom/vivo/camera/unlock/LivePhotoFix;

    monitor-enter v0

    .line 30
    :try_start_3
    sget-boolean v1, Lcom/vivo/camera/unlock/LivePhotoFix;->sInstalled:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_85

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 31
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/vivo/camera/unlock/LivePhotoFix;->sInstalled:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_85

    .line 33
    const/4 v2, 0x0

    :try_start_d
    const-string v3, "com.vivo.vmediakit.motioneffect.camera.bean.filter.FilterParamConverter"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 35
    const-string v4, "com.vivo.vmediakit.motioneffect.camera.bean.filter.CameraLookupTableBean"

    invoke-static {v4, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 37
    const-string v5, "updateEngineParam"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v2

    aput-object v4, v6, v1

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 38
    new-instance v4, Lcom/vivo/camera/unlock/LivePhotoFix$1;

    invoke-direct {v4}, Lcom/vivo/camera/unlock/LivePhotoFix$1;-><init>()V

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 63
    const-string v3, "[VivoCamUnlock] live photo polaroid fix installed (lut mask redirect)"

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_35
    .catchall {:try_start_d .. :try_end_35} :catchall_36

    .line 66
    goto :goto_4d

    .line 64
    :catchall_36
    move-exception v3

    .line 65
    :try_start_37
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[VivoCamUnlock] live photo polaroid fix install error: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_4d
    .catchall {:try_start_37 .. :try_end_4d} :catchall_85

    .line 69
    :goto_4d
    :try_start_4d
    const-string v3, "com.android.camera.addition.livephoto.LivePhotoAddition"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 71
    const-string v3, "getCameraLookupTableBean"

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 72
    invoke-virtual {p0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 73
    new-instance v1, Lcom/vivo/camera/unlock/LivePhotoFix$2;

    invoke-direct {v1}, Lcom/vivo/camera/unlock/LivePhotoFix$2;-><init>()V

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 125
    const-string p0, "[VivoCamUnlock] live photo null lut bean hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_4d .. :try_end_6b} :catchall_6c

    .line 128
    goto :goto_83

    .line 126
    :catchall_6c
    move-exception p0

    .line 127
    :try_start_6d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VivoCamUnlock] live photo null lut bean hook install error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_83
    .catchall {:try_start_6d .. :try_end_83} :catchall_85

    .line 129
    :goto_83
    monitor-exit v0

    return-void

    .line 29
    :catchall_85
    move-exception p0

    :try_start_86
    monitor-exit v0
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_85

    throw p0
.end method
