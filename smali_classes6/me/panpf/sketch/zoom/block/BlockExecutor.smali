.class public Lme/panpf/sketch/zoom/block/BlockExecutor;
.super Ljava/lang/Object;
.source "BlockExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "BlockExecutor"

.field private static final THREAD_NUMBER:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

.field callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

.field private decodeHandler:Lme/panpf/sketch/zoom/block/DecodeHandler;

.field private handlerThread:Landroid/os/HandlerThread;

.field private final handlerThreadLock:Ljava/lang/Object;

.field private initHandler:Lme/panpf/sketch/zoom/block/InitHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->THREAD_NUMBER:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThreadLock:Ljava/lang/Object;

    .line 46
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    .line 47
    new-instance p1, Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lme/panpf/sketch/zoom/block/CallbackHandler;-><init>(Landroid/os/Looper;Lme/panpf/sketch/zoom/block/BlockExecutor;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    return-void
.end method

.method private installHandlerThread()V
    .locals 5

    const-string v0, "ImageRegionDecodeThread"

    .line 54
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    if-nez v1, :cond_3

    .line 55
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThreadLock:Ljava/lang/Object;

    monitor-enter v1

    .line 56
    :try_start_0
    iget-object v2, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    if-nez v2, :cond_2

    .line 57
    sget-object v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->THREAD_NUMBER:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    const v4, 0x7fffffff

    if-lt v3, v4, :cond_0

    const/4 v3, 0x0

    .line 58
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 60
    :cond_0
    new-instance v3, Landroid/os/HandlerThread;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    .line 61
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    const v0, 0x100002

    .line 63
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 64
    const-string v0, "BlockExecutor"

    const-string v2, "image region decode thread %s started"

    iget-object v3, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 67
    :cond_1
    new-instance v0, Lme/panpf/sketch/zoom/block/DecodeHandler;

    iget-object v2, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lme/panpf/sketch/zoom/block/DecodeHandler;-><init>(Landroid/os/Looper;Lme/panpf/sketch/zoom/block/BlockExecutor;)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->decodeHandler:Lme/panpf/sketch/zoom/block/DecodeHandler;

    .line 68
    new-instance v0, Lme/panpf/sketch/zoom/block/InitHandler;

    iget-object v2, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lme/panpf/sketch/zoom/block/InitHandler;-><init>(Landroid/os/Looper;Lme/panpf/sketch/zoom/block/BlockExecutor;)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->initHandler:Lme/panpf/sketch/zoom/block/InitHandler;

    .line 70
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDelayRecycleDecodeThread()V

    .line 72
    :cond_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public cleanDecode(Ljava/lang/String;)V
    .locals 1

    .line 96
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->decodeHandler:Lme/panpf/sketch/zoom/block/DecodeHandler;

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/DecodeHandler;->clean(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public recycle(Ljava/lang/String;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->initHandler:Lme/panpf/sketch/zoom/block/InitHandler;

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/InitHandler;->clean(Ljava/lang/String;)V

    .line 109
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->decodeHandler:Lme/panpf/sketch/zoom/block/DecodeHandler;

    if-eqz v0, :cond_1

    .line 110
    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/DecodeHandler;->clean(Ljava/lang/String;)V

    .line 113
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/BlockExecutor;->recycleDecodeThread()V

    return-void
.end method

.method recycleDecodeThread()V
    .locals 4

    .line 117
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->initHandler:Lme/panpf/sketch/zoom/block/InitHandler;

    if-eqz v0, :cond_0

    .line 118
    const-string v1, "recycleDecodeThread"

    invoke-virtual {v0, v1}, Lme/panpf/sketch/zoom/block/InitHandler;->clean(Ljava/lang/String;)V

    .line 121
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->decodeHandler:Lme/panpf/sketch/zoom/block/DecodeHandler;

    if-eqz v0, :cond_1

    .line 122
    const-string v1, "recycleDecodeThread"

    invoke-virtual {v0, v1}, Lme/panpf/sketch/zoom/block/DecodeHandler;->clean(Ljava/lang/String;)V

    .line 125
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThreadLock:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_3

    .line 128
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    const v1, 0x100002

    .line 133
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 134
    const-string v1, "BlockExecutor"

    const-string v2, "image region decode thread %s quit"

    iget-object v3, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_2
    const/4 v1, 0x0

    .line 137
    iput-object v1, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->handlerThread:Landroid/os/HandlerThread;

    .line 139
    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public submitDecodeBlock(ILme/panpf/sketch/zoom/block/Block;)V
    .locals 1

    .line 88
    invoke-direct {p0}, Lme/panpf/sketch/zoom/block/BlockExecutor;->installHandlerThread()V

    .line 89
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->decodeHandler:Lme/panpf/sketch/zoom/block/DecodeHandler;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/zoom/block/DecodeHandler;->postDecode(ILme/panpf/sketch/zoom/block/Block;)V

    return-void
.end method

.method public submitInit(Ljava/lang/String;Lme/panpf/sketch/util/KeyCounter;Z)V
    .locals 2

    .line 80
    invoke-direct {p0}, Lme/panpf/sketch/zoom/block/BlockExecutor;->installHandlerThread()V

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockExecutor;->initHandler:Lme/panpf/sketch/zoom/block/InitHandler;

    invoke-virtual {p2}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result v1

    invoke-virtual {v0, p1, p3, v1, p2}, Lme/panpf/sketch/zoom/block/InitHandler;->postInit(Ljava/lang/String;ZILme/panpf/sketch/util/KeyCounter;)V

    return-void
.end method
