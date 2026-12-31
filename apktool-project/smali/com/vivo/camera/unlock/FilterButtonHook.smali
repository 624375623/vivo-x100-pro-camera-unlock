.class public final Lcom/vivo/camera/unlock/FilterButtonHook;
.super Ljava/lang/Object;
.source "FilterButtonHook.java"


# static fields
.field private static volatile sInstalled:Z

.field private static volatile sLoggedFilter:Z

.field private static volatile sLoggedMovie:Z

.field private static volatile sLoggedStyle:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isPhoto(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :done

    :cond_0
    :try_start_0
    const-string v1, "getCurrentModuleId"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    goto :done

    :cond_1
    const-string v2, "getModuleId"

    invoke-static {v1, v2}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "photo"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :done

    :catchall_0
    move-exception v1

    const/4 v0, 0x0

    :done
    return v0
.end method

.method static getSettingManager(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "mSettingManager"

    invoke-static {p0, v1}, Lcom/vivo/camera/unlock/HookUtil;->getObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .locals 4

    sget-boolean v0, Lcom/vivo/camera/unlock/FilterButtonHook;->sInstalled:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/vivo/camera/unlock/FilterButtonHook;->sInstalled:Z

    :try_start_0
    const-string v0, "com.android.camera.ui.commonui.sidebuttonui.SideButtonProvider"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isModuleSupportStyle"

    new-instance v2, Lcom/vivo/camera/unlock/FilterButtonHook$1;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/FilterButtonHook$1;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    const-string v0, "com.android.camera.ui.commonui.sidebuttonui.presenters.FilterSideButton"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isModuleSupportFilterAddition"

    new-instance v2, Lcom/vivo/camera/unlock/FilterButtonHook$2;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/FilterButtonHook$2;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    const-string v1, "isModuleSupportMovieAddition"

    new-instance v2, Lcom/vivo/camera/unlock/FilterButtonHook$3;

    invoke-direct {v2}, Lcom/vivo/camera/unlock/FilterButtonHook$3;-><init>()V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    const-string v0, "[VivoCamUnlock] filter button guard installed"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VivoCamUnlock] filter button guard install error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
