.class Lcom/vivo/camera/unlock/WatermarkHook$11;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "WatermarkHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/WatermarkHook;->installModel(Ljava/lang/ClassLoader;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$limited:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 753
    iput-object p1, p0, Lcom/vivo/camera/unlock/WatermarkHook$11;->val$limited:Ljava/lang/String;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    .line 756
    iget-object v0, p0, Lcom/vivo/camera/unlock/WatermarkHook$11;->val$limited:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 757
    return-void
.end method
