.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;

.field final synthetic val$failure:I

.field final synthetic val$success:I


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 831
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->this$0:Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;

    iput p2, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->val$success:I

    iput p3, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->val$failure:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 835
    iget v0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->val$success:I

    if-lez v0, :cond_0

    .line 836
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u5bfc\u5165 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->val$success:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u4e2a LUT\uff0c\u8bf7\u5173\u95ed\u5e76\u91cd\u65b0\u6253\u5f00\u76f8\u673a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 838
    :cond_0
    const-string v0, "\u672a\u5bfc\u5165 LUT\uff08\u4ec5\u652f\u6301 .cube \u6216 .png\uff09"

    .line 840
    :goto_0
    iget v1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->val$failure:I

    if-lez v1, :cond_1

    .line 841
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff0c\u5931\u8d25 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->val$failure:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 843
    :cond_1
    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8$1;->this$0:Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;

    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$8;->val$activity:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
