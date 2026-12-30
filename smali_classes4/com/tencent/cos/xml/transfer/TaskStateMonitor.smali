.class final Lcom/tencent/cos/xml/transfer/TaskStateMonitor;
.super Ljava/lang/Object;
.source "TaskStateMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;
    }
.end annotation


# static fields
.field public static final MESSAGE_RELEASE_LOOP:I = 0x3

.field public static final MESSAGE_TASK_CONSTRAINT:I = 0x5

.field public static final MESSAGE_TASK_INIT:I = 0x4

.field public static final MESSAGE_TASK_MANUAL:I = 0x2

.field public static final MESSAGE_TASK_RESULT:I = 0x1

.field private static final TAG:Ljava/lang/String; = "TaskStateMonitor"

.field private static monitor:Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

.field private static taskHandler:Landroid/os/Handler;


# instance fields
.field private executorService:Ljava/util/concurrent/ExecutorService;

.field private volatile isRunning:Z

.field private looper:Landroid/os/Looper;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->isRunning:Z

    .line 58
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->executorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/transfer/TaskStateMonitor;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->releaseLooper()V

    return-void
.end method

.method public static getInstance()Lcom/tencent/cos/xml/transfer/TaskStateMonitor;
    .locals 2

    .line 62
    const-class v0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->monitor:Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    if-nez v1, :cond_0

    .line 64
    new-instance v1, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    invoke-direct {v1}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;-><init>()V

    sput-object v1, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->monitor:Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    .line 66
    :cond_0
    sget-object v1, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->monitor:Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    invoke-direct {v1}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->monitor()V

    .line 67
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    sget-object v0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->monitor:Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    return-object v0

    :catchall_0
    move-exception v1

    .line 67
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private monitor()V
    .locals 1

    .line 72
    iget-boolean v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->isRunning:Z

    if-eqz v0, :cond_0

    return-void

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->isRunning:Z

    return-void
.end method

.method private releaseLooper()V
    .locals 0

    .line 196
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->quitSafely()V

    return-void
.end method

.method private setMessageQueue()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/ClassNotFoundException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 127
    const-class v0, Landroid/os/Looper;

    const-string v1, "mQueue"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 129
    const-string v2, "android.os.MessageQueue"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 130
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 131
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, v2, v5

    .line 132
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 133
    invoke-virtual {v6}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 134
    array-length v8, v7

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_1

    aget-object v10, v7, v9

    .line 135
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "boolean"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 136
    iget-object v7, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->looper:Landroid/os/Looper;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v7, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getLooper()Landroid/os/Looper;
    .locals 1

    .line 144
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 149
    :cond_0
    monitor-enter p0

    .line 150
    :catch_0
    :goto_0
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->looper:Landroid/os/Looper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 152
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 156
    :cond_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 157
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->looper:Landroid/os/Looper;

    return-object v0

    :catchall_0
    move-exception v0

    .line 156
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public quitSafely()V
    .locals 2

    .line 164
    sget-object v0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->taskHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 165
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 167
    invoke-virtual {v0}, Landroid/os/Looper;->quitSafely()V

    :cond_0
    const/4 v0, 0x0

    .line 169
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->isRunning:Z

    return-void
.end method

.method public run()V
    .locals 3

    .line 81
    monitor-enter p0

    .line 82
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->looper:Landroid/os/Looper;

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 86
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 87
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->looper:Landroid/os/Looper;

    if-nez v0, :cond_1

    .line 88
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 89
    monitor-enter p0

    .line 90
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->looper:Landroid/os/Looper;

    .line 91
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 92
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 96
    :cond_1
    :goto_0
    :try_start_2
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->setMessageQueue()V
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    goto :goto_1

    :catch_3
    move-exception v0

    goto :goto_1

    :catch_4
    move-exception v0

    .line 98
    :goto_1
    const-string v1, "TaskStateMonitor"

    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 100
    :goto_2
    new-instance v0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$1;

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$1;-><init>(Lcom/tencent/cos/xml/transfer/TaskStateMonitor;Landroid/os/Looper;)V

    sput-object v0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->taskHandler:Landroid/os/Handler;

    .line 123
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void

    :catchall_1
    move-exception v0

    .line 86
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method protected sendStateMessage(Lcom/tencent/cos/xml/transfer/COSXMLTask;Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;I)V
    .locals 2

    .line 183
    sget-object v0, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->taskHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    .line 184
    :cond_0
    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 185
    iput p5, v0, Landroid/os/Message;->what:I

    .line 186
    new-instance p5, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;

    const/4 v1, 0x0

    invoke-direct {p5, p0, v1}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;-><init>(Lcom/tencent/cos/xml/transfer/TaskStateMonitor;Lcom/tencent/cos/xml/transfer/TaskStateMonitor$1;)V

    .line 187
    iput-object p1, p5, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;->cosxmlTask:Lcom/tencent/cos/xml/transfer/COSXMLTask;

    .line 188
    iput-object p2, p5, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;->transferState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 189
    iput-object p3, p5, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;->exception:Ljava/lang/Exception;

    .line 190
    iput-object p4, p5, Lcom/tencent/cos/xml/transfer/TaskStateMonitor$StructMsg;->result:Lcom/tencent/cos/xml/model/CosXmlResult;

    .line 191
    iput-object p5, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 192
    sget-object p1, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->taskHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected stateTransform(Lcom/tencent/cos/xml/transfer/COSXMLTask;Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V
    .locals 0

    .line 176
    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/tencent/cos/xml/transfer/COSXMLTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    return-void
.end method
