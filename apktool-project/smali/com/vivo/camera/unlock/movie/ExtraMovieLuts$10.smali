.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->showDeleteLutDialog(Ljava/lang/Object;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$fileArray:[Ljava/io/File;

.field final synthetic val$manager:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/app/Activity;[Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 912
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;->val$manager:Ljava/lang/Object;

    iput-object p2, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;->val$fileArray:[Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 915
    iget-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;->val$manager:Ljava/lang/Object;

    iget-object v0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;->val$activity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$10;->val$fileArray:[Ljava/io/File;

    aget-object p0, p0, p2

    invoke-static {p1, v0, p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$1000(Ljava/lang/Object;Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method
