.class Lcom/vivo/camera/unlock/WatermarkHook$4;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "WatermarkHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/WatermarkHook;->installMissingResourceFallback(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 474
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 7

    .line 477
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 478
    :cond_7
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 479
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_a8

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_a8

    .line 480
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_22

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    .line 481
    :goto_23
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_2a

    check-cast v0, Ljava/lang/String;

    goto :goto_2c

    :cond_2a
    const-string v0, ""

    .line 482
    :goto_2c
    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelFor(Ljava/lang/String;)I
    invoke-static {v0}, Lcom/vivo/camera/unlock/WatermarkHook;->access$200(Ljava/lang/String;)I

    move-result v2

    .line 483
    const-string v3, "VivoCamUnlock"

    if-eqz v2, :cond_5b

    .line 484
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 485
    # getter for: Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->access$300()Z

    move-result p1

    if-nez p1, :cond_5a

    .line 486
    # setter for: Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z
    invoke-static {v1}, Lcom/vivo/camera/unlock/WatermarkHook;->access$302(Z)Z

    .line 487
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark theme background synthesized: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    :cond_5a
    return-void

    .line 491
    :cond_5b
    nop

    .line 492
    const-string v2, "R.drawable."

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_77

    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v2, v2, v4

    instance-of v2, v2, Landroid/content/Context;

    if-eqz v2, :cond_77

    .line 493
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v2, v2, v4

    check-cast v2, Landroid/content/Context;

    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->fallbackDrawable(Landroid/content/Context;)I
    invoke-static {v2}, Lcom/vivo/camera/unlock/WatermarkHook;->access$400(Landroid/content/Context;)I

    move-result v4

    .line 495
    :cond_77
    if-eqz v4, :cond_a0

    .line 496
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 497
    # getter for: Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z
    invoke-static {}, Lcom/vivo/camera/unlock/WatermarkHook;->access$300()Z

    move-result p1

    if-nez p1, :cond_a8

    .line 498
    # setter for: Lcom/vivo/camera/unlock/WatermarkHook;->sFallbackLogged:Z
    invoke-static {v1}, Lcom/vivo/camera/unlock/WatermarkHook;->access$302(Z)Z

    .line 499
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark missing drawable -> fallback texture: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a8

    .line 502
    :cond_a0
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 505
    :cond_a8
    :goto_a8
    return-void
.end method
