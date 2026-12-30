.class public Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;
.super Ljava/lang/Object;
.source "QCloudRetryInterceptor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;
    }
.end annotation


# static fields
.field private static final MIN_CLOCK_SKEWED_OFFSET:I = 0x258

.field private static volatile hostReliables:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private additionComputer:Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

.field qCloudTrafficControlInterceptor:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;

.field private retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lcom/tencent/qcloud/core/task/RetryStrategy;Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;)V
    .locals 1

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->additionComputer:Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

    .line 133
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    .line 134
    iput-object p2, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->qCloudTrafficControlInterceptor:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;

    return-void
.end method

.method private buildNewRangeRequest(Lokhttp3/Request;JLcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Request;
    .locals 11

    .line 623
    const-string v0, "Authorization"

    .line 625
    const-string v1, "Range"

    invoke-virtual {p1, v1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 626
    const-string v3, ""

    const-wide/16 v4, -0x1

    if-eqz v2, :cond_2

    .line 627
    const-string v6, "bytes="

    invoke-virtual {v2, v6, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 628
    const-string v6, "-"

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 629
    array-length v6, v2

    const-string v7, "QCloudHttp"

    if-lez v6, :cond_0

    const/4 v6, 0x0

    .line 631
    :try_start_0
    aget-object v6, v2, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v6

    .line 633
    invoke-virtual {v6}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v6}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    move-wide v8, v4

    .line 636
    :goto_0
    array-length v6, v2

    const/4 v10, 0x1

    if-le v6, v10, :cond_1

    .line 638
    :try_start_1
    aget-object v2, v2, v10

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 640
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    move-wide v6, v4

    goto :goto_1

    :cond_2
    move-wide v6, v4

    move-wide v8, v6

    :goto_1
    cmp-long v2, v8, v4

    if-eqz v2, :cond_3

    add-long/2addr p2, v8

    .line 649
    :cond_3
    invoke-virtual {p1}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v2

    .line 650
    invoke-virtual {p1}, Lokhttp3/Request;->headers()Lokhttp3/Headers;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Headers;->newBuilder()Lokhttp3/Headers$Builder;

    move-result-object p1

    .line 651
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    cmp-long p3, v6, v4

    if-nez p3, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    :goto_2
    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "bytes=%s-%s"

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 653
    :try_start_2
    invoke-virtual {p4, p2}, Lcom/tencent/qcloud/core/http/HttpTask;->newRangeSignRequest(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object p3

    .line 654
    invoke-virtual {p1, v1, p2}, Lokhttp3/Headers$Builder;->set(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 655
    invoke-virtual {p3, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lokhttp3/Headers$Builder;->set(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 658
    :catch_2
    invoke-virtual {p1}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object p1

    invoke-virtual {v2, p1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    .line 659
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method private checkDomainSwitchCondition(Lcom/tencent/qcloud/core/http/HttpTask;Lokhttp3/Request;Lokhttp3/Response;ILjava/io/IOException;)Z
    .locals 1

    const/4 p4, 0x0

    if-eqz p1, :cond_4

    .line 552
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isDomainSwitch()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isSelfSigner()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 556
    :cond_0
    invoke-virtual {p2}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/qcloud/core/util/DomainSwitchUtils;->isMyqcloudUrl(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    return p4

    :cond_1
    if-eqz p5, :cond_2

    .line 560
    invoke-virtual {p5}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p5}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz p1, :cond_2

    .line 561
    invoke-virtual {p5}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getRequestId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    return p4

    :cond_2
    const/4 p1, 0x1

    if-nez p3, :cond_3

    return p1

    .line 572
    :cond_3
    const-string p2, "x-cos-request-id"

    invoke-virtual {p3, p2}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "x-ci-request-id"

    invoke-virtual {p3, p2}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    move p4, p1

    :cond_4
    :goto_0
    return p4
.end method

.method private decreaseHostAccess(Ljava/lang/String;)V
    .locals 3

    .line 460
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;

    if-eqz v0, :cond_0

    .line 462
    invoke-static {v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->access$200(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V

    goto :goto_0

    .line 464
    :cond_0
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    new-instance v1, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;-><init>(Ljava/lang/String;Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$1;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private executeTaskOnce(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 367
    const-string v0, "QCloudHttp"

    :try_start_0
    invoke-virtual {p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 371
    invoke-virtual {p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isResponseFilePathConverter()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 372
    invoke-virtual {p3}, Lcom/tencent/qcloud/core/http/HttpTask;->getTransferBodySize()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 374
    invoke-direct {p0, p2, v1, v2, p3}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->buildNewRangeRequest(Lokhttp3/Request;JLcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Request;

    move-result-object p2

    .line 377
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->processSingleRequest(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1

    .line 368
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p3, "CANCELED"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Lcom/tencent/qcloud/core/common/DomainSwitchException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 398
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 399
    throw p1

    :catch_1
    move-exception p1

    .line 384
    invoke-virtual {p1}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_2

    invoke-virtual {p1}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p3

    const-string v1, "HTTP 204 had non-zero Content-Length: "

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 386
    new-instance p3, Lokhttp3/Response$Builder;

    invoke-direct {p3}, Lokhttp3/Response$Builder;-><init>()V

    .line 387
    invoke-virtual {p3, p2}, Lokhttp3/Response$Builder;->request(Lokhttp3/Request;)Lokhttp3/Response$Builder;

    move-result-object p2

    .line 388
    invoke-virtual {p1}, Ljava/net/ProtocolException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lokhttp3/Response$Builder;->message(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object p1

    const/16 p2, 0xcc

    .line 389
    invoke-virtual {p1, p2}, Lokhttp3/Response$Builder;->code(I)Lokhttp3/Response$Builder;

    move-result-object p1

    sget-object p2, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    .line 390
    invoke-virtual {p1, p2}, Lokhttp3/Response$Builder;->protocol(Lokhttp3/Protocol;)Lokhttp3/Response$Builder;

    move-result-object p1

    .line 391
    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p1

    return-object p1

    .line 393
    :cond_2
    invoke-virtual {p1}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 394
    throw p1

    :catch_2
    move-exception p1

    .line 381
    throw p1
.end method

.method private getHostReliable(Ljava/lang/String;)I
    .locals 1

    .line 471
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;

    if-eqz p1, :cond_0

    .line 473
    invoke-static {p1}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->access$300(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x2

    return p1
.end method

.method private increaseHostReliable(Ljava/lang/String;)V
    .locals 3

    .line 448
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;

    if-eqz v0, :cond_0

    .line 451
    invoke-static {v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->access$000(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V

    goto :goto_0

    .line 453
    :cond_0
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    new-instance v1, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;-><init>(Ljava/lang/String;Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$1;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private isCopyObjectRetryableError(Ljava/lang/String;)Z
    .locals 2

    .line 583
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 586
    :cond_0
    const-string v0, "InternalError"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "SlowDown"

    .line 587
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ServiceUnavailable"

    .line 588
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private isRecoverable(Ljava/io/IOException;Lokhttp3/Request;)Z
    .locals 3

    .line 524
    instance-of v0, p1, Ljava/net/ProtocolException;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 529
    :cond_0
    instance-of v0, p1, Ljava/io/InterruptedIOException;

    if-eqz v0, :cond_1

    .line 530
    instance-of p1, p1, Ljava/net/SocketTimeoutException;

    return p1

    .line 533
    :cond_1
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 534
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    .line 535
    const-string v0, "x-cos-copy-source"

    invoke-virtual {p2, v0}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 536
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->isCopyObjectRetryableError(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 538
    :cond_2
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getStatusCode()I

    move-result p2

    const/16 v0, 0x1f4

    if-lt p2, v0, :cond_3

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getStatusCode()I

    move-result p1

    const/16 p2, 0x258

    if-ge p1, p2, :cond_3

    move v1, v2

    :cond_3
    return v1

    :cond_4
    return v2
.end method

.method private isUserCancelled(Ljava/io/IOException;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 404
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 405
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "canceled"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "<"

    .line 600
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 604
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ">([^<]*)</"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 605
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 606
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 607
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 610
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "QCloudHttp"

    const-string v0, "parseXmlTag failed for tag %s: %s"

    invoke-static {p2, v0, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-object v2
.end method

.method public static resetHostReliable(Ljava/lang/String;)V
    .locals 1

    .line 480
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;

    if-eqz p0, :cond_0

    .line 482
    invoke-static {p0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->access$400(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V

    :cond_0
    return-void
.end method

.method private shouldRetry(Lokhttp3/Request;Lokhttp3/Response;IIJLjava/io/IOException;I)Z
    .locals 6

    .line 488
    invoke-direct {p0, p7}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->isUserCancelled(Ljava/io/IOException;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 493
    :cond_0
    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->getHostReliable(Ljava/lang/String;)I

    move-result v0

    .line 494
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->additionComputer:Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

    invoke-virtual {v2, p4, v0}, Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;->getRetryAddition(II)I

    move-result v2

    .line 495
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 496
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, p4, v0, v5}, [Ljava/lang/Object;

    move-result-object p4

    .line 495
    const-string v0, "attempts = %d, weight = %d, reliable = %d, addition = %d"

    invoke-static {v3, v0, p4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "QCloudHttp"

    invoke-static {v0, p4}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    iget-object p4, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sub-long/2addr v3, p5

    invoke-virtual {p4, p3, v3, v4, v2}, Lcom/tencent/qcloud/core/task/RetryStrategy;->shouldRetry(IJI)Z

    move-result p3

    if-nez p3, :cond_1

    return v1

    .line 504
    :cond_1
    iget-object p3, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {p3}, Lcom/tencent/qcloud/core/task/RetryStrategy;->getQCloudHttpRetryHandler()Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    move-result-object p3

    .line 505
    invoke-virtual {p3, p1, p2, p7}, Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;->shouldRetry(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/Exception;)Z

    move-result p2

    if-nez p2, :cond_2

    return v1

    :cond_2
    const/4 p2, 0x1

    if-eqz p7, :cond_3

    .line 510
    invoke-direct {p0, p7, p1}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->isRecoverable(Ljava/io/IOException;Lokhttp3/Request;)Z

    move-result p1

    if-eqz p1, :cond_3

    return p2

    :cond_3
    const/16 p1, 0x1f4

    if-lt p8, p1, :cond_4

    const/16 p1, 0x258

    if-ge p8, p1, :cond_4

    move v1, p2

    :cond_4
    return v1
.end method


# virtual methods
.method getClockSkewError(Lokhttp3/Response;I)Ljava/lang/String;
    .locals 4

    .line 413
    const-string v0, "RequestTimeTooSkewed"

    if-eqz p1, :cond_2

    const/16 v1, 0x193

    if-ne p2, v1, :cond_2

    .line 414
    invoke-virtual {p1}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object p2

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "HEAD"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string v1, "RequestIsExpired"

    if-eqz p2, :cond_0

    return-object v1

    .line 415
    :cond_0
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 418
    :try_start_0
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object p1

    const-wide v2, 0x7fffffffffffffffL

    .line 419
    invoke-interface {p1, v2, v3}, Lokio/BufferedSource;->request(J)Z

    .line 420
    invoke-interface {p1}, Lokio/BufferedSource;->buffer()Lokio/Buffer;

    move-result-object p1

    .line 421
    invoke-virtual {p1}, Lokio/Buffer;->clone()Lokio/Buffer;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    .line 422
    const-string p2, "<Code>(RequestTimeTooSkewed|AccessDenied)</Code>"

    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p2

    .line 423
    const-string v2, "<Message>Request has expired</Message>"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 424
    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 425
    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 426
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    .line 427
    invoke-virtual {p2, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    .line 428
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    .line 430
    :cond_1
    const-string v0, "AccessDenied"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    return-object v1

    :catch_0
    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public intercept(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-static {}, Lcom/tencent/qcloud/core/task/TaskManager;->getInstance()Lcom/tencent/qcloud/core/task/TaskManager;

    move-result-object v0

    invoke-virtual {p2}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/task/TaskManager;->get(Ljava/lang/String;)Lcom/tencent/qcloud/core/task/QCloudTask;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/HttpTask;

    .line 139
    invoke-virtual {p0, p1, p2, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->processRequest(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method

.method processRequest(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    .line 143
    const-string v13, "Authorization"

    if-eqz v12, :cond_17

    .line 146
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_17

    .line 151
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    const/4 v9, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p2

    move-object v2, v8

    move v1, v9

    .line 155
    :goto_0
    iget-object v3, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v3, v1}, Lcom/tencent/qcloud/core/task/RetryStrategy;->getNextDelay(I)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_0

    .line 158
    :try_start_0
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v7, 0x1

    if-lez v1, :cond_1

    .line 167
    :try_start_1
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->retrySignRequest()Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object v3

    .line 168
    invoke-virtual {v0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v4

    const-string v5, "x-cos-sdk-retry"

    .line 169
    invoke-static {v7}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 170
    invoke-virtual {v3, v13}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v13, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 171
    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    move-object v6, v0

    .line 176
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v6, v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v5, "QCloudHttp"

    const-string v3, "%s start to execute, attempts is %d, hasSwitchedDomain is %b"

    invoke-static {v5, v3, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 179
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->metrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 181
    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->setRetryCount(I)V

    :cond_2
    add-int/lit8 v16, v1, 0x1

    const/4 v1, -0x1

    if-eqz v2, :cond_3

    .line 188
    :try_start_2
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 189
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 191
    :cond_3
    invoke-direct {v10, v11, v6, v12}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->executeTaskOnce(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;

    move-result-object v2

    .line 192
    invoke-virtual {v2}, Lokhttp3/Response;->code()I

    move-result v0
    :try_end_2
    .catch Lcom/tencent/qcloud/core/common/DomainSwitchException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_2

    move-object v3, v2

    :goto_1
    move-object v4, v8

    goto/16 :goto_3

    :catch_2
    move-exception v0

    .line 212
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v3, "cannot make a new request because the previous response is still open: please call response.close()"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    if-eqz v2, :cond_4

    .line 213
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 214
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 218
    :cond_4
    :try_start_3
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    if-eqz v2, :cond_5

    .line 221
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 222
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 224
    :cond_5
    invoke-direct {v10, v11, v6, v12}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->executeTaskOnce(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;

    move-result-object v0

    .line 225
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v1

    move-object v3, v0

    move v0, v1

    goto :goto_1

    .line 228
    :cond_6
    throw v0

    :catch_4
    move-exception v0

    .line 207
    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    instance-of v3, v3, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz v3, :cond_7

    .line 208
    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getStatusCode()I

    move-result v1

    :cond_7
    move-object v4, v0

    move v0, v1

    goto :goto_2

    :catch_5
    move-exception v0

    .line 196
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v3

    if-eqz v3, :cond_16

    .line 202
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%s 3xx after domain switch, should not happen, attempts is %d"

    invoke-static {v5, v4, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    move v0, v1

    move-object v4, v3

    :goto_2
    move-object v3, v2

    :goto_3
    if-eqz v3, :cond_8

    .line 235
    const-string v1, "Server"

    invoke-virtual {v3, v1}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 236
    const-string v2, "tencent-cos"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 237
    const-string v1, "Date"

    invoke-virtual {v3, v1}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 238
    const-string v2, "serverDate is %s"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v2, v7}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v7, v1

    goto :goto_4

    :cond_8
    move-object v7, v8

    :goto_4
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v17, v3

    move-object v3, v6

    move-object/from16 v18, v4

    move-object/from16 v4, v17

    move-object v11, v5

    move v5, v0

    move-object v12, v6

    move-object/from16 v6, v18

    .line 243
    invoke-direct/range {v1 .. v6}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->checkDomainSwitchCondition(Lcom/tencent/qcloud/core/http/HttpTask;Lokhttp3/Request;Lokhttp3/Response;ILjava/io/IOException;)Z

    move-result v19

    const/16 v1, 0x12c

    if-nez v6, :cond_d

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_d

    if-ge v0, v1, :cond_d

    .line 248
    const-string v1, "x-cos-copy-source"

    invoke-virtual {v12, v1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 249
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 252
    :try_start_4
    invoke-virtual {v1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v1

    const-wide v2, 0x7fffffffffffffffL

    .line 253
    invoke-interface {v1, v2, v3}, Lokio/BufferedSource;->request(J)Z

    .line 254
    invoke-interface {v1}, Lokio/BufferedSource;->buffer()Lokio/Buffer;

    move-result-object v1

    .line 255
    invoke-virtual {v1}, Lokio/Buffer;->clone()Lokio/Buffer;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {v1, v2}, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    .line 258
    const-string v2, "Code"

    invoke-direct {v10, v1, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_b

    .line 259
    invoke-direct {v10, v5}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->isCopyObjectRetryableError(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 261
    const-string v2, "Message"

    invoke-direct {v10, v1, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 262
    const-string v3, "RequestId"

    invoke-direct {v10, v1, v3}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 265
    const-string v3, "%s copy object 2xx but error code is %s, message is %s, requestId is %s, will retry"

    filled-new-array {v12, v5, v2, v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v11, v3, v4}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 268
    new-instance v3, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    move-object v2, v5

    :goto_5
    invoke-direct {v3, v2}, Lcom/tencent/qcloud/core/common/QCloudServiceException;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v3, v0}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setStatusCode(I)V

    .line 270
    invoke-virtual {v3, v5}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setErrorCode(Ljava/lang/String;)Lcom/tencent/qcloud/core/common/QCloudServiceException;

    .line 271
    invoke-virtual {v3, v1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setRequestId(Ljava/lang/String;)V

    .line 272
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_9

    .line 275
    :try_start_5
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V

    .line 278
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->getWeight()I

    move-result v6
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_8

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, v17

    move-object/from16 v18, v4

    move/from16 v4, v16

    move-object/from16 v20, v13

    move-object v13, v5

    move v5, v6

    move-object/from16 v21, v7

    move-wide v6, v14

    move-wide/from16 v22, v14

    move-object v14, v8

    move-object/from16 v8, v18

    move v15, v9

    move v9, v0

    :try_start_6
    invoke-direct/range {v1 .. v9}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->shouldRetry(Lokhttp3/Request;Lokhttp3/Response;IIJLjava/io/IOException;I)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_a

    .line 280
    const-string v0, "%s copy object error retry, attempts is %d, error code is %s"

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v12, v1, v13}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11, v0, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 281
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7

    move-object/from16 v1, v18

    :try_start_7
    invoke-virtual {v0, v15, v1}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    move-object/from16 v13, v17

    goto/16 :goto_a

    :cond_a
    move-object/from16 v1, v18

    .line 285
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->decreaseHostAccess(Ljava/lang/String;)V

    .line 286
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v15, v1}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    .line 287
    throw v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    :catch_6
    move-exception v0

    goto :goto_6

    :catch_7
    move-exception v0

    move-object/from16 v1, v18

    :goto_6
    move-object v4, v1

    goto :goto_7

    :catch_8
    move-exception v0

    move-object v1, v4

    move-object/from16 v21, v7

    move-object v14, v8

    move v15, v9

    goto :goto_7

    :catch_9
    move-exception v0

    move-object/from16 v21, v7

    move-object v14, v8

    move v15, v9

    move-object v4, v6

    .line 292
    :goto_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "parse copy object response failed: %s"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_8

    :cond_b
    move-object/from16 v21, v7

    move-object v14, v8

    move v15, v9

    move-object v4, v6

    :goto_8
    move-object/from16 v8, v21

    if-eqz v8, :cond_c

    .line 298
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    const/16 v1, 0x258

    invoke-static {v8, v0, v1}, Lcom/tencent/qcloud/core/http/HttpConfiguration;->calculateGlobalTimeOffset(Ljava/lang/String;Ljava/util/Date;I)V

    .line 301
    :cond_c
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->increaseHostReliable(Ljava/lang/String;)V

    .line 302
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v14}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    move-object/from16 v13, v17

    goto/16 :goto_d

    :cond_d
    move-object/from16 v20, v13

    move-wide/from16 v22, v14

    const/4 v2, 0x1

    move-object v14, v8

    move v15, v9

    move-object v8, v7

    move-object/from16 v13, v17

    .line 307
    invoke-virtual {v10, v13, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->getClockSkewError(Lokhttp3/Response;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_f

    .line 309
    const-string v0, "%s failed for %s"

    filled-new-array {v12, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11, v0, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v8, :cond_e

    .line 311
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 312
    invoke-static {v8, v0}, Lcom/tencent/qcloud/core/http/HttpConfiguration;->calculateGlobalTimeOffset(Ljava/lang/String;Ljava/util/Date;)J

    move-result-wide v0

    const-wide/16 v4, 0x2

    cmp-long v0, v0, v4

    if-lez v0, :cond_e

    .line 314
    new-instance v4, Ljava/io/IOException;

    new-instance v0, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    const-string v1, "client clock skewed"

    invoke-direct {v0, v1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setErrorCode(Ljava/lang/String;)Lcom/tencent/qcloud/core/common/QCloudServiceException;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    goto/16 :goto_d

    :cond_e
    :goto_9
    move-object v14, v6

    goto/16 :goto_c

    :cond_f
    const/16 v3, 0x190

    if-lt v0, v1, :cond_10

    if-ge v0, v3, :cond_10

    .line 321
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s 3xx ends, attempts is %d, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 323
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->increaseHostReliable(Ljava/lang/String;)V

    .line 324
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v2, v14}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    goto :goto_9

    :cond_10
    if-lt v0, v3, :cond_11

    const/16 v1, 0x1f4

    if-ge v0, v1, :cond_11

    .line 330
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s 4xx ends without retry, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_9

    .line 336
    :cond_11
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->getWeight()I

    move-result v5

    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v13

    move/from16 v4, v16

    move-object v9, v6

    move-wide/from16 v6, v22

    move-object v8, v9

    move-object v14, v9

    move v9, v0

    invoke-direct/range {v1 .. v9}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->shouldRetry(Lokhttp3/Request;Lokhttp3/Response;IIJLjava/io/IOException;I)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_12

    .line 338
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v1

    if-nez v1, :cond_12

    .line 341
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v1, v14, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 340
    const-string v1, "%s 5xx/error retry with original domain, attempts is %d, error is %s, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 342
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v15, v14}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    :goto_a
    move-object/from16 v11, p1

    move-object v0, v12

    move-object v2, v13

    move v9, v15

    move/from16 v1, v16

    move-object/from16 v13, v20

    move-wide/from16 v14, v22

    const/4 v8, 0x0

    move-object/from16 v12, p3

    goto/16 :goto_0

    :cond_12
    if-eqz v19, :cond_14

    .line 346
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_b

    .line 347
    :cond_13
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s last retry (attempt %d) with domain switch"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 348
    new-instance v0, Lcom/tencent/qcloud/core/common/DomainSwitchException;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/common/DomainSwitchException;-><init>()V

    throw v0

    .line 351
    :cond_14
    :goto_b
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s ends after %d attempts, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_c
    move-object v4, v14

    :goto_d
    if-nez v4, :cond_15

    return-object v13

    .line 358
    :cond_15
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->decreaseHostAccess(Ljava/lang/String;)V

    .line 359
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v15, v4}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    .line 360
    throw v4

    :cond_16
    move-object v11, v5

    move-object v12, v6

    .line 198
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v12, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s 3xx from RedirectInterceptor, switch domain, attempts is %d"

    invoke-static {v11, v2, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    throw v0

    .line 147
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v1, "CANCELED"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method processSingleRequest(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->qCloudTrafficControlInterceptor:Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudTrafficControlInterceptor;->intercept(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method
