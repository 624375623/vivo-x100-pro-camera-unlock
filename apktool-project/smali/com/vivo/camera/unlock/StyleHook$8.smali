.class Lcom/vivo/camera/unlock/StyleHook$8;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "StyleHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/StyleHook;->installPortraitFrontStyleDiagHook(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 433
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 7

    .line 437
    :try_start_0
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 438
    const-string v0, "mSettingManager"

    invoke-static {p1, v0}, Lcom/vivo/camera/unlock/HookUtil;->getObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 439
    if-nez v0, :cond_b

    return-void

    .line 440
    :cond_b
    const-string v1, "getCurrentModuleId"

    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 441
    const-string v2, "portrait"

    const-string v3, "getModuleId"

    invoke-static {v1, v3}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    return-void

    .line 442
    :cond_24
    const-string v1, "getCurrentCameraId"

    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 443
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isFront"

    invoke-static {v1, v3}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    return-void

    .line 444
    :cond_39
    const-string v1, "findCameraPreferenceFromKey"

    const-string v2, "pref_custom_style_key"

    invoke-static {v0, v1, v2}, Lcom/vivo/camera/unlock/HookUtil;->callOneArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 445
    const/4 v1, 0x0

    if-nez v0, :cond_46

    move-object v0, v1

    goto :goto_4c

    :cond_46
    const-string v2, "getCurrentData"

    invoke-static {v0, v2}, Lcom/vivo/camera/unlock/HookUtil;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 446
    :goto_4c
    if-nez v0, :cond_51

    const-string v0, "null"

    goto :goto_5b

    :cond_51
    const-string v2, "id"

    invoke-static {v0, v2}, Lcom/vivo/camera/unlock/HookUtil;->getObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_5b
    .catchall {:try_start_0 .. :try_end_5b} :catchall_b1

    .line 447
    :goto_5b
    nop

    .line 448
    :try_start_5c
    const-string v2, "styleParameter"

    invoke-static {p1, v2}, Lcom/vivo/camera/unlock/HookUtil;->getObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1
    :try_end_62
    .catchall {:try_start_5c .. :try_end_62} :catchall_63

    goto :goto_64

    :catchall_63
    move-exception p1

    .line 449
    :goto_64
    :try_start_64
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VivoCamUnlock] portrait front onSettingChanged style="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " param="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 450
    # getter for: Lcom/vivo/camera/unlock/StyleHook;->sLoggedModes:Ljava/util/Set;
    invoke-static {}, Lcom/vivo/camera/unlock/StyleHook;->access$500()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onset_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b0

    .line 451
    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 452
    const-string v0, "VivoCamUnlock"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b0
    .catchall {:try_start_64 .. :try_end_b0} :catchall_b1

    .line 456
    :cond_b0
    goto :goto_ca

    .line 454
    :catchall_b1
    move-exception p1

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[VivoCamUnlock] style onset diag error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "style_onset_diag_err"

    # invokes: Lcom/vivo/camera/unlock/StyleHook;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/vivo/camera/unlock/StyleHook;->access$400(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    :goto_ca
    return-void
.end method
