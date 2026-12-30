.class Lcom/vivo/camera/unlock/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/MainActivity;->viewLog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/MainActivity;

.field final synthetic val$r:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 542
    iput-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    iput-object p2, p0, Lcom/vivo/camera/unlock/MainActivity$12;->val$r:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 544
    iget-object v0, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {v0}, Lcom/vivo/camera/unlock/MainActivity;->access$500(Lcom/vivo/camera/unlock/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u65e5\u5fd7\u8bfb\u53d6\u5b8c\u6210"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 545
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 546
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 547
    iget-object v2, p0, Lcom/vivo/camera/unlock/MainActivity$12;->val$r:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lcom/vivo/camera/unlock/MainActivity$12;->val$r:Ljava/lang/String;

    const/16 v4, 0x4e20

    if-le v2, v4, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_0
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    .line 548
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v2, -0x1000000

    .line 549
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 550
    iget-object v2, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/vivo/camera/unlock/MainActivity;->access$600(Lcom/vivo/camera/unlock/MainActivity;I)I

    move-result v2

    iget-object v4, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {v4, v3}, Lcom/vivo/camera/unlock/MainActivity;->access$600(Lcom/vivo/camera/unlock/MainActivity;I)I

    move-result v4

    iget-object v5, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {v5, v3}, Lcom/vivo/camera/unlock/MainActivity;->access$600(Lcom/vivo/camera/unlock/MainActivity;I)I

    move-result v5

    iget-object v6, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {v6, v3}, Lcom/vivo/camera/unlock/MainActivity;->access$600(Lcom/vivo/camera/unlock/MainActivity;I)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 551
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 552
    iget-object v6, p0, Lcom/vivo/camera/unlock/MainActivity$12;->val$r:Ljava/lang/String;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/vivo/camera/unlock/MainActivity$12;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "\u76f8\u673a\u65e5\u5fd7"

    .line 553
    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 554
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u5173\u95ed"

    const/4 v1, 0x0

    .line 555
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u590d\u5236\u65e5\u5fd7"

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v6}, Lcom/vivo/camera/unlock/LogHelper;->copyListener(Landroid/content/Context;Ljava/lang/String;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u5bfc\u51fa\u65e5\u5fd7"

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v6}, Lcom/vivo/camera/unlock/LogHelper;->exportListener(Landroid/content/Context;Ljava/lang/String;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 556
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
