.class public Lme/panpf/sketch/request/RequestExecutor;
.super Ljava/lang/Object;
.source "RequestExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/request/RequestExecutor$DefaultThreadFactory;,
        Lme/panpf/sketch/request/RequestExecutor$DispatchCallback;,
        Lme/panpf/sketch/request/RequestExecutor$DispatchThread;
    }
.end annotation


# static fields
.field public static final DEFAULT_LOCAL_THREAD_POOL_SIZE:I = 0x3

.field public static final DEFAULT_NET_THREAD_POOL_SIZE:I = 0x3

.field private static final KEY:Ljava/lang/String; = "RequestExecutor"


# instance fields
.field private dispatchHandler:Landroid/os/Handler;

.field private dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

.field private localTaskExecutor:Ljava/util/concurrent/ExecutorService;

.field private localThreadPoolSize:I

.field private netTaskExecutor:Ljava/util/concurrent/ExecutorService;

.field private netThreadPoolSize:I

.field private shutdown:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    .line 55
    invoke-direct {p0, v0, v0}, Lme/panpf/sketch/request/RequestExecutor;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput p1, p0, Lme/panpf/sketch/request/RequestExecutor;->localThreadPoolSize:I

    .line 51
    iput p2, p0, Lme/panpf/sketch/request/RequestExecutor;->netThreadPoolSize:I

    return-void
.end method


# virtual methods
.method public isShutdown()Z
    .locals 1

    .line 172
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    return v0
.end method

.method public setLocalTaskExecutor(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    .line 122
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    if-eqz v0, :cond_0

    return-void

    .line 126
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public setNetTaskExecutor(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    .line 131
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    if-eqz v0, :cond_0

    return-void

    .line 135
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public shutdown()V
    .locals 2

    .line 145
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 146
    iput-object v1, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchHandler:Landroid/os/Handler;

    .line 149
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    if-eqz v0, :cond_1

    .line 151
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    invoke-virtual {v0}, Lme/panpf/sketch/request/RequestExecutor$DispatchThread;->quitSafely()Z

    .line 155
    iput-object v1, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    .line 158
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2

    .line 159
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 160
    iput-object v1, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    .line 163
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_3

    .line 164
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 165
    iput-object v1, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    :cond_3
    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    return-void
.end method

.method public submitDispatch(Ljava/lang/Runnable;)V
    .locals 4

    .line 59
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    if-eqz v0, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    if-nez v0, :cond_3

    .line 65
    :cond_1
    monitor-enter p0

    .line 66
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchHandler:Landroid/os/Handler;

    if-nez v0, :cond_2

    .line 67
    new-instance v0, Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    const-string v1, "DispatchThread"

    invoke-direct {v0, v1}, Lme/panpf/sketch/request/RequestExecutor$DispatchThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    .line 68
    invoke-virtual {v0}, Lme/panpf/sketch/request/RequestExecutor$DispatchThread;->start()V

    .line 69
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchThread:Lme/panpf/sketch/request/RequestExecutor$DispatchThread;

    invoke-virtual {v1}, Lme/panpf/sketch/request/RequestExecutor$DispatchThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lme/panpf/sketch/request/RequestExecutor$DispatchCallback;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lme/panpf/sketch/request/RequestExecutor$DispatchCallback;-><init>(Lme/panpf/sketch/request/RequestExecutor$1;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchHandler:Landroid/os/Handler;

    .line 71
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->dispatchHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :catchall_0
    move-exception p1

    .line 71
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public submitDownload(Ljava/lang/Runnable;)V
    .locals 10

    .line 99
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    if-eqz v0, :cond_0

    return-void

    .line 104
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_2

    .line 105
    monitor-enter p0

    .line 106
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 107
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    iget v3, p0, Lme/panpf/sketch/request/RequestExecutor;->netThreadPoolSize:I

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0xc8

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lme/panpf/sketch/request/RequestExecutor$DefaultThreadFactory;

    const-string v1, "DownloadThread"

    const/4 v2, 0x0

    invoke-direct {v8, v1, v2}, Lme/panpf/sketch/request/RequestExecutor$DefaultThreadFactory;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/RequestExecutor$1;)V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    const-wide/16 v4, 0x3c

    move-object v1, v0

    move v2, v3

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    .line 115
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 117
    :cond_2
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->netTaskExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public submitLoad(Ljava/lang/Runnable;)V
    .locals 10

    .line 77
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    if-eqz v0, :cond_0

    return-void

    .line 82
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_2

    .line 83
    monitor-enter p0

    .line 84
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 85
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    iget v3, p0, Lme/panpf/sketch/request/RequestExecutor;->localThreadPoolSize:I

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0xc8

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lme/panpf/sketch/request/RequestExecutor$DefaultThreadFactory;

    const-string v1, "LoadThread"

    const/4 v2, 0x0

    invoke-direct {v8, v1, v2}, Lme/panpf/sketch/request/RequestExecutor$DefaultThreadFactory;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/RequestExecutor$1;)V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    const-wide/16 v4, 0x3c

    move-object v1, v0

    move v2, v3

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    .line 93
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 95
    :cond_2
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/request/RequestExecutor;->localTaskExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 141
    iget-boolean v0, p0, Lme/panpf/sketch/request/RequestExecutor;->shutdown:Z

    if-eqz v0, :cond_0

    const-string v0, "shutdown"

    goto :goto_0

    :cond_0
    const-string v0, "running)"

    :goto_0
    const-string v1, "RequestExecutor"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
