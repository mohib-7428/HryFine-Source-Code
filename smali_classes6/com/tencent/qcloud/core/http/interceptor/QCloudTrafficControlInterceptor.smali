.class public Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;
.super Ljava/lang/Object;
.source "QCloudTrafficControlInterceptor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$ModerateTrafficStrategy;,
        Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$AggressiveTrafficStrategy;,
        Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;,
        Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$ResizableSemaphore;
    }
.end annotation


# instance fields
.field private downloadTrafficStrategy:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;

.field private uploadTrafficStrategy:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$ModerateTrafficStrategy;

    const-string v1, "UploadStrategy-"

    sget v2, Lcom/tencent/qcloud/core/task/TaskExecutors;->UPLOAD_THREAD_COUNT:I

    invoke-direct {v0, v1, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$ModerateTrafficStrategy;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->uploadTrafficStrategy:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;

    .line 46
    new-instance v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$AggressiveTrafficStrategy;

    const-string v1, "DownloadStrategy-"

    sget v2, Lcom/tencent/qcloud/core/task/TaskExecutors;->DOWNLOAD_THREAD_COUNT:I

    invoke-direct {v0, v1, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$AggressiveTrafficStrategy;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->downloadTrafficStrategy:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;

    return-void
.end method

.method private getAverageStreamingSpeed(Lcom/tencent/qcloud/core/http/HttpTask;J)D
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 189
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->getTransferBodySize()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    div-double/2addr v0, v2

    long-to-double p1, p2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v2

    div-double/2addr v0, p1

    return-wide v0
.end method

.method private getSuitableStrategy(Lcom/tencent/qcloud/core/http/HttpTask;)Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;
    .locals 2

    .line 172
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isEnableTraffic()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 175
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isDownloadTask()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 176
    iget-object p1, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->downloadTrafficStrategy:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;

    return-object p1

    .line 177
    :cond_1
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isUploadTask()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 178
    iget-object p1, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->uploadTrafficStrategy:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;

    return-object p1

    :cond_2
    return-object v1
.end method

.method private processRequest(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    invoke-virtual {p1, p2}, Lcom/tencent/qcloud/core/http/NetworkProxy;->callHttpRequest(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public intercept(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    invoke-static {}, Lcom/tencent/qcloud/core/task/TaskManager;->getInstance()Lcom/tencent/qcloud/core/task/TaskManager;

    move-result-object v0

    invoke-virtual {p2}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/task/TaskManager;->get(Ljava/lang/String;)Lcom/tencent/qcloud/core/task/QCloudTask;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/HttpTask;

    if-eqz v0, :cond_9

    .line 195
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_9

    .line 199
    invoke-direct {p0, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->getSuitableStrategy(Lcom/tencent/qcloud/core/http/HttpTask;)Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 203
    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;->waitForPermit()V

    .line 205
    :cond_0
    const-string v2, " %s begin to execute"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "QCloudHttp"

    invoke-static {v4, v2, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x0

    .line 209
    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 210
    invoke-direct {p0, p1, p2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->processRequest(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1
    :try_end_0
    .catch Lcom/tencent/qcloud/core/common/QCloudClientException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Lcom/tencent/qcloud/core/common/QCloudServiceException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    .line 213
    :try_start_1
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTask;->isDownloadTask()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 214
    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/core/http/HttpTask;->convertResponse(Lokhttp3/Response;)V

    :cond_1
    if-eqz v1, :cond_3

    .line 217
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 218
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v2, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    .line 219
    invoke-direct {p0, v0, v2, v3}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->getAverageStreamingSpeed(Lcom/tencent/qcloud/core/http/HttpTask;J)D

    move-result-wide v2

    invoke-virtual {v1, p2, v2, v3}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;->reportSpeed(Lokhttp3/Request;D)V

    goto :goto_0

    .line 221
    :cond_2
    invoke-virtual {v1, p2, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;->reportException(Lokhttp3/Request;Ljava/io/IOException;)V
    :try_end_1
    .catch Lcom/tencent/qcloud/core/common/QCloudClientException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lcom/tencent/qcloud/core/common/QCloudServiceException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    :goto_0
    return-object p1

    :catch_0
    move-exception v0

    move-object v2, p1

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v2, p1

    goto :goto_2

    :catch_2
    move-exception v0

    move-object v2, p1

    goto :goto_3

    :catch_3
    move-exception v0

    move-object v2, p1

    goto :goto_4

    :catch_4
    move-exception v0

    .line 234
    :goto_1
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_5

    :catch_5
    move-exception v0

    :goto_2
    move-object p1, v0

    goto :goto_5

    :catch_6
    move-exception v0

    .line 228
    :goto_3
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Ljava/io/IOException;

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Ljava/io/IOException;

    goto :goto_5

    :cond_4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_5

    :catch_7
    move-exception v0

    .line 226
    :goto_4
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/common/QCloudClientException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Ljava/io/IOException;

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/common/QCloudClientException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Ljava/io/IOException;

    goto :goto_5

    :cond_5
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    :goto_5
    if-eqz v1, :cond_7

    .line 238
    invoke-static {p1}, Lcom/tencent/qcloud/core/http/HttpUtil;->isNetworkTimeoutError(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 239
    invoke-virtual {v1, p2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;->reportTimeOut(Lokhttp3/Request;)V

    goto :goto_6

    .line 241
    :cond_6
    invoke-virtual {v1, p2, p1}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor$TrafficStrategy;->reportException(Lokhttp3/Request;Ljava/io/IOException;)V

    :cond_7
    :goto_6
    if-eqz v2, :cond_8

    .line 245
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    if-eqz p2, :cond_8

    .line 246
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 248
    :cond_8
    throw p1

    .line 196
    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "CANCELED"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
