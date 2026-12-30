.class public Lcom/ailiwean/core/WorkThreadServer;
.super Ljava/lang/Object;
.source "WorkThreadServer.java"


# static fields
.field private static final corePoolSize:I = 0x2

.field private static final keepAliveTime:I = 0x1e

.field private static final maximumPoolSize:I = 0x3

.field private static final queueMaxSize:I = 0x2


# instance fields
.field private executor:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method private constructor <init>()V
    .locals 9

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v8, Lcom/ailiwean/core/RespectScalePool;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 20
    invoke-static {v0, v0, v1}, Lcom/ailiwean/core/RespectScaleQueue;->create(III)Lcom/ailiwean/core/RespectScaleQueue;

    move-result-object v6

    new-instance v7, Lcom/ailiwean/core/RespectScalePool$RespectScalePolicy;

    invoke-direct {v7}, Lcom/ailiwean/core/RespectScalePool$RespectScalePolicy;-><init>()V

    const/4 v1, 0x2

    const/4 v2, 0x3

    const-wide/16 v3, 0x1e

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/ailiwean/core/RespectScalePool;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v8, p0, Lcom/ailiwean/core/WorkThreadServer;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public static createInstance()Lcom/ailiwean/core/WorkThreadServer;
    .locals 1

    .line 35
    new-instance v0, Lcom/ailiwean/core/WorkThreadServer;

    invoke-direct {v0}, Lcom/ailiwean/core/WorkThreadServer;-><init>()V

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/ailiwean/core/WorkThreadServer;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    :cond_0
    return-void
.end method

.method public post(Lcom/ailiwean/core/TypeRunnable;)V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/ailiwean/core/WorkThreadServer;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public quit()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/ailiwean/core/WorkThreadServer;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 46
    iget-object v0, p0, Lcom/ailiwean/core/WorkThreadServer;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/ailiwean/core/WorkThreadServer;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    :cond_0
    return-void
.end method
