.class Lcom/vivo/camera/unlock/HookInstaller$23;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookHumanColorStyle(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1639
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 6

    const-string p0, "human style map "

    const-string v0, "human_style_map_"

    .line 1643
    :try_start_0
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 1646
    const-string v1, "pref_humanities_colorful_filter"

    iget-object v4, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v4, v4, v3

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1649
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 1650
    array-length v4, v1

    const/4 v5, 0x2

    if-lt v4, v5, :cond_0

    aget-object v1, v1, v2

    instance-of v2, v1, [Ljava/lang/Class;

    if-eqz v2, :cond_0

    .line 1651
    check-cast v1, [Ljava/lang/Class;

    .line 1652
    array-length v2, v1

    if-lez v2, :cond_0

    aget-object v1, v1, v3

    const-class v2, Ljava/lang/String;

    if-ne v1, v2, :cond_1

    .line 1656
    :cond_0
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->access$1400(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1657
    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->access$1500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1659
    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1660
    sget-object p1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz p1, :cond_1

    sget-object p1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p1, p1, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$600()Ljava/util/Set;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1661
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " -> "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method
