.class final Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SeasonalDrawableHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/camera/unlock/SeasonalDrawableHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlideLoadHook"
.end annotation


# instance fields
.field private final contextField:Ljava/lang/reflect/Field;

.field private final loadDrawable:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V
    .registers 3

    .line 158
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    .line 159
    iput-object p1, p0, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;->contextField:Ljava/lang/reflect/Field;

    .line 160
    iput-object p2, p0, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;->loadDrawable:Ljava/lang/reflect/Method;

    .line 161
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

    .line 166
    const-string v0, "VivoCamUnlock"

    :try_start_2
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 167
    if-eqz v1, :cond_65

    array-length v2, v1

    const/4 v3, 0x1

    if-lt v2, v3, :cond_65

    const/4 v2, 0x0

    aget-object v3, v1, v2

    instance-of v3, v3, Ljava/lang/Integer;

    if-nez v3, :cond_12

    goto :goto_65

    .line 168
    :cond_12
    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 169
    # invokes: Lcom/vivo/camera/unlock/SeasonalDrawableHook;->isMappedId(I)Z
    invoke-static {v1}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->access$000(I)Z

    move-result v2

    if-nez v2, :cond_21

    return-void

    .line 170
    :cond_21
    iget-object v2, p0, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;->contextField:Ljava/lang/reflect/Field;

    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 171
    if-nez v2, :cond_2e

    return-void

    .line 172
    :cond_2e
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/vivo/camera/unlock/SeasonalDrawableHook;->getSeasonalDrawable(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 173
    if-nez v2, :cond_39

    return-void

    .line 174
    :cond_39
    iget-object v3, p0, Lcom/vivo/camera/unlock/SeasonalDrawableHook$GlideLoadHook;->loadDrawable:Ljava/lang/reflect/Method;

    iget-object v4, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 175
    if-eqz v2, :cond_64

    .line 176
    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 177
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "glide seasonal bypass id=0x"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_64
    .catchall {:try_start_2 .. :try_end_64} :catchall_66

    .line 181
    :cond_64
    goto :goto_6c

    .line 167
    :cond_65
    :goto_65
    return-void

    .line 179
    :catchall_66
    move-exception p1

    .line 180
    const-string v1, "glide seasonal bypass error"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    :goto_6c
    return-void
.end method
