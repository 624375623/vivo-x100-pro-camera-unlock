.class Lcom/vivo/camera/unlock/LivePhotoFix$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "LivePhotoFix.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/LivePhotoFix;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6

    .line 42
    const-string v0, "cameraFilterType"

    const/4 v1, 0x1

    :try_start_3
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_38

    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v2, v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_e

    goto :goto_38

    .line 43
    :cond_e
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p1, p1, v1

    .line 44
    if-nez p1, :cond_15

    return-void

    .line 45
    :cond_15
    invoke-static {p1, v0}, Lcom/vivo/camera/unlock/HookUtil;->getInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    .line 46
    const/16 v3, 0x1a

    if-eq v2, v3, :cond_1e

    return-void

    .line 49
    :cond_1e
    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Lcom/vivo/camera/unlock/HookUtil;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 50
    # getter for: Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedFix:Z
    invoke-static {}, Lcom/vivo/camera/unlock/LivePhotoFix;->access$000()Z

    move-result p1

    if-nez p1, :cond_37

    .line 51
    # setter for: Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedFix:Z
    invoke-static {v1}, Lcom/vivo/camera/unlock/LivePhotoFix;->access$002(Z)Z

    .line 52
    const-string p1, "[VivoCamUnlock] live photo polaroid redirected 0x1a -> lut mask"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 53
    const-string p1, "VivoCamUnlock"

    const-string v0, "live photo polaroid redirected 0x1a -> lut mask"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_39

    .line 60
    :cond_37
    goto :goto_59

    .line 42
    :cond_38
    :goto_38
    return-void

    .line 55
    :catchall_39
    move-exception p1

    .line 56
    # getter for: Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedError:Z
    invoke-static {}, Lcom/vivo/camera/unlock/LivePhotoFix;->access$100()Z

    move-result v0

    if-nez v0, :cond_59

    .line 57
    # setter for: Lcom/vivo/camera/unlock/LivePhotoFix;->sLoggedError:Z
    invoke-static {v1}, Lcom/vivo/camera/unlock/LivePhotoFix;->access$102(Z)Z

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] live photo polaroid redirect error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 61
    :cond_59
    :goto_59
    return-void
.end method
