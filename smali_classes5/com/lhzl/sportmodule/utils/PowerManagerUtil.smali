.class public Lcom/lhzl/sportmodule/utils/PowerManagerUtil;
.super Ljava/lang/Object;
.source "PowerManagerUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;,
        Lcom/lhzl/sportmodule/utils/PowerManagerUtil$Holder;
    }
.end annotation


# instance fields
.field private mInnerThreadFactory:Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;

.field private mLastWakupTime:J

.field private mMinWakeupInterval:J

.field private pm:Landroid/os/PowerManager;

.field private pmLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pm:Landroid/os/PowerManager;

    .line 22
    iput-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pmLock:Landroid/os/PowerManager$WakeLock;

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mLastWakupTime:J

    const-wide/16 v1, 0x2710

    .line 32
    iput-wide v1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mMinWakeupInterval:J

    .line 34
    iput-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mInnerThreadFactory:Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;

    return-void
.end method

.method static synthetic access$100(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pm:Landroid/os/PowerManager;

    return-object p0
.end method

.method static synthetic access$102(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/os/PowerManager;)Landroid/os/PowerManager;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pm:Landroid/os/PowerManager;

    return-object p1
.end method

.method static synthetic access$200(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager$WakeLock;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pmLock:Landroid/os/PowerManager$WakeLock;

    return-object p0
.end method

.method static synthetic access$202(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/os/PowerManager$WakeLock;)Landroid/os/PowerManager$WakeLock;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pmLock:Landroid/os/PowerManager$WakeLock;

    return-object p1
.end method

.method private acquirePowerLock(Landroid/content/Context;I)V
    .locals 6

    if-eqz p1, :cond_2

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 84
    iget-wide v2, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mLastWakupTime:J

    sub-long v2, v0, v2

    iget-wide v4, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mMinWakeupInterval:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 88
    :cond_0
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mLastWakupTime:J

    .line 90
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mInnerThreadFactory:Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;

    if-nez v0, :cond_1

    .line 91
    new-instance v0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;-><init>(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mInnerThreadFactory:Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;

    .line 94
    :cond_1
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->mInnerThreadFactory:Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;

    new-instance v1, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;-><init>(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    .line 79
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string/jumbo p2, "when invoke aquirePowerLock ,  context is null which is unacceptable"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getInstance()Lcom/lhzl/sportmodule/utils/PowerManagerUtil;
    .locals 1

    .line 37
    sget-object v0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$Holder;->instance:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    return-object v0
.end method


# virtual methods
.method public isScreenOn(Landroid/content/Context;)Z
    .locals 4

    .line 47
    :try_start_0
    const-class v0, Landroid/os/PowerManager;

    const-string v1, "isScreenOn"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 49
    iget-object v1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pm:Landroid/os/PowerManager;

    if-nez v1, :cond_0

    .line 50
    const-string v1, "power"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pm:Landroid/os/PowerManager;

    .line 52
    :cond_0
    iget-object p1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->pm:Landroid/os/PowerManager;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x1

    return p1
.end method

.method public wakeUpScreen(Landroid/content/Context;)V
    .locals 1

    const v0, 0x10000006

    .line 64
    invoke-direct {p0, p1, v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->acquirePowerLock(Landroid/content/Context;I)V

    return-void
.end method
