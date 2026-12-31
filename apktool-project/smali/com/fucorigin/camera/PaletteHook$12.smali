.class Lcom/fucorigin/camera/PaletteHook$12;
.super Ljava/lang/Object;
.source "PaletteHook.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fucorigin/camera/PaletteHook;->ensureController(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$ref:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 579
    iput-object p1, p0, Lcom/fucorigin/camera/PaletteHook$12;->val$ref:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p2, p0, Lcom/fucorigin/camera/PaletteHook$12;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 582
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    .line 583
    const-string p2, "onRenderControllerAvailable"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    array-length p2, p3

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    .line 584
    iget-object p1, p0, Lcom/fucorigin/camera/PaletteHook$12;->val$ref:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 p2, 0x0

    aget-object p2, p3, p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 585
    iget-object p1, p0, Lcom/fucorigin/camera/PaletteHook$12;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_0

    .line 586
    :cond_0
    const-string p2, "onRenderControllerDestroy"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 587
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->access$1000()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 588
    :try_start_0
    invoke-static {}, Lcom/fucorigin/camera/PaletteHook;->access$1100()V

    .line 589
    invoke-static {v0}, Lcom/fucorigin/camera/PaletteHook;->access$1202(Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    .line 592
    :cond_1
    :goto_0
    return-object v0
.end method
