.class public Lcom/vivo/camera/unlock/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"
# direct methods
.method public constructor <init>()V
    .locals 0
    .line 10
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method
# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-static {p1}, Lcom/vivo/camera/unlock/Rms144;->release(Landroid/content/Context;)Z

    return-void
.end method
