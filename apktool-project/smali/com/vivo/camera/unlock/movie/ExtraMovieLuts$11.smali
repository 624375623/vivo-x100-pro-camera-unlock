.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->confirmDeleteLut(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$manager:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 930
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;->val$manager:Ljava/lang/Object;

    iput-object p2, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 933
    iget-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;->val$manager:Ljava/lang/Object;

    iget-object p2, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;->val$activity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$11;->val$file:Ljava/io/File;

    invoke-static {p1, p2, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$1100(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method
