.class Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4$1;
.super Ljava/lang/Object;
.source "ExtraMovieLuts.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;->afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 600
    iput-object p1, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4$1;->this$0:Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4;

    iput-object p2, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 603
    iget-object p0, p0, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts$4$1;->val$activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/vivo/camera/unlock/movie/ExtraMovieLuts;->access$600(Landroid/app/Activity;)V

    const/4 p0, 0x1

    return p0
.end method
