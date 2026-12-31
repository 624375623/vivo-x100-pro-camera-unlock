.class Lcom/vivo/camera/unlock/SeasonalDrawableHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SeasonalDrawableHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/SeasonalDrawableHook;->hookAppStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 292
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 296
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    instance-of v0, v0, Landroid/content/Context;

    if-eqz v0, :cond_d

    .line 297
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    # invokes: Lcom/vivo/camera/unlock/SeasonalDrawableHook;->clearOldGlideCache(Landroid/content/Context;)V
    invoke-static {p1}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->access$200(Landroid/content/Context;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 301
    :cond_d
    goto :goto_16

    .line 299
    :catchall_e
    move-exception p1

    .line 300
    const-string v0, "VivoCamUnlock"

    const-string v1, "app start cache clear error"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 302
    :goto_16
    return-void
.end method
