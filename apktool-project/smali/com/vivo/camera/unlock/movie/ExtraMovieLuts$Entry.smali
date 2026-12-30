.class final Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final iconFile:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final lutFile:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final value:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->id:Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->name:Ljava/lang/String;

    .line 72
    iput p3, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->value:I

    .line 73
    iput-object p4, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->lutFile:Ljava/lang/String;

    .line 74
    iput-object p5, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$Entry;->iconFile:Ljava/lang/String;

    return-void
.end method
