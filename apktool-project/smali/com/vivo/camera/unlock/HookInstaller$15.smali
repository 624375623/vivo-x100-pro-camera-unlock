.class Lcom/vivo/camera/unlock/HookInstaller$15;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "HookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vivo/camera/unlock/HookInstaller;->hookSettingSupportWhitelist(Lcom/vivo/camera/unlock/UnlockConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Lcom/vivo/camera/unlock/UnlockConfig;


# direct methods
.method constructor <init>(Lcom/vivo/camera/unlock/UnlockConfig;)V
    .locals 0

    .line 811
    iput-object p1, p0, Lcom/vivo/camera/unlock/HookInstaller$15;->val$c:Lcom/vivo/camera/unlock/UnlockConfig;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 813
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Lcom/vivo/camera/unlock/HookInstaller;->access$702(Ljava/lang/Object;)Ljava/lang/Object;

    .line 814
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_2

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 817
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/String;

    .line 818
    const-string v1, "pref_advanced_mode_type"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vivo/camera/unlock/HookInstaller$15;->val$c:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v1, v1, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z

    if-eqz v1, :cond_0

    .line 819
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    goto :goto_0

    .line 820
    :cond_0
    const-string v1, "pref_video_advanced_log_mode"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vivo/camera/unlock/HookInstaller$15;->val$c:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean v0, v0, Lcom/vivo/camera/unlock/UnlockConfig;->videoPro:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/vivo/camera/unlock/HookInstaller$15;->val$c:Lcom/vivo/camera/unlock/UnlockConfig;

    iget-boolean p0, p0, Lcom/vivo/camera/unlock/UnlockConfig;->logMode:Z

    if-eqz p0, :cond_2

    .line 821
    :cond_1
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method
