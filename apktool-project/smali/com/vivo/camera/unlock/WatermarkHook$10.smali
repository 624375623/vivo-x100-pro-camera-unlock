.class Lcom/vivo/camera/unlock/WatermarkHook$10;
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
.field final synthetic val$branded:Z

.field final synthetic val$logoCtor:Ljava/lang/reflect/Constructor;

.field final synthetic val$model:Ljava/lang/String;

.field final synthetic val$product:Ljava/lang/reflect/Field;

.field final synthetic val$title:Ljava/lang/reflect/Field;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Constructor;Ljava/lang/String;ZLjava/lang/reflect/Field;Ljava/lang/reflect/Field;)V
    .registers 6

    .line 737
    iput-object p1, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$logoCtor:Ljava/lang/reflect/Constructor;

    iput-object p2, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$model:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$branded:Z

    iput-object p4, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$title:Ljava/lang/reflect/Field;

    iput-object p5, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$product:Ljava/lang/reflect/Field;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 741
    :try_start_0
    iget-object v0, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$logoCtor:Ljava/lang/reflect/Constructor;

    iget-object v1, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$model:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 742
    iget-boolean v1, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$branded:Z

    if-nez v1, :cond_1e

    .line 743
    iget-object v1, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$title:Ljava/lang/reflect/Field;

    const-string v2, "vivo"

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 744
    iget-object v1, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$product:Ljava/lang/reflect/Field;

    iget-object v2, p0, Lcom/vivo/camera/unlock/WatermarkHook$10;->val$model:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 746
    :cond_1e
    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 749
    goto :goto_3b

    .line 747
    :catchall_22
    move-exception p1

    .line 748
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watermark logo build failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VivoCamUnlock"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    :goto_3b
    return-void
.end method
