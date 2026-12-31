.class final Lcom/vivo/camera/unlock/FilterButtonHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "FilterButtonHook.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 5

    :try_start_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :done

    :cond_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-nez v0, :cond_1

    goto :done

    :cond_1
    array-length v1, v0

    if-gtz v1, :cond_2

    goto :done

    :cond_2
    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/vivo/camera/unlock/FilterButtonHook;->isPhoto(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :done

    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    sget-boolean v0, Lcom/vivo/camera/unlock/FilterButtonHook;->sLoggedStyle:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    sput-boolean v0, Lcom/vivo/camera/unlock/FilterButtonHook;->sLoggedStyle:Z

    const-string v0, "[VivoCamUnlock] filter button: photo style-conflict neutralized"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :done
    return-void

    :catchall_0
    move-exception v0

    return-void
.end method
