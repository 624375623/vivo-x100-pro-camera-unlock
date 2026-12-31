.class Lcom/fucorigin/camera/PaletteHook$9;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PaletteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fucorigin/camera/PaletteHook;->installRender(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 334
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    .line 337
    const-string p1, "resetEffectParam"

    invoke-static {p1}, Lcom/fucorigin/camera/PaletteHook;->access$800(Ljava/lang/String;)V

    .line 338
    return-void
.end method
