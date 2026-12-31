.class public final Lcom/vivo/camera/unlock/FilterExtra;
.super Ljava/lang/Object;
.source "FilterExtra.java"


# static fields
.field private static final EXTRA:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "[VivoCamUnlock] "

.field private static sApplied:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 11
    const/4 v0, 0x0

    sput-boolean v0, Lcom/vivo/camera/unlock/FilterExtra;->sApplied:Z

    .line 13
    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "stylecolor_nature"

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "morocco"

    aput-object v2, v1, v0

    const/4 v0, 0x2

    const-string v2, "shinjuku"

    aput-object v2, v1, v0

    const/4 v0, 0x3

    const-string v2, "blackgold_city"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "cyberpunk"

    aput-object v2, v1, v0

    const/4 v0, 0x5

    const-string v2, "clearsky"

    aput-object v2, v1, v0

    const/4 v0, 0x6

    const-string v2, "bubble"

    aput-object v2, v1, v0

    const/4 v0, 0x7

    const-string v2, "high_contrast_black_white"

    aput-object v2, v1, v0

    sput-object v1, Lcom/vivo/camera/unlock/FilterExtra;->EXTRA:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized apply(Ljava/lang/ClassLoader;)V
    .registers 16

    const-class v0, Lcom/vivo/camera/unlock/FilterExtra;

    monitor-enter v0

    .line 27
    :try_start_3
    sget-boolean v1, Lcom/vivo/camera/unlock/FilterExtra;->sApplied:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_e3

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 28
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/vivo/camera/unlock/FilterExtra;->sApplied:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_e3

    .line 30
    :try_start_c
    const-string v2, "com.android.camera.featureconfig.configuration.database.FilterDataBase"

    invoke-static {v2, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 31
    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "movie10_filter_names_string"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "movie14_filter_names_string_x100"

    aput-object v4, v3, v1

    .line 35
    move v1, v5

    :goto_1f
    if-ge v1, v2, :cond_c9

    aget-object v4, v3, v1
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_ca

    .line 37
    :try_start_23
    invoke-virtual {p0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 38
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 39
    instance-of v9, v8, Ljava/util/List;

    if-nez v9, :cond_48

    .line 40
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[VivoCamUnlock] filter extra field not list: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 41
    goto/16 :goto_c5

    .line 44
    :cond_48
    check-cast v8, Ljava/util/List;

    .line 45
    new-instance v9, Ljava/util/ArrayList;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    sget-object v11, Lcom/vivo/camera/unlock/FilterExtra;->EXTRA:[Ljava/lang/String;

    array-length v11, v11

    add-int/2addr v10, v11

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 46
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 47
    nop

    .line 48
    sget-object v8, Lcom/vivo/camera/unlock/FilterExtra;->EXTRA:[Ljava/lang/String;

    array-length v10, v8

    move v11, v5

    move v12, v11

    :goto_60
    if-ge v11, v10, :cond_72

    aget-object v13, v8, v11

    .line 49
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_6f

    .line 50
    const-string v14, "humanity_life"

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v14

    if-gez v14, :cond_extra_append

    invoke-virtual {v9, v14, v13}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)Z

    goto :cond_extra_added

    :cond_extra_append
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_extra_added
    .line 51
    add-int/lit8 v12, v12, 0x1

    .line 48
    :cond_6f
    add-int/lit8 v11, v11, 0x1

    goto :goto_60

    .line 54
    :cond_72
    invoke-virtual {v6, v7, v9}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 55
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[VivoCamUnlock] filter extra "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " added="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " total="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_a3
    .catchall {:try_start_23 .. :try_end_a3} :catchall_a4

    .line 58
    goto :goto_c5

    .line 56
    :catchall_a4
    move-exception v6

    .line 57
    :try_start_a5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[VivoCamUnlock] filter extra "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " err="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_c5
    .catchall {:try_start_a5 .. :try_end_c5} :catchall_ca

    .line 35
    :goto_c5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1f

    .line 62
    :cond_c9
    goto :goto_e1

    .line 60
    :catchall_ca
    move-exception p0

    .line 61
    :try_start_cb
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VivoCamUnlock] filter extra error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_e1
    .catchall {:try_start_cb .. :try_end_e1} :catchall_e3

    .line 63
    :goto_e1
    monitor-exit v0

    return-void

    .line 26
    :catchall_e3
    move-exception p0

    :try_start_e4
    monitor-exit v0
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_e3

    throw p0
.end method
