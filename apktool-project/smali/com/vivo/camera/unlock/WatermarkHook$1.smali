.class Lcom/vivo/camera/unlock/WatermarkHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "WatermarkHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/WatermarkHook;->installUnlock(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$seasonal:Lcom/vivo/camera/unlock/SeasonalWatermarks;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/SeasonalWatermarks;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/vivo/camera/unlock/WatermarkHook$1;->val$seasonal:Lcom/vivo/camera/unlock/SeasonalWatermarks;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/vivo/camera/unlock/WatermarkHook$1;->val$seasonal:Lcom/vivo/camera/unlock/SeasonalWatermarks;

    invoke-virtual {v0, p1}, Lcom/vivo/camera/unlock/SeasonalWatermarks;->leaveRestore(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 98
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {p1}, Lcom/vivo/camera/unlock/WatermarkHook;->access$000(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    :cond_1
    goto :goto_0

    .line 101
    :catchall_0
    move-exception p1

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark coreMap inject failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VivoCamUnlock"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :goto_0
    return-void
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/vivo/camera/unlock/WatermarkHook$1;->val$seasonal:Lcom/vivo/camera/unlock/SeasonalWatermarks;

    invoke-virtual {v0, p1}, Lcom/vivo/camera/unlock/SeasonalWatermarks;->enterRestore(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 92
    return-void
.end method
