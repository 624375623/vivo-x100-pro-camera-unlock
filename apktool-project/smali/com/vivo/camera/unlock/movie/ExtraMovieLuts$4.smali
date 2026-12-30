.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "ExtraMovieLuts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookLutLongPress(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 562
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3

    .line 566
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 567
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    const/4 v1, 0x1

    aget-object v1, v0, v1

    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    .line 570
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 571
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 572
    const-string v2, "mDataList"

    invoke-static {p1, v2}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 573
    instance-of v2, p1, Ljava/util/List;

    if-eqz v2, :cond_1

    .line 576
    check-cast p1, Ljava/util/List;

    if-ltz v1, :cond_1

    .line 577
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 580
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 584
    const-string v1, "itemType"

    invoke-static {p1, v1}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 585
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x5

    if-eq p1, v1, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 590
    aget-object p1, v0, p1

    .line 591
    const-string v0, "itemView"

    invoke-static {p1, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 592
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 595
    check-cast p1, Landroid/view/View;

    .line 596
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$300(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 600
    new-instance v1, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4$1;

    invoke-direct {v1, p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4$1;-><init>(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;Landroid/app/Activity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 608
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "LUT long-press bind failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "longpress_bind_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$100(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
