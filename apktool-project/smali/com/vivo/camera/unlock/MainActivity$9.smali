.class Lcom/vivo/camera/unlock/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/MainActivity;->addCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/MainActivity;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/MainActivity;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$9;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 392
    iget-object p1, p0, Lcom/vivo/camera/unlock/MainActivity$9;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {p1}, Lcom/vivo/camera/unlock/MainActivity;->access$500(Lcom/vivo/camera/unlock/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 393
    iget-object p0, p0, Lcom/vivo/camera/unlock/MainActivity$9;->this$0:Lcom/vivo/camera/unlock/MainActivity;

    invoke-static {p0}, Lcom/vivo/camera/unlock/MainActivity;->access$500(Lcom/vivo/camera/unlock/MainActivity;)Landroid/widget/TextView;

    move-result-object p0

    const-string p1, "\u6709\u4fee\u6539\u8fd8\u6ca1\u4fdd\u5b58\uff0c\u70b9\u5e95\u90e8\u300c\u4fdd\u5b58\u5e76\u751f\u6548\u300d\u3002"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
