.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "ExtraMovieLuts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookLutImportPicker(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 490
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 4

    .line 494
    :try_start_0
    iget-object p0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz p0, :cond_4

    .line 495
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    const/4 v0, 0x0

    aget-object p0, p0, v0

    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_4

    .line 498
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 499
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 500
    const-string v2, "getManagerDataList"

    new-array v0, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 501
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_4

    .line 504
    check-cast v0, Ljava/util/List;

    if-ltz p0, :cond_4

    .line 505
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge p0, v2, :cond_4

    .line 508
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "id"

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 509
    const-string v0, "add"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 510
    const-string v2, "dsh_delete"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez v0, :cond_0

    if-eqz p0, :cond_4

    .line 514
    :cond_0
    const-string p0, "mContext"

    invoke-static {v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 515
    instance-of v2, p0, Landroid/content/Context;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 516
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$300(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v3

    :goto_0
    if-nez p0, :cond_2

    .line 518
    const-string p0, "picker_no_activity"

    const-string p1, "LUT import: no Activity in manager context"

    invoke-static {p0, p1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$100(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    if-eqz v0, :cond_3

    .line 522
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$400(Landroid/app/Activity;)V

    goto :goto_1

    .line 524
    :cond_3
    invoke-static {v1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$500(Ljava/lang/Object;Landroid/app/Activity;)V

    .line 526
    :goto_1
    invoke-virtual {p1, v3}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 528
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "LUT picker launch failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "picker_launch_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$100(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method
