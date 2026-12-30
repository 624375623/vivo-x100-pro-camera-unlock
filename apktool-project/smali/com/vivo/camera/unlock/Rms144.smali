.class public final Lcom/vivo/camera/unlock/Rms144;
.super Ljava/lang/Object;
.source "Rms144.java"


# static fields
.field private static final FLAGS:I = 0xe

.field private static final HANDLE_A:J = 0xdbba1L

.field private static final HANDLE_B:J = 0xdbba2L

.field private static final KEY_HANDLE:Ljava/lang/String; = "force_144_handle"

.field public static final TAG:Ljava/lang/String; = "VivoCamUnlock"

.field private static final TX_ACQUIRE_V2:I = 0x1f

.field private static final TX_RELEASE:I = 0x18

.field private static sGetService:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static binder()Landroid/os/IBinder;
    .locals 6

    const/4 v0, 0x0

    .line 105
    :try_start_0
    sget-object v1, Lcom/vivo/camera/unlock/Rms144;->sGetService:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    .line 106
    const-string v1, "android.os.ServiceManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 107
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/vivo/camera/unlock/Rms144;->sGetService:Ljava/lang/reflect/Method;

    .line 109
    :cond_0
    const-string v2, "rms"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 111
    const-string v2, "VivoCamUnlock"

    const-string v3, "rms service unavailable"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 117
    const-string v0, "config_x90v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized release(Landroid/content/Context;)Z
    .locals 6

    const-class v0, Lcom/vivo/camera/unlock/Rms144;

    monitor-enter v0

    .line 78
    :try_start_0
    invoke-static {}, Lcom/vivo/camera/unlock/Rms144;->binder()Landroid/os/IBinder;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 80
    monitor-exit v0

    goto :goto_0

    :cond_0
    const-wide/32 v3, 0xdbba1

    .line 82
    :try_start_1
    invoke-static {v1, v3, v4}, Lcom/vivo/camera/unlock/Rms144;->releaseHandle(Landroid/os/IBinder;J)Z

    move-result v3

    const-wide/32 v4, 0xdbba2

    .line 83
    invoke-static {v1, v4, v5}, Lcom/vivo/camera/unlock/Rms144;->releaseHandle(Landroid/os/IBinder;J)Z

    move-result v1

    .line 84
    invoke-static {p0}, Lcom/vivo/camera/unlock/Rms144;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v4, "force_144_handle"

    invoke-interface {p0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 85
    const-string p0, "VivoCamUnlock"

    const-string v4, "global refresh votes released"

    invoke-static {p0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v2, 0x1

    .line 86
    :cond_2
    monitor-exit v0

    :goto_0
    return v2

    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method private static releaseHandle(Landroid/os/IBinder;J)Z
    .locals 3

    .line 90
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x0

    .line 92
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    invoke-virtual {v0, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    const/16 v2, 0x18

    .line 94
    invoke-interface {p0, v2, v0, p1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 96
    :try_start_1
    const-string p1, "VivoCamUnlock"

    const-string p2, "rms release failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 99
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v1

    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 100
    throw p0
.end method

.method public static declared-synchronized vote(Landroid/content/Context;I)Z
    .locals 13

    const-string v0, "global refresh vote "

    const-string v1, "rms acquire "

    const-class v2, Lcom/vivo/camera/unlock/Rms144;

    monitor-enter v2

    .line 35
    :try_start_0
    invoke-static {}, Lcom/vivo/camera/unlock/Rms144;->binder()Landroid/os/IBinder;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v4, 0x0

    if-nez v3, :cond_0

    .line 37
    monitor-exit v2

    return v4

    .line 39
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/vivo/camera/unlock/Rms144;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 40
    const-string v5, "force_144_handle"

    const-wide/32 v6, 0xdbba1

    invoke-interface {p0, v5, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long v5, v8, v6

    if-nez v5, :cond_1

    const-wide/32 v6, 0xdbba2

    .line 43
    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 46
    :try_start_2
    invoke-virtual {v5, v6, v7}, Landroid/os/Parcel;->writeLong(J)V

    .line 47
    const-string v10, "FixRate"

    invoke-virtual {v5, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 48
    const-string v10, "VivoCamUnlock"

    invoke-virtual {v5, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v10, -0x1

    .line 49
    invoke-virtual {v5, v10}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    invoke-virtual {v5, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    invoke-virtual {v5, v10}, Landroid/os/Parcel;->writeInt(I)V

    .line 56
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v10, 0xe

    .line 59
    invoke-virtual {v5, v10}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/16 v12, 0x1f

    .line 62
    invoke-interface {v3, v12, v5, v10, v11}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v10

    .line 64
    :try_start_3
    const-string v11, "VivoCamUnlock"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " failed"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 66
    :goto_0
    :try_start_4
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    if-eqz v4, :cond_2

    .line 69
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "force_144_handle"

    invoke-interface {p0, v1, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 70
    invoke-static {v3, v8, v9}, Lcom/vivo/camera/unlock/Rms144;->releaseHandle(Landroid/os/IBinder;J)Z

    .line 71
    const-string p0, "VivoCamUnlock"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " accepted"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 73
    :cond_2
    monitor-exit v2

    return v4

    :catchall_1
    move-exception p0

    .line 66
    :try_start_5
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 67
    throw p0

    :goto_1
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0

    :catchall_2
    move-exception p0

    goto :goto_1
.end method
