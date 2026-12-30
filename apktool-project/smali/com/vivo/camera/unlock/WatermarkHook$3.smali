.class Lcom/vivo/camera/unlock/WatermarkHook$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "WatermarkHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/WatermarkHook;->hookSupportArray(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .line 140
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 142
    :cond_7
    :try_start_7
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 143
    instance-of v1, v0, [Ljava/lang/String;

    if-eqz v1, :cond_12

    check-cast v0, [Ljava/lang/String;

    goto :goto_15

    :cond_12
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 144
    :goto_15
    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->mergeWithPool([Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0}, Lcom/vivo/camera/unlock/WatermarkHook;->access$100([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 145
    if-eq v1, v0, :cond_1e

    invoke-virtual {p1, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_1f

    .line 148
    :cond_1e
    goto :goto_38

    .line 146
    :catchall_1f
    move-exception p1

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark support merge failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VivoCamUnlock"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    :goto_38
    return-void
.end method
