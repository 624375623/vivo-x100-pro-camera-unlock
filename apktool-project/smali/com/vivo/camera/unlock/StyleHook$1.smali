.class Lcom/vivo/camera/unlock/StyleHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "StyleHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/StyleHook;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 73
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 74
    :cond_7
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 75
    instance-of v1, v0, Ljava/util/ArrayList;

    if-eqz v1, :cond_13d

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_13d

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1b

    goto/16 :goto_13d

    .line 76
    :cond_1b
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 77
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 78
    iget-object v4, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v4, v4

    const/4 v5, 0x0

    const/4 v6, 0x3

    if-le v4, v6, :cond_45

    iget-object v4, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v4, v4, v6

    instance-of v4, v4, [Ljava/lang/Object;

    if-eqz v4, :cond_45

    .line 79
    iget-object v4, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v4, v4, v6

    check-cast v4, [Ljava/lang/Object;

    goto :goto_46

    :cond_45
    move-object v4, v5

    .line 80
    :goto_46
    const-string v6, "scenery"

    const-string v7, "portrait"

    if-eqz v4, :cond_71

    array-length v8, v4

    if-lez v8, :cond_71

    aget-object v8, v4, v2

    instance-of v8, v8, Ljava/lang/Integer;

    if-eqz v8, :cond_71

    .line 81
    aget-object v4, v4, v2

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 82
    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_67

    const/4 v8, 0x5

    if-ne v4, v8, :cond_67

    return-void

    .line 83
    :cond_67
    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_71

    const/4 v8, 0x4

    if-ne v4, v8, :cond_71

    return-void

    .line 85
    :cond_71
    nop

    .line 86
    nop

    .line 87
    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8d

    .line 88
    if-eqz v3, :cond_80

    # getter for: Lcom/vivo/camera/unlock/StyleHook;->PORTRAIT_FRONT:[Ljava/lang/String;
    invoke-static {}, Lcom/vivo/camera/unlock/StyleHook;->access$000()[Ljava/lang/String;

    move-result-object v1

    goto :goto_84

    :cond_80
    # getter for: Lcom/vivo/camera/unlock/StyleHook;->PORTRAIT_REAR:[Ljava/lang/String;
    invoke-static {}, Lcom/vivo/camera/unlock/StyleHook;->access$100()[Ljava/lang/String;

    move-result-object v1

    :goto_84
    move-object v5, v1

    .line 89
    if-eqz v3, :cond_8a

    const-string v1, "portrait_front"

    goto :goto_9d

    :cond_8a
    const-string v1, "portrait_rear"

    goto :goto_9d

    .line 90
    :cond_8d
    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9c

    if-nez v3, :cond_9c

    .line 91
    # getter for: Lcom/vivo/camera/unlock/StyleHook;->SCENERY:[Ljava/lang/String;
    invoke-static {}, Lcom/vivo/camera/unlock/StyleHook;->access$200()[Ljava/lang/String;

    move-result-object v5

    .line 92
    const-string v1, "scenery_rear"

    goto :goto_9d

    .line 94
    :cond_9c
    move-object v1, v5

    :goto_9d
    if-nez v5, :cond_a0

    return-void

    .line 95
    :cond_a0
    check-cast v0, Ljava/util/List;

    .line 96
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    array-length v6, v5

    add-int/2addr v4, v6

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 97
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 98
    nop

    .line 99
    array-length v0, v5

    move v4, v2

    :goto_b3
    if-ge v2, v0, :cond_f6

    aget-object v6, v5, v2

    .line 100
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_be

    goto :goto_f3

    .line 101
    :cond_be
    # invokes: Lcom/vivo/camera/unlock/StyleHook;->isStyleAvailable(Ljava/lang/String;)Z
    invoke-static {v6}, Lcom/vivo/camera/unlock/StyleHook;->access$300(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_ee

    .line 102
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "skip_unavailable_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[VivoCamUnlock] style missing resource: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    # invokes: Lcom/vivo/camera/unlock/StyleHook;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v7, v6}, Lcom/vivo/camera/unlock/StyleHook;->access$400(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    goto :goto_f3

    .line 105
    :cond_ee
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    add-int/lit8 v4, v4, 0x1

    .line 99
    :goto_f3
    add-int/lit8 v2, v2, 0x1

    goto :goto_b3

    .line 108
    :cond_f6
    if-lez v4, :cond_13c

    .line 109
    invoke-virtual {p1, v3}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 110
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mode_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VivoCamUnlock] style hook "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " appended="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/vivo/camera/unlock/StyleHook;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/vivo/camera/unlock/StyleHook;->access$400(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    :cond_13c
    return-void

    .line 75
    :cond_13d
    :goto_13d
    return-void
.end method
