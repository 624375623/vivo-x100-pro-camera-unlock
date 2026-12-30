.class Lcom/vivo/camera/unlock/AutoMarkReceiver$1;
.super Ljava/lang/Object;
.source "AutoMarkReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/AutoMarkReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/AutoMarkReceiver;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$file:Ljava/lang/String;

.field final synthetic val$pending:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/AutoMarkReceiver;Landroid/content/Context;Ljava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    iput-object p1, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->this$0:Lcom/vivo/camera/unlock/AutoMarkReceiver;

    iput-object p2, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$file:Ljava/lang/String;

    iput-object p4, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$pending:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 24
    :try_start_0
    iget-object v0, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$file:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/vivo/camera/unlock/AutoMark;->markFromReceiver(Landroid/content/Context;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 26
    :try_start_1
    const-string v1, "VivoCamAutoMark"

    const-string v2, "receiver failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 29
    :goto_0
    :try_start_2
    iget-object p0, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$pending:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void

    :catchall_2
    move-exception v0

    :try_start_3
    iget-object p0, p0, Lcom/vivo/camera/unlock/AutoMarkReceiver$1;->val$pending:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 32
    :catchall_3
    throw v0
.end method
