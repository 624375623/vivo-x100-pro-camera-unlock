.class Lcom/vivo/camera/unlock/WatermarkHook$6;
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

    .line 524
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6

    .line 527
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/Integer;

    if-eqz v0, :cond_37

    .line 528
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 529
    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->isThemeId(I)Z
    invoke-static {v0}, Lcom/vivo/camera/unlock/WatermarkHook;->access$500(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2d

    .line 530
    and-int/lit8 v0, v0, 0xf

    # invokes: Lcom/vivo/camera/unlock/WatermarkHook;->themeSize(I)[I
    invoke-static {v0}, Lcom/vivo/camera/unlock/WatermarkHook;->access$700(I)[I

    move-result-object v0

    .line 531
    new-instance v2, Landroid/util/Size;

    aget v3, v0, v3

    aget v0, v0, v1

    invoke-direct {v2, v3, v0}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 532
    return-void

    .line 534
    :cond_2d
    if-gtz v0, :cond_37

    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, v3, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 536
    :cond_37
    return-void
.end method
