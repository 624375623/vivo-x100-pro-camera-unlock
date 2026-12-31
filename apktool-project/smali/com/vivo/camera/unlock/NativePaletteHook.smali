.class public final Lcom/vivo/camera/unlock/NativePaletteHook;
.super Ljava/lang/Object;
.source "NativePaletteHook.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "VivoCamUnlock"

.field private static final TAG:Ljava/lang/String; = "[VivoCamUnlock] "

.field private static final sLogged:Ljava/util/Set;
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
    .registers 1

    .line 14
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/vivo/camera/unlock/NativePaletteHook;->sLogged:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .line 11
    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/NativePaletteHook;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static installCameraSense(Ljava/lang/ClassLoader;)V
    .registers 5

    .line 32
    :try_start_0
    const-string v0, "com.android.camera.featureconfig.FeatureConfig_common"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 34
    const-string v0, "isSupportCameraSense"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v1

    const-class v1, Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v1, v2, v3

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 36
    new-instance v0, Lcom/vivo/camera/unlock/NativePaletteHook$1;

    invoke-direct {v0}, Lcom/vivo/camera/unlock/NativePaletteHook$1;-><init>()V

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 53
    const-string p0, "[VivoCamUnlock] CameraSense hook installed"

    invoke-static {p0}, Lcom/vivo/camera/unlock/NativePaletteHook;->log(Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    .line 56
    goto :goto_3e

    .line 54
    :catchall_27
    move-exception p0

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] CameraSense hook install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/NativePaletteHook;->log(Ljava/lang/String;)V

    .line 57
    :goto_3e
    return-void
.end method

.method public static installNativePalette(Ljava/lang/ClassLoader;)V
    .registers 7

    .line 66
    :try_start_0
    const-class v0, Lcom/vivo/camera/unlock/NativePaletteHook;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 67
    const-string v1, "com.fucorigin.camera.PaletteHook"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 68
    const-string v1, "install"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/ClassLoader;

    aput-object v5, v4, v2

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 69
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 70
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    const-string p0, "[VivoCamUnlock] native palette hook invoked"

    invoke-static {p0}, Lcom/vivo/camera/unlock/NativePaletteHook;->log(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    .line 74
    goto :goto_42

    .line 72
    :catchall_2b
    move-exception p0

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] native palette hook install error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/NativePaletteHook;->log(Ljava/lang/String;)V

    .line 75
    :goto_42
    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .registers 2

    .line 19
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 21
    :try_start_3
    const-string v0, "VivoCamUnlock"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    .line 23
    goto :goto_a

    .line 22
    :catchall_9
    move-exception p0

    .line 24
    :goto_a
    return-void
.end method

.method private static logOnce(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 78
    sget-object v0, Lcom/vivo/camera/unlock/NativePaletteHook;->sLogged:Ljava/util/Set;

    monitor-enter v0

    .line 79
    :try_start_3
    sget-object v1, Lcom/vivo/camera/unlock/NativePaletteHook;->sLogged:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    monitor-exit v0

    return-void

    .line 80
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 81
    invoke-static {p1}, Lcom/vivo/camera/unlock/NativePaletteHook;->log(Ljava/lang/String;)V

    .line 82
    return-void

    .line 80
    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method
