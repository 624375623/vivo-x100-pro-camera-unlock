.class Lcom/vivo/camera/unlock/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/MainActivity;->openSystemPage(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/MainActivity;

.field final synthetic val$cls:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 527
    iput-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$11;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    iput-object p2, p0, Lcom/vivo/camera/unlock/MainActivity$11;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/vivo/camera/unlock/MainActivity$11;->val$cls:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "am start -n \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$11;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$11;->val$cls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/camera/unlock/ConfigSync;->runSuCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 530
    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$11;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    new-instance v2, Lcom/vivo/camera/unlock/MainActivity$11$1;

    invoke-direct {v2, p0, v0}, Lcom/vivo/camera/unlock/MainActivity$11$1;-><init>(Lcom/vivo/camera/unlock/MainActivity$11;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/vivo/camera/unlock/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
