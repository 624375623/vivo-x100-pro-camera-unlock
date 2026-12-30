.class Lcom/vivo/camera/unlock/HookInstaller$31;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookHumanPreferenceInject(Ljava/lang/ClassLoader;)V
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

    .line 1889
    iput-object p1, p0, Lcom/vivo/camera/unlock/HookInstaller$31;->val$cl:Ljava/lang/ClassLoader;

    iput-object p2, p0, Lcom/vivo/camera/unlock/HookInstaller$31;->val$fde:Ljava/lang/Class;

    iput-object p3, p0, Lcom/vivo/camera/unlock/HookInstaller$31;->val$fxe:Ljava/lang/Class;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 10

    .line 1893
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_a

    .line 1894
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_a

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_a

    const-string v2, "pref_humanities_colorful_filter"

    .line 1895
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1898
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 1899
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_a

    .line 1902
    check-cast v0, Ljava/util/List;

    .line 1903
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    .line 1906
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 1907
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.android.camera.entity.FilterDataEntity"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1911
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "id"

    if-eqz v3, :cond_1

    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1912
    const-string v5, "humanity_life"

    invoke-static {v3, v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_0
    goto :goto_0

    .line 1918
    :cond_1
    iget-object v2, p0, Lcom/vivo/camera/unlock/HookInstaller$31;->val$cl:Ljava/lang/ClassLoader;

    iget-object v3, p0, Lcom/vivo/camera/unlock/HookInstaller$31;->val$fde:Ljava/lang/Class;

    iget-object p0, p0, Lcom/vivo/camera/unlock/HookInstaller$31;->val$fxe:Ljava/lang/Class;

    invoke-static {v2, v3, p0, v0}, Lcom/vivo/camera/unlock/HookInstaller;->access$1100(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)V

    .line 1920
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1921
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1922
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$2000()Ljava/util/Set;

    move-result-object v3

    invoke-static {v2, v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1923
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    :cond_3
    goto :goto_1

    .line 1926
    :cond_4
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1927
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1928
    invoke-static {}, Lcom/vivo/camera/unlock/HookInstaller;->access$2100()[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    :goto_2
    if-ge v1, v5, :cond_7

    aget-object v6, v3, v1

    .line 1929
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 1930
    invoke-static {v8, v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 1931
    invoke-virtual {p0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    goto :goto_3

    :cond_6
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1936
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 1938
    invoke-static {v1, v4}, Lcom/vivo/camera/unlock/HookInstaller;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1939
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1940
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    goto :goto_5

    .line 1944
    :cond_9
    invoke-virtual {p1, p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1945
    sget-object p1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    if-eqz p1, :cond_a

    sget-object p1, Lcom/vivo/camera/unlock/HookInstaller;->cfg:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p1, p1, Lcom/vivo/camera/unlock/UnlockConfig;->debugLog:Z

    if-eqz p1, :cond_a

    .line 1946
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "human preference inject -> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " items"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception p0

    .line 1949
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "human preference inject failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/HookInstaller;->log(Ljava/lang/String;)V

    :cond_a
    :goto_6
    return-void
.end method
