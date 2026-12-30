.class Lcom/vivo/camera/unlock/HookInstaller$36;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookX300Injector(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cl:Ljava/lang/ClassLoader;

.field final synthetic val$listArgIndex:I

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/ClassLoader;Ljava/lang/String;)V
    .locals 0

    .line 2203
    iput p1, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$listArgIndex:I

    iput-object p2, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$cl:Ljava/lang/ClassLoader;

    iput-object p3, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$source:Ljava/lang/String;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3

    .line 2207
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2208
    array-length v1, v0

    iget v2, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$listArgIndex:I

    if-le v1, v2, :cond_0

    aget-object v0, v0, v2

    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_0

    .line 2211
    check-cast v0, Ljava/util/List;

    .line 2212
    const-string v1, "humanity_life"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2215
    iget-object v0, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$cl:Ljava/lang/ClassLoader;

    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$source:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/vivo/camera/unlock/HookInstaller;->access$800(Ljava/lang/ClassLoader;Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2217
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$600()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "x300_err_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$source:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2218
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x300 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/vivo/camera/unlock/HookInstaller$36;->val$source:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " inject failed: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
