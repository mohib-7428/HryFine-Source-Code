.class public Lcom/ailiwean/core/RespectScalePool$RespectScalePolicy;
.super Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;
.source "RespectScalePool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ailiwean/core/RespectScalePool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RespectScalePolicy"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    return-void
.end method


# virtual methods
.method public rejectedExecution(Ljava/lang/Runnable;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 2

    .line 37
    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 39
    :cond_0
    instance-of v0, p1, Lcom/ailiwean/core/TypeRunnable;

    if-eqz v0, :cond_2

    instance-of v0, p2, Lcom/ailiwean/core/RespectScalePool;

    if-eqz v0, :cond_2

    .line 41
    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    instance-of v0, v0, Lcom/ailiwean/core/RespectScaleQueue;

    if-nez v0, :cond_1

    goto :goto_0

    .line 46
    :cond_1
    move-object v0, p1

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    .line 47
    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v1

    check-cast v1, Lcom/ailiwean/core/RespectScaleQueue;

    .line 49
    iget v0, v0, Lcom/ailiwean/core/TypeRunnable;->type:I

    invoke-virtual {v1, v0}, Lcom/ailiwean/core/RespectScaleQueue;->poll(I)Lcom/ailiwean/core/TypeRunnable;

    .line 50
    invoke-virtual {p2, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 42
    :cond_2
    :goto_0
    invoke-super {p0, p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;->rejectedExecution(Ljava/lang/Runnable;Ljava/util/concurrent/ThreadPoolExecutor;)V

    return-void
.end method
