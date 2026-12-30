.class Lcom/vivo/camera/unlock/HookInstaller$12;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookHumanitiesCaptureBridge()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fpCls:Ljava/lang/Class;

.field final synthetic val$keyCapParam:Ljava/lang/Object;

.field final synthetic val$keyCapRender:Ljava/lang/Object;

.field final synthetic val$keyCtrlFilter:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 675
    iput-object p1, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$keyCtrlFilter:Ljava/lang/Object;

    iput-object p2, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$fpCls:Ljava/lang/Class;

    iput-object p3, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$keyCapParam:Ljava/lang/Object;

    iput-object p4, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$keyCapRender:Ljava/lang/Object;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 9

    const-string v0, "humanities bridge: "

    .line 678
    :try_start_0
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    .line 681
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    iget-object v4, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$keyCtrlFilter:Ljava/lang/Object;

    if-ne v1, v4, :cond_1

    .line 684
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x1

    aget-object v1, v1, v4

    .line 685
    instance-of v5, v1, Ljava/lang/Integer;

    if-eqz v5, :cond_1

    .line 688
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 689
    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->access$400(I)I

    move-result v5

    if-eq v5, v1, :cond_1

    .line 693
    iget-object v6, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$fpCls:Ljava/lang/Class;

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v7, v2

    .line 695
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v2, v4, v8}, [Ljava/lang/Object;

    move-result-object v2

    .line 693
    invoke-static {v6, v7, v2}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 696
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    const-string v4, "mCapabilityMap"

    invoke-static {p1, v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 697
    instance-of v4, p1, Ljava/util/Map;

    if-eqz v4, :cond_0

    .line 698
    move-object v4, p1

    check-cast v4, Ljava/util/Map;

    iget-object v6, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$keyCapParam:Ljava/lang/Object;

    invoke-interface {v4, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    check-cast p1, Ljava/util/Map;

    iget-object p0, p0, Lcom/vivo/camera/unlock/HookInstaller$12;->val$keyCapRender:Ljava/lang/Object;

    filled-new-array {v3, v3}, [I

    move-result-object v2

    invoke-interface {p1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 701
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " -> vivo.capture.filter.param("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 703
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "humanities bridge failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
