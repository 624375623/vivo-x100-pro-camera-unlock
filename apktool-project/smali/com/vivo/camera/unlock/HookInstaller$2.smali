.class Lcom/vivo/camera/unlock/HookInstaller$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookVideoLogAutoMark()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 149
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    .line 153
    :try_start_0
    invoke-static {p1}, Lcom/vivo/camera/unlock/HookInstaller;->access$100(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 155
    const-string p1, "save"

    invoke-static {p1, p0}, Lcom/vivo/camera/unlock/HookInstaller;->access$200(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
