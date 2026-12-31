.class final Lcom/vivo/camera/unlock/SeasonalDrawableHook$BannerLoadHook;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SeasonalDrawableHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/camera/unlock/SeasonalDrawableHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BannerLoadHook"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 185
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/vivo/camera/unlock/SeasonalDrawableHook$1;)V
    .registers 2

    .line 185
    invoke-direct {p0}, Lcom/vivo/camera/unlock/SeasonalDrawableHook$BannerLoadHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 189
    const-string v0, "VivoCamUnlock"

    :try_start_2
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 190
    if-eqz v1, :cond_5f

    array-length v2, v1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_b

    goto :goto_5f

    .line 191
    :cond_b
    const/4 v2, 0x0

    aget-object v3, v1, v2

    instance-of v3, v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_5e

    const/4 v3, 0x1

    aget-object v4, v1, v3

    instance-of v4, v4, Ljava/lang/Integer;

    if-nez v4, :cond_1a

    goto :goto_5e

    .line 192
    :cond_1a
    aget-object v3, v1, v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 193
    # invokes: Lcom/vivo/camera/unlock/SeasonalDrawableHook;->isMappedId(I)Z
    invoke-static {v3}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->access$000(I)Z

    move-result v4

    if-nez v4, :cond_29

    return-void

    .line 194
    :cond_29
    aget-object v1, v1, v2

    check-cast v1, Landroid/widget/ImageView;

    .line 195
    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->getSeasonalDrawable(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 196
    if-nez v2, :cond_3c

    return-void

    .line 197
    :cond_3c
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 198
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "banner seasonal bypass id=0x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catchall {:try_start_2 .. :try_end_5d} :catchall_60

    .line 202
    goto :goto_66

    .line 191
    :cond_5e
    :goto_5e
    return-void

    .line 190
    :cond_5f
    :goto_5f
    return-void

    .line 200
    :catchall_60
    move-exception p1

    .line 201
    const-string v1, "banner seasonal bypass error"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 203
    :goto_66
    return-void
.end method
