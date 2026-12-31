.class Lcom/fucorigin/camera/PaletteHook$6;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PaletteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fucorigin/camera/PaletteHook;->installRender(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 295
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 298
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lcom/fucorigin/camera/PaletteHook;->access$400(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 299
    :cond_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/fucorigin/camera/PaletteHook;->access$502(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/fucorigin/camera/PaletteHook;->access$602(Ljava/lang/String;)Ljava/lang/String;

    .line 301
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->access$700()Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    .line 302
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 303
    :cond_1
    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 304
    return-void
.end method
