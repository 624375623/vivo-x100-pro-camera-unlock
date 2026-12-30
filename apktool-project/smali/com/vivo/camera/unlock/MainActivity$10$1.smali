.class Lcom/vivo/camera/unlock/MainActivity$10$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/MainActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/vivo/camera/unlock/MainActivity$10;

.field final synthetic val$fm:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/MainActivity$10;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 515
    iput-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$10$1;->this$1:Lcom/vivo/camera/unlock/MainActivity$10;

    iput-object p2, p0, Lcom/vivo/camera/unlock/MainActivity$10$1;->val$fm:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 517
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity$10$1;->this$1:Lcom/vivo/camera/unlock/MainActivity$10;

    iget-object v0, v0, Lcom/vivo/camera/unlock/MainActivity$10;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {v0}, Lcom/vivo/camera/unlock/MainActivity;->access$500(Lcom/vivo/camera/unlock/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$10$1;->val$fm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity$10$1;->this$1:Lcom/vivo/camera/unlock/MainActivity$10;

    iget-object v0, v0, Lcom/vivo/camera/unlock/MainActivity$10;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    iget-object p0, p0, Lcom/vivo/camera/unlock/MainActivity$10$1;->val$fm:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
