.class public Lcom/vivo/camera/unlock/HookEntry;
.super Ljava/lang/Object;
.source "HookEntry.java"
# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;
# direct methods
.method public constructor <init>()V
    .locals 0
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 5
    if-eqz p1, :cond_3
    .line 12
    iget-object p0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;
    .line 13
    const-string v0, "com.android.settings"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_0
    goto :goto_1
    .line 17
    :cond_0
    const-string v0, "com.vivo.audiofx"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_1
    goto :goto_1
    .line 21
    :cond_1
    const-string v0, "com.android.camera"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :cond_3
    .line 25
    :try_start_0
    invoke-static {p1}, Lcom/vivo/camera/unlock/WatermarkHook;->setModulePathFromParam(Ljava/lang/Object;)V
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->install(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :goto_0
    :catchall_0
    move-exception p0
    .line 27
    const-string v0, "[VivoCamUnlock] install failed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    .line 28
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V
    .line 32
    :goto_0
    :cond_3
    :goto_1
    return-void
.end method
