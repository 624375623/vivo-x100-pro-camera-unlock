.class public Lcom/dsh/camdial3/Hook;
.super Ljava/lang/Object;
.source "Hook.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;


# static fields
.field private static final CAMERA:Ljava/lang/String; = "com.android.camera"

.field private static final CONFIGS:[Ljava/lang/String;

.field private static final METHODS:[Ljava/lang/String;

.field private static final PKG_PREFIX:Ljava/lang/String; = "com.android.camera.featureconfig."

.field private static final TAG:Ljava/lang/String; = "CamDial3: "

.field private static volatile sModule:Ljava/lang/String;


# instance fields
.field private final done:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 25
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324$$MEAT"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX$$MEAT"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2324F_EX"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2232$$MEAT"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2232"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2232F_EX$$MEAT"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const-string v1, "com.android.camera.featureconfig.FeatureConfig_meat_PD2232F_EX"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const-string v6, "com.android.camera.featureconfig.FeatureConfig_meat_PD2241$$MEAT"

    const/16 v2, 0x8

    aput-object v6, v0, v2

    const-string v6, "com.android.camera.featureconfig.FeatureConfig_common"

    const/16 v2, 0x9

    aput-object v6, v0, v2

    const/4 v5, 0x3

    sput-object v0, Lcom/dsh/camdial3/Hook;->CONFIGS:[Ljava/lang/String;

    .line 35
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "isSupportCircleRulerZoom"

    aput-object v1, v0, v2

    const-string v1, "isSupportCircleRulerZoomLimit"

    aput-object v1, v0, v3

    const-string v1, "isSupportZoomCircleFront"

    aput-object v1, v0, v4

    sput-object v0, Lcom/dsh/camdial3/Hook;->METHODS:[Ljava/lang/String;

    .line 43
    const-string v0, ""

    sput-object v0, Lcom/dsh/camdial3/Hook;->sModule:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/dsh/camdial3/Hook;->done:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$000(Ljava/io/InputStream;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-static {p0}, Lcom/dsh/camdial3/Hook;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/dsh/camdial3/Hook;Ljava/lang/Class;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/dsh/camdial3/Hook;->hookClass(Ljava/lang/Class;)V

    return-void
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/dsh/camdial3/Hook;->METHODS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/dsh/camdial3/Hook;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)I
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2, p3}, Lcom/dsh/camdial3/Hook;->force(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)I

    move-result p0

    return p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/dsh/camdial3/Hook;->sModule:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$402(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 18
    sput-object p0, Lcom/dsh/camdial3/Hook;->sModule:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/Object;)V
    .locals 0

    .line 18
    invoke-static {p0}, Lcom/dsh/camdial3/Hook;->fillDesc(Ljava/lang/Object;)V

    return-void
.end method

.method private static fillDesc(Ljava/lang/Object;)V
    .locals 4

    .line 279
    :try_start_0
    const-string v0, "com.android.camera.entity.zoom.ZoomDescOption"

    .line 280
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 279
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 281
    const-string v1, "zoom"

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 282
    if-nez v1, :cond_0

    const-string v1, "1.0"

    goto :goto_0

    :cond_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 283
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 284
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 285
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    const-string v0, "zoomDescOptions"

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    goto :goto_1

    .line 287
    :catchall_0
    move-exception p0

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CamDial3: fillDesc failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 290
    :goto_1
    return-void
.end method

.method private force(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 79
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1, p2, p3}, Lde/robv/android/xposed/XposedHelpers;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v1

    .line 80
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v1, v2, :cond_0

    const-class v2, Ljava/lang/Boolean;

    if-eq v1, v2, :cond_0

    return v0

    .line 81
    :cond_0
    array-length v1, p3

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/Object;

    .line 82
    array-length v3, p3

    invoke-static {p3, v0, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 83
    array-length p3, p3

    new-instance v3, Lcom/dsh/camdial3/Hook$1;

    invoke-direct {v3, p0}, Lcom/dsh/camdial3/Hook$1;-><init>(Lcom/dsh/camdial3/Hook;)V

    aput-object v3, v1, p3

    .line 88
    invoke-static {p1, p2, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    return v2

    .line 90
    :catchall_0
    move-exception p1

    .line 91
    return v0
.end method

.method private static getPoint(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 262
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 263
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 264
    :goto_0
    if-eqz v1, :cond_3

    const-class v2, Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    .line 265
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 266
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "CameraTypeZoomPoint"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 268
    :cond_1
    const/4 v6, 0x1

    :try_start_0
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 269
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 270
    :catchall_0
    move-exception v5

    .line 265
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 272
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    .line 274
    :cond_3
    return-object v0
.end method

.method private guardCircleDesc(Ljava/lang/ClassLoader;)V
    .locals 6

    .line 231
    nop

    .line 235
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.android.camera.ui.commonui.zoomui.widget.circlegroup.ZoomCircleGroupManager$5"

    invoke-static {v1, p1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 236
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    array-length v1, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_1

    :try_start_1
    aget-object v3, p1, v0

    .line 237
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    .line 238
    const-string v5, "onCheckChanged"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "onCheckedBtnClickAgain"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 239
    :cond_0
    new-instance v4, Lcom/dsh/camdial3/Hook$6;

    invoke-direct {v4, p0}, Lcom/dsh/camdial3/Hook$6;-><init>(Lcom/dsh/camdial3/Hook;)V

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 253
    add-int/lit8 v2, v2, 0x1

    .line 236
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 255
    :catchall_0
    move-exception p1

    move v0, v2

    goto :goto_2

    .line 257
    :cond_1
    goto :goto_3

    .line 255
    :catchall_1
    move-exception p1

    .line 256
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CamDial3: guard failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    move v2, v0

    .line 258
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CamDial3: desc guard hooks="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 259
    return-void
.end method

.method private hookClass(Ljava/lang/Class;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 60
    if-nez p1, :cond_0

    return-void

    .line 61
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 62
    const-string v1, "com.android.camera.featureconfig."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/dsh/camdial3/Hook;->done:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 63
    nop

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    sget-object v2, Lcom/dsh/camdial3/Hook;->METHODS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v7, v2, v5

    .line 66
    new-array v8, v4, [Ljava/lang/Class;

    invoke-direct {p0, p1, v7, v8}, Lcom/dsh/camdial3/Hook;->force(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)I

    move-result v8

    .line 67
    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v4

    invoke-direct {p0, p1, v7, v9}, Lcom/dsh/camdial3/Hook;->force(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)I

    move-result v9

    .line 68
    add-int/2addr v9, v8

    add-int/2addr v6, v9

    .line 69
    if-lez v9, :cond_2

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-lez v8, :cond_1

    const-string v8, "()"

    goto :goto_1

    :cond_1
    const-string v8, "(S)"

    :goto_1
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 65
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 71
    :cond_3
    const-string v2, "PD2232"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "PD2232$$MEAT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    .line 72
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CamDial3: match "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hit="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 74
    :goto_2
    invoke-direct {p0, p1}, Lcom/dsh/camdial3/Hook;->logConstructed(Ljava/lang/Class;)V

    .line 75
    return-void

    .line 62
    :cond_5
    return-void
.end method

.method private hookInstance(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 164
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/dsh/camdial3/Hook$4;

    invoke-direct {v1, p0, p1}, Lcom/dsh/camdial3/Hook$4;-><init>(Lcom/dsh/camdial3/Hook;Ljava/lang/ClassLoader;)V

    const-string p1, "camdial3-inst"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 203
    return-void
.end method

.method private logConstructed(Ljava/lang/Class;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 152
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 153
    new-instance v3, Lcom/dsh/camdial3/Hook$3;

    invoke-direct {v3, p0}, Lcom/dsh/camdial3/Hook$3;-><init>(Lcom/dsh/camdial3/Hook;)V

    invoke-static {v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 159
    :catchall_0
    move-exception p1

    :cond_0
    nop

    .line 160
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 144
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 145
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 146
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private scanApkClasses(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 96
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/dsh/camdial3/Hook$2;

    invoke-direct {v1, p0, p1}, Lcom/dsh/camdial3/Hook$2;-><init>(Lcom/dsh/camdial3/Hook;Ljava/lang/ClassLoader;)V

    const-string p1, "camdial3-scan"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 137
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 138
    return-void
.end method

.method private trackModule(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 208
    :try_start_0
    const-string v0, "com.android.camera.setting.SettingManager"

    .line 209
    invoke-static {v0, p1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "getCurrentModuleId"

    new-instance v1, Lcom/dsh/camdial3/Hook$5;

    invoke-direct {v1, p0}, Lcom/dsh/camdial3/Hook$5;-><init>(Lcom/dsh/camdial3/Hook;)V

    .line 208
    invoke-static {p1, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    goto :goto_0

    .line 224
    :catchall_0
    move-exception p1

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CamDial3: track module failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 227
    :goto_0
    return-void
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 4

    .line 47
    const-string v0, "com.android.camera"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 48
    :cond_0
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    .line 49
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CamDial3: attach "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 51
    sget-object p1, Lcom/dsh/camdial3/Hook;->CONFIGS:[Ljava/lang/String;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 52
    :try_start_0
    invoke-static {v3, v0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/dsh/camdial3/Hook;->hookClass(Ljava/lang/Class;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    .line 51
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_1
    invoke-direct {p0, v0}, Lcom/dsh/camdial3/Hook;->guardCircleDesc(Ljava/lang/ClassLoader;)V

    .line 55
    invoke-direct {p0, v0}, Lcom/dsh/camdial3/Hook;->scanApkClasses(Ljava/lang/ClassLoader;)V

    .line 56
    invoke-direct {p0, v0}, Lcom/dsh/camdial3/Hook;->hookInstance(Ljava/lang/ClassLoader;)V

    .line 57
    return-void
.end method
