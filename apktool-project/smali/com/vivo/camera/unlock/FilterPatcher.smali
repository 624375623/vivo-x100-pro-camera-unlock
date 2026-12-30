.class public final Lcom/vivo/camera/unlock/FilterPatcher;
.super Ljava/lang/Object;
.source "FilterPatcher.java"


# static fields
.field private static final FD:Ljava/lang/String; = "com.android.camera.featureconfig.configuration.database.FilterDataBase"

.field private static final HUMANITY_V1_X500:[Ljava/lang/String;

.field private static final HUMANITY_V2_X500:[Ljava/lang/String;

.field private static final PHOTO_EXTRA:[Ljava/lang/String;

.field private static final REMOVED_PHOTO_FILTERS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "[VivoCamUnlock]"

.field private static final TARGET_FIELDS:[Ljava/lang/String;

.field private static final X300_EXTRA:[Ljava/lang/String;

.field private static final X300_HDR:[Ljava/lang/String;

.field private static volatile patched:Z

.field private static volatile x300Enabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 16
    const-string v18, "smalltown"

    const-string v19, "yummy"

    const-string v1, "classicmovie"

    const-string v2, "old_dream"

    const-string v3, "provence"

    const-string v4, "kamakura_story"

    const-string v5, "whispers_of_autumn"

    const-string v6, "withequanimity"

    const-string v7, "stylecolor_humanities_black_and_white"

    const-string v8, "asakusa"

    const-string v9, "cedar"

    const-string v10, "classic_film"

    const-string v11, "feeling"

    const-string v12, "greenland"

    const-string v13, "hyaline"

    const-string v14, "moonlight"

    const-string v15, "retro"

    const-string v16, "retro_film"

    const-string v17, "rosa"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->PHOTO_EXTRA:[Ljava/lang/String;

    .line 41
    const-string v0, "island"

    const-string v1, "picnic"

    const-string v2, "lightfood"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->REMOVED_PHOTO_FILTERS:[Ljava/lang/String;

    .line 46
    const-string v11, "muted"

    const-string v12, "vibrant"

    const-string v0, "humanity_life"

    const-string v1, "humanity_portrait"

    const-string v2, "humanity_street"

    const-string v3, "warm_light"

    const-string v4, "cold_shadow"

    const-string v5, "sunny"

    const-string v6, "ricoh_gr"

    const-string v7, "ricoh_positive"

    const-string v8, "cold_white"

    const-string v9, "pack_film"

    const-string v10, "modern"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->X300_EXTRA:[Ljava/lang/String;

    .line 53
    const-string v0, "ricoh_positive"

    const-string v1, "cold_white"

    const-string v2, "pack_film"

    const-string v3, "ricoh_gr"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->X300_HDR:[Ljava/lang/String;

    .line 56
    const-string v0, "movie10_filter_names_string"

    const-string v1, "movie14_filter_names_string_x100"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->TARGET_FIELDS:[Ljava/lang/String;

    .line 59
    const-string v10, "humanities_fuji_nc"

    const-string v11, "stylecolor_humanities_black_and_white"

    const-string v0, "none"

    const-string v1, "humanity_life"

    const-string v2, "humanity_portrait"

    const-string v3, "humanity_street"

    const-string v4, "warm_light"

    const-string v5, "cold_shadow"

    const-string v6, "sunny"

    const-string v7, "ricoh_gr"

    const-string v8, "ricoh_positive"

    const-string v9, "cold_white"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->HUMANITY_V1_X500:[Ljava/lang/String;

    .line 64
    const-string v12, "clear_blue"

    const-string v13, "stylecolor_humanities_black_and_white"

    const-string v0, "none"

    const-string v1, "humanity_life"

    const-string v2, "humanity_portrait"

    const-string v3, "humanity_street"

    const-string v4, "warm_light"

    const-string v5, "cold_shadow"

    const-string v6, "sunny"

    const-string v7, "ricoh_gr"

    const-string v8, "ricoh_positive"

    const-string v9, "cold_white"

    const-string v10, "humanities_fuji_nc"

    const-string v11, "positive"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vivo/camera/unlock/FilterPatcher;->HUMANITY_V2_X500:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 70
    sput-boolean v0, Lcom/vivo/camera/unlock/FilterPatcher;->patched:Z

    .line 71
    sput-boolean v0, Lcom/vivo/camera/unlock/FilterPatcher;->x300Enabled:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isRemovedPhotoFilter(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 156
    sget-object v1, Lcom/vivo/camera/unlock/FilterPatcher;->REMOVED_PHOTO_FILTERS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 157
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private static log(Ljava/lang/String;)V
    .locals 2

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[VivoCamUnlock] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static merge(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 125
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    .line 126
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 127
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_3

    .line 128
    check-cast v1, Ljava/util/List;

    .line 129
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 130
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 131
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 132
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "add"

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 133
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 136
    :cond_0
    array-length v4, p2

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v7, p2, v5

    if-eqz v7, :cond_1

    .line 137
    invoke-virtual {v2, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    add-int v8, v1, v6

    .line 138
    invoke-virtual {v3, v8, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    if-lez v6, :cond_3

    .line 143
    invoke-virtual {p0, v0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "merged "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " +"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " -> "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 148
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "merge "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static declared-synchronized patch(Ljava/lang/ClassLoader;)V
    .locals 7

    const-class v0, Lcom/vivo/camera/unlock/FilterPatcher;

    monitor-enter v0

    .line 97
    :try_start_0
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 98
    :try_start_1
    sget-boolean v1, Lcom/vivo/camera/unlock/FilterPatcher;->patched:Z

    if-eqz v1, :cond_0

    .line 99
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    goto :goto_2

    .line 102
    :cond_0
    :try_start_2
    const-string v1, "com.android.camera.featureconfig.configuration.database.FilterDataBase"

    const/4 v2, 0x1

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 103
    sget-object v1, Lcom/vivo/camera/unlock/FilterPatcher;->TARGET_FIELDS:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 104
    sget-object v6, Lcom/vivo/camera/unlock/FilterPatcher;->PHOTO_EXTRA:[Ljava/lang/String;

    invoke-static {p0, v5, v6}, Lcom/vivo/camera/unlock/FilterPatcher;->merge(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V

    .line 105
    sget-boolean v6, Lcom/vivo/camera/unlock/FilterPatcher;->x300Enabled:Z

    if-eqz v6, :cond_1

    .line 106
    sget-object v6, Lcom/vivo/camera/unlock/FilterPatcher;->X300_EXTRA:[Ljava/lang/String;

    invoke-static {p0, v5, v6}, Lcom/vivo/camera/unlock/FilterPatcher;->merge(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V

    .line 108
    :cond_1
    sget-object v6, Lcom/vivo/camera/unlock/FilterPatcher;->REMOVED_PHOTO_FILTERS:[Ljava/lang/String;

    invoke-static {p0, v5, v6}, Lcom/vivo/camera/unlock/FilterPatcher;->remove(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 110
    :cond_2
    sget-boolean v1, Lcom/vivo/camera/unlock/FilterPatcher;->x300Enabled:Z

    if-eqz v1, :cond_3

    .line 111
    const-string v1, "FILTER_COLOR_STYLE"

    sget-object v3, Lcom/vivo/camera/unlock/FilterPatcher;->X300_HDR:[Ljava/lang/String;

    invoke-static {p0, v1, v3}, Lcom/vivo/camera/unlock/FilterPatcher;->merge(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V

    .line 115
    :cond_3
    sput-boolean v2, Lcom/vivo/camera/unlock/FilterPatcher;->patched:Z

    .line 116
    const-string p0, "photo classic-movie filter patched"

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 118
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "patch failed (will retry): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V

    .line 120
    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 121
    monitor-exit v0

    :goto_2
    return-void

    .line 120
    :goto_3
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p0

    :catchall_1
    move-exception p0

    goto :goto_3

    :goto_4
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0

    :catchall_2
    move-exception p0

    goto :goto_4
.end method

.method public static photoFilterOrder()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 87
    const-string v1, "none"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    sget-object v1, Lcom/vivo/camera/unlock/FilterPatcher;->X300_EXTRA:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 89
    sget-object v1, Lcom/vivo/camera/unlock/FilterPatcher;->PHOTO_EXTRA:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private static remove(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 166
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    .line 167
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 168
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_2

    .line 171
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 173
    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 174
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_0

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 177
    :cond_0
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    goto :goto_0

    :cond_1
    if-lez v3, :cond_2

    .line 181
    invoke-virtual {p0, v0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 182
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "removed "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " photo filters from "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 185
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "remove "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void
.end method

.method private static setList(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "set "

    .line 191
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v1, 0x0

    .line 192
    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 193
    instance-of v2, v2, Ljava/util/List;

    if-eqz v2, :cond_0

    .line 194
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 195
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p2, p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " entries"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 198
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/vivo/camera/unlock/FilterPatcher;->log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public static setX300Enabled(Z)V
    .locals 0

    .line 74
    sput-boolean p0, Lcom/vivo/camera/unlock/FilterPatcher;->x300Enabled:Z

    return-void
.end method
