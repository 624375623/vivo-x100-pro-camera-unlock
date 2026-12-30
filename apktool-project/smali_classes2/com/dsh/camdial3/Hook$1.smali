.class Lcom/dsh/camdial3/Hook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Hook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dsh/camdial3/Hook;->force(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsh/camdial3/Hook;


# direct methods
.method constructor <init>(Lcom/dsh/camdial3/Hook;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/dsh/camdial3/Hook$1;->this$0:Lcom/dsh/camdial3/Hook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 85
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 86
    return-void
.end method
