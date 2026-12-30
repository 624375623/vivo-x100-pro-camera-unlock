.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$15;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "ExtraMovieLuts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookIcons(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1269
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 1273
    :try_start_0
    iget-object p0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz p0, :cond_0

    .line 1274
    array-length v0, p0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    const/4 v0, 0x2

    aget-object p0, p0, v0

    if-eqz p0, :cond_0

    .line 1277
    const-string v0, "id"

    invoke-static {p0, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1278
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1281
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$1300(Ljava/lang/String;)Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1285
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$1400(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1289
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    const-string v0, "backgroundImageView"

    invoke-static {p1, v0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1290
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 1291
    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1294
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "icon bind failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "icon_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$100(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
