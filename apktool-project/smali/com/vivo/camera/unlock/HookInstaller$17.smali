.class Lcom/vivo/camera/unlock/HookInstaller$17;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookX300FilterDao(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cl:Ljava/lang/ClassLoader;

.field final synthetic val$fde:Ljava/lang/Class;

.field final synthetic val$fxe:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0

    .line 862
    iput-object p1, p0, Lcom/vivo/camera/unlock/HookInstaller$17;->val$cl:Ljava/lang/ClassLoader;

    iput-object p2, p0, Lcom/vivo/camera/unlock/HookInstaller$17;->val$fde:Ljava/lang/Class;

    iput-object p3, p0, Lcom/vivo/camera/unlock/HookInstaller$17;->val$fxe:Ljava/lang/Class;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 5

    .line 866
    const-string v0, "humanity_life"

    :try_start_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 867
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 868
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_4

    if-eqz p1, :cond_4

    array-length v2, p1

    const/4 v3, 0x1

    if-lt v2, v3, :cond_4

    const/4 v2, 0x0

    aget-object p1, p1, v2

    instance-of v2, p1, Ljava/util/List;

    if-eqz v2, :cond_4

    .line 871
    check-cast p1, Ljava/util/List;

    .line 873
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 874
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 879
    check-cast v1, Ljava/util/List;

    .line 881
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v3, :cond_0

    .line 884
    :try_start_1
    const-string v4, "id"

    invoke-static {v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_2

    :catchall_0
    :cond_0
    goto :goto_1

    .line 892
    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/vivo/camera/unlock/HookInstaller$17;->val$cl:Ljava/lang/ClassLoader;

    iget-object v2, p0, Lcom/vivo/camera/unlock/HookInstaller$17;->val$fde:Ljava/lang/Class;

    iget-object p0, p0, Lcom/vivo/camera/unlock/HookInstaller$17;->val$fxe:Ljava/lang/Class;

    invoke-static {v0, v2, p0, v1}, Lcom/vivo/camera/unlock/HookInstaller;->access$1100(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)V

    .line 894
    :cond_2
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->access$900(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 895
    invoke-static {v1}, Lcom/vivo/camera/unlock/HookInstaller;->access$1000(Ljava/util/List;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :cond_3
    goto :goto_0

    :catchall_1
    move-exception p0

    .line 898
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$600()Ljava/util/Set;

    move-result-object p1

    const-string v0, "x300_dao_err"

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 899
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "x300 filter append failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method
