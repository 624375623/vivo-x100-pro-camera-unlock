.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$16;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "ExtraMovieLuts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->hookNormalVideoRecordType(Ljava/lang/ClassLoader;)V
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

    .line 1314
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$16;->val$cl:Ljava/lang/ClassLoader;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 1318
    :try_start_0
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$16;->val$cl:Ljava/lang/ClassLoader;

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$1500(Ljava/lang/Object;Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1320
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "normal-video record type hook failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "normal_gl_err"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$100(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
