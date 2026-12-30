.class Lcom/vivo/camera/unlock/WatermarkHook$9;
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

    .line 583
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6

    .line 586
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2d

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_2d

    .line 587
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/String;

    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->themeSentinelForPath(Ljava/lang/String;)I
    invoke-static {v0}, Lcom/vivo/camera/unlock/WatermarkHook;->access$800(Ljava/lang/String;)I

    move-result v0

    .line 588
    if-eqz v0, :cond_2d

    .line 589
    and-int/lit8 v0, v0, 0xf

    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->themeSize(I)[I
    invoke-static {v0}, Lcom/vivo/camera/unlock/WatermarkHook;->access$700(I)[I

    move-result-object v0

    .line 590
    new-instance v2, Landroid/util/Size;

    const/4 v3, 0x0

    aget v3, v0, v3

    aget v0, v0, v1

    invoke-direct {v2, v3, v0}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 593
    :cond_2d
    return-void
.end method
