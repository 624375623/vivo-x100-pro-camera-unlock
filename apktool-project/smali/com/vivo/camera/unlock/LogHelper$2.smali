.class Lcom/vivo/camera/unlock/LogHelper$2;
.super Ljava/lang/Object;
.source "LogHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/LogHelper;->exportListener(Landroid/content/Context;Ljava/lang/String;)Landroid/content/DialogInterface$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/vivo/camera/unlock/LogHelper$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/vivo/camera/unlock/LogHelper$2;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 46
    const/4 p1, 0x1

    :try_start_1
    iget-object p2, p0, Lcom/vivo/camera/unlock/LogHelper$2;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/vivo/camera/unlock/LogHelper$2;->val$text:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/vivo/camera/unlock/LogHelper;->export(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 47
    iget-object v0, p0, Lcom/vivo/camera/unlock/LogHelper$2;->val$ctx:Landroid/content/Context;

    invoke-static {v0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_13

    .line 50
    goto :goto_30

    .line 48
    :catchall_13
    move-exception p2

    .line 49
    iget-object v0, p0, Lcom/vivo/camera/unlock/LogHelper$2;->val$ctx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u51fa\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 51
    :goto_30
    return-void
.end method
