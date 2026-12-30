.class Lcom/vivo/camera/unlock/HookInstaller$16;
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


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 843
    iput-object p1, p0, Lcom/vivo/camera/unlock/HookInstaller$16;->val$cl:Ljava/lang/ClassLoader;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3

    .line 847
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 848
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_0

    .line 849
    check-cast v0, Ljava/util/List;

    .line 850
    const-string v1, "humanity_life"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 852
    iget-object p0, p0, Lcom/vivo/camera/unlock/HookInstaller$16;->val$cl:Ljava/lang/ClassLoader;

    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "FilterDao.init"

    invoke-static {p0, v1, v2}, Lcom/vivo/camera/unlock/HookInstaller;->access$800(Ljava/lang/ClassLoader;Ljava/lang/Object;Ljava/lang/String;)V

    .line 854
    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->access$900(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p0

    instance-of p0, p0, Ljava/util/List;

    if-eqz p0, :cond_0

    .line 855
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->access$1000(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
