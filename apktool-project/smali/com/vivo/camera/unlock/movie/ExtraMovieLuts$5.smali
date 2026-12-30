.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$5;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->showLutQuickMenu(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 623
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 629
    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$5;->val$activity:Landroid/app/Activity;

    if-nez p2, :cond_0

    .line 627
    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$400(Landroid/app/Activity;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 629
    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$500(Ljava/lang/Object;Landroid/app/Activity;)V

    :goto_0
    return-void
.end method
