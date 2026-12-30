.class Lcom/vivo/camera/unlock/HookInstaller$32;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookX300CaptureBridge(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fpCls:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 1967
    iput-object p1, p0, Lcom/vivo/camera/unlock/HookInstaller$32;->val$fpCls:Ljava/lang/Class;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 8

    .line 1971
    const-string v0, "a"

    :try_start_0
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_2

    .line 1974
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    if-eqz v3, :cond_1

    .line 1975
    iget-object v4, p0, Lcom/vivo/camera/unlock/HookInstaller$32;->val$fpCls:Ljava/lang/Class;

    invoke-virtual {v4, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1978
    invoke-static {v3, v0}, Lcom/vivo/camera/unlock/HookInstaller;->access$2200(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4

    .line 1982
    const-string v5, "c"

    invoke-static {v3, v5}, Lcom/vivo/camera/unlock/HookInstaller;->access$2200(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5

    const/16 v6, 0xc9

    if-ne v4, v6, :cond_0

    if-eqz v5, :cond_0

    .line 1984
    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v3, :cond_1

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v3, v3, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz v3, :cond_1

    .line 1985
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$600()Ljava/util/Set;

    move-result-object v3

    const-string v4, "x300_skip_portrait_201"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1986
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "x300 capture keep portrait style 201, mask="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    goto :goto_1

    .line 1990
    :cond_0
    invoke-static {v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$2300(I)I

    move-result v5

    if-eq v5, v4, :cond_1

    .line 1992
    invoke-static {v3, v0, v5}, Lcom/vivo/camera/unlock/HookInstaller;->access$1600(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1993
    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz v3, :cond_1

    sget-object v3, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v3, v3, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$600()Ljava/util/Set;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "x300_cap_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1994
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "x300 capture "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception p0

    .line 1999
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$600()Ljava/util/Set;

    move-result-object p1

    const-string v0, "x300_cap_err"

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2000
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "x300 capture bridge failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
