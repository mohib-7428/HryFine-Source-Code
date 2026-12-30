.class public Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;
.super Ljava/lang/Object;
.source "CircuitBreakerInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;,
        Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;
    }
.end annotation


# static fields
.field private static final THRESHOLD_STATE_SWITCH_FOR_CONTINUOUS_FAIL:I = 0x5

.field private static final THRESHOLD_STATE_SWITCH_FOR_CONTINUOUS_SUCCESS:I = 0x2

.field private static final TIMEOUT_FOR_OPEN_STATE:J = 0x2710L

.field private static final TIMEOUT_FOR_RESET_ALL:J = 0xea60L


# instance fields
.field private entryOpenStateTimestamp:J

.field private failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private footprintWriter:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;

.field private recentErrorTimestamp:J

.field private state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

.field private successCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 68
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->successCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 69
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->CLOSED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 72
    new-instance v0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;-><init>(Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$1;)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->footprintWriter:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    .line 82
    invoke-static {}, Lcom/tencent/qcloud/core/task/TaskManager;->getInstance()Lcom/tencent/qcloud/core/task/TaskManager;

    move-result-object v1

    invoke-virtual {v0}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/tencent/qcloud/core/task/TaskManager;->get(Ljava/lang/String;)Lcom/tencent/qcloud/core/task/QCloudTask;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/http/HttpTask;

    if-eqz v1, :cond_d

    .line 84
    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v2

    if-nez v2, :cond_d

    .line 90
    const-class v2, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;

    monitor-enter v2

    .line 91
    :try_start_0
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v4, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->OPEN:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    if-ne v3, v4, :cond_0

    .line 92
    sget-object v3, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->entryOpenStateTimestamp:J

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    const-wide/16 v5, 0x2710

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 95
    sget-object v3, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->HALF_OPENED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 98
    :cond_0
    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->recentErrorTimestamp:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    if-lez v3, :cond_1

    .line 99
    sget-object v3, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->recentErrorTimestamp:J

    sub-long/2addr v7, v9

    invoke-virtual {v3, v7, v8}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v7

    const-wide/32 v9, 0xea60

    cmp-long v3, v7, v9

    if-lez v3, :cond_1

    .line 102
    sget-object v3, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->CLOSED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 103
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->successCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 104
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 105
    iput-wide v5, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->recentErrorTimestamp:J

    .line 108
    :cond_1
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->footprintWriter:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;

    invoke-virtual {v3, v1}, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;->noRecords(Lcom/tencent/qcloud/core/http/HttpTask;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 109
    iget-object v5, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->footprintWriter:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;

    invoke-virtual {v5, v1}, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$FootprintWriter;->remember(Lcom/tencent/qcloud/core/http/HttpTask;)V

    .line 111
    :cond_2
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 113
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v5, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->OPEN:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    if-ne v2, v5, :cond_5

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->isDownloadTask()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->isUploadTask()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_3
    if-eqz v3, :cond_4

    goto :goto_0

    .line 115
    :cond_4
    const-string p1, "QCloudHttp"

    const-string v1, "CircuitBreaker deny %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    new-instance p1, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerDeniedException;

    const-string v0, "too many continuous errors."

    invoke-direct {p1, v0}, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerDeniedException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 120
    :cond_5
    :goto_0
    :try_start_1
    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    .line 121
    const-class v0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;

    monitor-enter v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 122
    :try_start_2
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v2, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->HALF_OPENED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    const/4 v3, 0x2

    if-ne v1, v2, :cond_6

    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->successCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    if-lt v1, v3, :cond_6

    .line 124
    const-string v1, "QCloudHttp"

    const-string v2, "CircuitBreaker is CLOSED."

    invoke-static {v1, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    sget-object v1, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->CLOSED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 126
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    goto :goto_1

    .line 127
    :cond_6
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v2, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->OPEN:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    if-ne v1, v2, :cond_7

    .line 128
    const-string v1, "QCloudHttp"

    const-string v2, "CircuitBreaker is HALF_OPENED."

    invoke-static {v1, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    sget-object v1, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->HALF_OPENED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 130
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->successCount:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    goto :goto_1

    .line 131
    :cond_7
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v2, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->CLOSED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    if-ne v1, v2, :cond_9

    .line 132
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-lez v1, :cond_8

    .line 134
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    sub-int/2addr v1, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 136
    :cond_8
    const-string v1, "QCloudHttp"

    const-string v2, "CircuitBreaker get success"

    invoke-static {v1, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    :cond_9
    :goto_1
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception p1

    .line 142
    const-class v0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;

    monitor-enter v0

    .line 143
    :try_start_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->recentErrorTimestamp:J

    .line 144
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v2, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->CLOSED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    if-ne v1, v2, :cond_b

    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    const/4 v2, 0x5

    if-ge v1, v2, :cond_a

    goto :goto_2

    .line 146
    :cond_a
    const-string v1, "QCloudHttp"

    const-string v2, "CircuitBreaker is OPEN."

    invoke-static {v1, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    sget-object v1, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->OPEN:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 148
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->entryOpenStateTimestamp:J

    goto :goto_3

    .line 149
    :cond_b
    :goto_2
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    sget-object v2, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->HALF_OPENED:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    if-ne v1, v2, :cond_c

    .line 150
    const-string v1, "QCloudHttp"

    const-string v2, "CircuitBreaker is OPEN."

    invoke-static {v1, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    sget-object v1, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;->OPEN:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->state:Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor$State;

    .line 152
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->entryOpenStateTimestamp:J

    goto :goto_3

    .line 154
    :cond_c
    const-string v1, "QCloudHttp"

    const-string v2, "CircuitBreaker get fail: %d"

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/interceptor/CircuitBreakerInterceptor;->failedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 155
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 154
    invoke-static {v1, v2, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 159
    throw p1

    :catchall_1
    move-exception p1

    .line 157
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :catchall_2
    move-exception p1

    .line 111
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p1

    .line 85
    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "CANCELED"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
