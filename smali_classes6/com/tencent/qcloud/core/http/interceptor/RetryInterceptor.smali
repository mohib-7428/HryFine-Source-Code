.class public Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;
.super Ljava/lang/Object;
.source "RetryInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;
    }
.end annotation


# static fields
.field private static final MIN_CLOCK_SKEWED_OFFSET:I = 0x258

.field private static volatile hostReliables:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private additionComputer:Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

.field private retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lcom/tencent/qcloud/core/task/RetryStrategy;)V
    .locals 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->additionComputer:Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

    .line 131
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    return-void
.end method

.method private buildNewRangeRequest(Lokhttp3/Request;JLcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Request;
    .locals 11

    .line 624
    const-string v0, "Authorization"

    .line 626
    const-string v1, "Range"

    invoke-virtual {p1, v1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 627
    const-string v3, ""

    const-wide/16 v4, -0x1

    if-eqz v2, :cond_2

    .line 628
    const-string v6, "bytes="

    invoke-virtual {v2, v6, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 629
    const-string v6, "-"

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 630
    array-length v6, v2

    const-string v7, "QCloudHttp"

    if-lez v6, :cond_0

    const/4 v6, 0x0

    .line 632
    :try_start_0
    aget-object v6, v2, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v6

    .line 634
    invoke-virtual {v6}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v6}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    move-wide v8, v4

    .line 637
    :goto_0
    array-length v6, v2

    const/4 v10, 0x1

    if-le v6, v10, :cond_1

    .line 639
    :try_start_1
    aget-object v2, v2, v10

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 641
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

    .line 650
    :cond_3
    invoke-virtual {p1}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v2

    .line 651
    invoke-virtual {p1}, Lokhttp3/Request;->headers()Lokhttp3/Headers;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Headers;->newBuilder()Lokhttp3/Headers$Builder;

    move-result-object p1

    .line 652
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

    .line 654
    :try_start_2
    invoke-virtual {p4, p2}, Lcom/tencent/qcloud/core/http/HttpTask;->newRangeSignRequest(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object p3

    .line 655
    invoke-virtual {p1, v1, p2}, Lokhttp3/Headers$Builder;->set(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 656
    invoke-virtual {p3, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lokhttp3/Headers$Builder;->set(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 659
    :catch_2
    invoke-virtual {p1}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object p1

    invoke-virtual {v2, p1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    .line 660
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method private checkDomainSwitchCondition(Lcom/tencent/qcloud/core/http/HttpTask;Lokhttp3/Request;Lokhttp3/Response;ILjava/io/IOException;)Z
    .locals 1

    const/4 p4, 0x0

    if-eqz p1, :cond_4

    .line 524
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isDomainSwitch()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->isSelfSigner()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 528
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

    .line 532
    invoke-virtual {p5}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p5}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz p1, :cond_2

    .line 533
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

    .line 544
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

    .line 466
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;

    if-eqz v0, :cond_0

    .line 468
    invoke-static {v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;->access$200(Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;)V

    goto :goto_0

    .line 470
    :cond_0
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    new-instance v1, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;-><init>(Ljava/lang/String;Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$1;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private executeTaskOnce(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 373
    const-string v0, "QCloudHttp"

    :try_start_0
    invoke-virtual {p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 377
    invoke-virtual {p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isResponseFilePathConverter()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 378
    invoke-virtual {p3}, Lcom/tencent/qcloud/core/http/HttpTask;->getTransferBodySize()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 380
    invoke-direct {p0, p2, v1, v2, p3}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->buildNewRangeRequest(Lokhttp3/Request;JLcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Request;

    move-result-object p2

    .line 383
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->processSingleRequest(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1

    .line 374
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

    .line 404
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 405
    throw p1

    :catch_1
    move-exception p1

    .line 390
    invoke-virtual {p1}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_2

    invoke-virtual {p1}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p3

    const-string v1, "HTTP 204 had non-zero Content-Length: "

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 392
    new-instance p3, Lokhttp3/Response$Builder;

    invoke-direct {p3}, Lokhttp3/Response$Builder;-><init>()V

    .line 393
    invoke-virtual {p3, p2}, Lokhttp3/Response$Builder;->request(Lokhttp3/Request;)Lokhttp3/Response$Builder;

    move-result-object p2

    .line 394
    invoke-virtual {p1}, Ljava/net/ProtocolException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lokhttp3/Response$Builder;->message(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object p1

    const/16 p2, 0xcc

    .line 395
    invoke-virtual {p1, p2}, Lokhttp3/Response$Builder;->code(I)Lokhttp3/Response$Builder;

    move-result-object p1

    sget-object p2, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    .line 396
    invoke-virtual {p1, p2}, Lokhttp3/Response$Builder;->protocol(Lokhttp3/Protocol;)Lokhttp3/Response$Builder;

    move-result-object p1

    .line 397
    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p1

    return-object p1

    .line 399
    :cond_2
    invoke-virtual {p1}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 400
    throw p1

    :catch_2
    move-exception p1

    .line 387
    throw p1
.end method

.method private getHostReliable(Ljava/lang/String;)I
    .locals 1

    .line 477
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;

    if-eqz p1, :cond_0

    .line 479
    invoke-static {p1}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;->access$300(Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x2

    return p1
.end method

.method private increaseHostReliable(Ljava/lang/String;)V
    .locals 3

    .line 454
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;

    if-eqz v0, :cond_0

    .line 457
    invoke-static {v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;->access$000(Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;)V

    goto :goto_0

    .line 459
    :cond_0
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    new-instance v1, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;-><init>(Ljava/lang/String;Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$1;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private isCopyObjectRetryableError(Ljava/lang/String;)Z
    .locals 2

    .line 584
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 587
    :cond_0
    const-string v0, "InternalError"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "SlowDown"

    .line 588
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ServiceUnavailable"

    .line 589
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

    .line 553
    instance-of v0, p1, Ljava/net/ProtocolException;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 558
    :cond_0
    instance-of v0, p1, Ljava/io/InterruptedIOException;

    if-eqz v0, :cond_1

    .line 559
    instance-of p1, p1, Ljava/net/SocketTimeoutException;

    return p1

    .line 562
    :cond_1
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 563
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    .line 564
    const-string v0, "x-cos-copy-source"

    invoke-virtual {p2, v0}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 565
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->isCopyObjectRetryableError(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 567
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

    .line 410
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 411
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

    .line 601
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 605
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

    .line 606
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 607
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 608
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 611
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

    .line 486
    sget-object v0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->hostReliables:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;

    if-eqz p0, :cond_0

    .line 488
    invoke-static {p0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;->access$400(Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor$HostReliable;)V

    :cond_0
    return-void
.end method

.method private shouldRetry(Lokhttp3/Request;Lokhttp3/Response;IIJLjava/io/IOException;I)Z
    .locals 6

    .line 493
    invoke-direct {p0, p7}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->isUserCancelled(Ljava/io/IOException;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 497
    :cond_0
    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->getHostReliable(Ljava/lang/String;)I

    move-result v0

    .line 498
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->additionComputer:Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;

    invoke-virtual {v2, p4, v0}, Lcom/tencent/qcloud/core/task/RetryStrategy$WeightAndReliableAddition;->getRetryAddition(II)I

    move-result v2

    .line 499
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 500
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

    .line 499
    const-string v0, "attempts = %d, weight = %d, reliable = %d, addition = %d"

    invoke-static {v3, v0, p4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "QCloudHttp"

    invoke-static {v0, p4}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    iget-object p4, p0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sub-long/2addr v3, p5

    invoke-virtual {p4, p3, v3, v4, v2}, Lcom/tencent/qcloud/core/task/RetryStrategy;->shouldRetry(IJI)Z

    move-result p3

    if-nez p3, :cond_1

    return v1

    .line 506
    :cond_1
    iget-object p3, p0, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {p3}, Lcom/tencent/qcloud/core/task/RetryStrategy;->getQCloudHttpRetryHandler()Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    move-result-object p3

    .line 507
    invoke-virtual {p3, p1, p2, p7}, Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;->shouldRetry(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/Exception;)Z

    move-result p2

    if-nez p2, :cond_2

    return v1

    :cond_2
    const/4 p2, 0x1

    if-eqz p7, :cond_3

    .line 511
    invoke-direct {p0, p7, p1}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->isRecoverable(Ljava/io/IOException;Lokhttp3/Request;)Z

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

    .line 419
    const-string v0, "RequestTimeTooSkewed"

    if-eqz p1, :cond_2

    const/16 v1, 0x193

    if-ne p2, v1, :cond_2

    .line 420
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

    .line 421
    :cond_0
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 424
    :try_start_0
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object p1

    const-wide v2, 0x7fffffffffffffffL

    .line 425
    invoke-interface {p1, v2, v3}, Lokio/BufferedSource;->request(J)Z

    .line 426
    invoke-interface {p1}, Lokio/BufferedSource;->buffer()Lokio/Buffer;

    move-result-object p1

    .line 427
    invoke-virtual {p1}, Lokio/Buffer;->clone()Lokio/Buffer;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    .line 428
    const-string p2, "<Code>(RequestTimeTooSkewed|AccessDenied)</Code>"

    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p2

    .line 429
    const-string v2, "<Message>Request has expired</Message>"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 430
    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 431
    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 432
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    .line 433
    invoke-virtual {p2, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    .line 434
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    .line 436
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

.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    .line 137
    invoke-static {}, Lcom/tencent/qcloud/core/task/TaskManager;->getInstance()Lcom/tencent/qcloud/core/task/TaskManager;

    move-result-object v1

    invoke-virtual {v0}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/tencent/qcloud/core/task/TaskManager;->get(Ljava/lang/String;)Lcom/tencent/qcloud/core/task/QCloudTask;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/http/HttpTask;

    .line 138
    invoke-virtual {p0, p1, v0, v1}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->processRequest(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method

.method processRequest(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    .line 142
    const-string v13, "Authorization"

    if-eqz v12, :cond_1a

    .line 145
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 150
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    const/4 v9, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p2

    move-object v2, v8

    move v1, v9

    .line 154
    :goto_0
    iget-object v3, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v3, v1}, Lcom/tencent/qcloud/core/task/RetryStrategy;->getNextDelay(I)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_0

    .line 157
    :try_start_0
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v7, 0x1

    if-lez v1, :cond_1

    .line 166
    :try_start_1
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->retrySignRequest()Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object v3

    .line 167
    invoke-virtual {v0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v4

    const-string v5, "x-cos-sdk-retry"

    .line 168
    invoke-static {v7}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 169
    invoke-virtual {v3, v13}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v13, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 170
    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    move-object v6, v0

    .line 175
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

    .line 178
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->metrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 180
    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->setRetryCount(I)V

    :cond_2
    add-int/lit8 v16, v1, 0x1

    const/4 v1, -0x1

    if-eqz v2, :cond_3

    .line 187
    :try_start_2
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 188
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 190
    :cond_3
    invoke-direct {v10, v11, v6, v12}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->executeTaskOnce(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;

    move-result-object v2

    .line 191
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

    .line 211
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v3, "cannot make a new request because the previous response is still open: please call response.close()"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    if-eqz v2, :cond_4

    .line 212
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 213
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 217
    :cond_4
    :try_start_3
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    if-eqz v2, :cond_5

    .line 220
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 221
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 223
    :cond_5
    invoke-direct {v10, v11, v6, v12}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->executeTaskOnce(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;Lcom/tencent/qcloud/core/http/HttpTask;)Lokhttp3/Response;

    move-result-object v0

    .line 224
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v1

    move-object v3, v0

    move v0, v1

    goto :goto_1

    .line 227
    :cond_6
    throw v0

    :catch_4
    move-exception v0

    .line 206
    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    instance-of v3, v3, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz v3, :cond_7

    .line 207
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

    .line 195
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 201
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%s 3xx after domain switch, should not happen, attempts is %d"

    invoke-static {v5, v4, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    move v0, v1

    move-object v4, v3

    :goto_2
    move-object v3, v2

    :goto_3
    if-eqz v3, :cond_8

    .line 234
    const-string v1, "Server"

    invoke-virtual {v3, v1}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 235
    const-string v2, "tencent-cos"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 236
    const-string v1, "Date"

    invoke-virtual {v3, v1}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 237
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

    .line 242
    invoke-direct/range {v1 .. v6}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->checkDomainSwitchCondition(Lcom/tencent/qcloud/core/http/HttpTask;Lokhttp3/Request;Lokhttp3/Response;ILjava/io/IOException;)Z

    move-result v19

    const/16 v1, 0x12c

    move-object/from16 v5, v18

    if-nez v5, :cond_d

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_d

    if-ge v0, v1, :cond_d

    .line 247
    const-string v1, "x-cos-copy-source"

    invoke-virtual {v12, v1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 248
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 251
    :try_start_4
    invoke-virtual {v1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v1

    const-wide v2, 0x7fffffffffffffffL

    .line 252
    invoke-interface {v1, v2, v3}, Lokio/BufferedSource;->request(J)Z

    .line 253
    invoke-interface {v1}, Lokio/BufferedSource;->buffer()Lokio/Buffer;

    move-result-object v1

    .line 254
    invoke-virtual {v1}, Lokio/Buffer;->clone()Lokio/Buffer;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {v1, v2}, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    .line 257
    const-string v2, "Code"

    invoke-direct {v10, v1, v2}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 258
    invoke-direct {v10, v4}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->isCopyObjectRetryableError(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 260
    const-string v2, "Message"

    invoke-direct {v10, v1, v2}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 261
    const-string v3, "RequestId"

    invoke-direct {v10, v1, v3}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->parseXmlTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 264
    const-string v3, "%s copy object 2xx but error code is %s, message is %s, requestId is %s, will retry"

    filled-new-array {v12, v4, v2, v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v11, v3, v6}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 267
    new-instance v3, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    move-object v2, v4

    :goto_5
    invoke-direct {v3, v2}, Lcom/tencent/qcloud/core/common/QCloudServiceException;-><init>(Ljava/lang/String;)V

    .line 268
    invoke-virtual {v3, v0}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setStatusCode(I)V

    .line 269
    invoke-virtual {v3, v4}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setErrorCode(Ljava/lang/String;)Lcom/tencent/qcloud/core/common/QCloudServiceException;

    .line 270
    invoke-virtual {v3, v1}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setRequestId(Ljava/lang/String;)V

    .line 271
    new-instance v6, Ljava/io/IOException;

    invoke-direct {v6, v3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_9

    .line 274
    :try_start_5
    invoke-virtual/range {v17 .. v17}, Lokhttp3/Response;->close()V

    .line 277
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->getWeight()I

    move-result v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_8

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, v17

    move-object/from16 v20, v13

    move-object v13, v4

    move/from16 v4, v16

    move-object/from16 p2, v6

    move-object/from16 v21, v7

    move-wide v6, v14

    move-wide/from16 v22, v14

    move-object v14, v8

    move-object/from16 v8, p2

    move v15, v9

    move v9, v0

    :try_start_6
    invoke-direct/range {v1 .. v9}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->shouldRetry(Lokhttp3/Request;Lokhttp3/Response;IIJLjava/io/IOException;I)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_a

    .line 279
    const-string v0, "%s copy object error retry, attempts is %d, error code is %s"

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v12, v1, v13}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11, v0, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 280
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7

    move-object/from16 v1, p2

    :try_start_7
    invoke-virtual {v0, v15, v1}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    move-object/from16 v13, v17

    goto/16 :goto_a

    :cond_a
    move-object/from16 v1, p2

    .line 284
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->decreaseHostAccess(Ljava/lang/String;)V

    .line 285
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v15, v1}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    .line 286
    throw v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    :catch_6
    move-exception v0

    goto :goto_6

    :catch_7
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_6

    :catch_8
    move-exception v0

    move-object v1, v6

    move-object/from16 v21, v7

    move-object v14, v8

    move v15, v9

    :goto_6
    move-object v4, v1

    goto :goto_7

    :catch_9
    move-exception v0

    move-object/from16 v21, v7

    move-object v14, v8

    move v15, v9

    move-object v4, v5

    .line 291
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

    move-object v4, v5

    :goto_8
    move-object/from16 v8, v21

    if-eqz v8, :cond_c

    .line 297
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    const/16 v2, 0x258

    invoke-static {v8, v0, v2}, Lcom/tencent/qcloud/core/http/HttpConfiguration;->calculateGlobalTimeOffset(Ljava/lang/String;Ljava/util/Date;I)V

    .line 300
    :cond_c
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->increaseHostReliable(Ljava/lang/String;)V

    .line 301
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v14}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    move-object/from16 v13, v17

    goto/16 :goto_d

    :cond_d
    move-object/from16 v20, v13

    move-wide/from16 v22, v14

    const/16 v2, 0x258

    const/4 v3, 0x1

    move-object v14, v8

    move v15, v9

    move-object v8, v7

    move-object/from16 v13, v17

    .line 306
    invoke-virtual {v10, v13, v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->getClockSkewError(Lokhttp3/Response;I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_f

    .line 308
    const-string v0, "%s failed for %s"

    filled-new-array {v12, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11, v0, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v8, :cond_e

    .line 310
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 311
    invoke-static {v8, v0}, Lcom/tencent/qcloud/core/http/HttpConfiguration;->calculateGlobalTimeOffset(Ljava/lang/String;Ljava/util/Date;)J

    move-result-wide v0

    const-wide/16 v2, 0x2

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    .line 313
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    const-string v2, "client clock skewed"

    invoke-direct {v1, v2}, Lcom/tencent/qcloud/core/common/QCloudServiceException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/tencent/qcloud/core/common/QCloudServiceException;->setErrorCode(Ljava/lang/String;)Lcom/tencent/qcloud/core/common/QCloudServiceException;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    move-object v4, v0

    goto/16 :goto_d

    :cond_e
    :goto_9
    move-object v14, v5

    goto/16 :goto_c

    :cond_f
    const/16 v4, 0x190

    if-lt v0, v1, :cond_10

    if-ge v0, v4, :cond_10

    .line 320
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s 3xx ends, attempts is %d, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 322
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->increaseHostReliable(Ljava/lang/String;)V

    .line 323
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v3, v14}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    goto :goto_9

    :cond_10
    const/16 v1, 0x1f4

    if-lt v0, v4, :cond_11

    if-ge v0, v1, :cond_11

    .line 329
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s 4xx ends without retry, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_9

    :cond_11
    if-lt v0, v1, :cond_12

    if-lt v0, v2, :cond_13

    :cond_12
    if-eqz v5, :cond_17

    .line 337
    :cond_13
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->getWeight()I

    move-result v6

    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v13

    move/from16 v4, v16

    move-object v9, v5

    move v5, v6

    move-wide/from16 v6, v22

    move-object v8, v9

    move-object v14, v9

    move v9, v0

    invoke-direct/range {v1 .. v9}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->shouldRetry(Lokhttp3/Request;Lokhttp3/Response;IIJLjava/io/IOException;I)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_14

    .line 339
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v1

    if-nez v1, :cond_14

    .line 342
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v1, v14, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 341
    const-string v1, "%s 5xx/error retry with original domain, attempts is %d, error is %s, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 343
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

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

    :cond_14
    if-eqz v19, :cond_16

    .line 347
    invoke-virtual/range {p3 .. p3}, Lcom/tencent/qcloud/core/http/HttpTask;->hasSwitchedDomain()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_b

    .line 348
    :cond_15
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s last retry with domain switch, attempts is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 349
    new-instance v0, Lcom/tencent/qcloud/core/common/DomainSwitchException;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/common/DomainSwitchException;-><init>()V

    throw v0

    .line 352
    :cond_16
    :goto_b
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s ends after retries, attempts is %d, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c

    :cond_17
    move-object v14, v5

    .line 359
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s ends, code is %d"

    invoke-static {v11, v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_c
    move-object v4, v14

    :goto_d
    if-nez v4, :cond_18

    return-object v13

    .line 364
    :cond_18
    invoke-virtual {v12}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->decreaseHostAccess(Ljava/lang/String;)V

    .line 365
    iget-object v0, v10, Lcom/tencent/qcloud/core/http/interceptor/RetryInterceptor;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v0, v15, v4}, Lcom/tencent/qcloud/core/task/RetryStrategy;->onTaskEnd(ZLjava/lang/Exception;)V

    .line 366
    throw v4

    :cond_19
    move-object v11, v5

    move-object v12, v6

    .line 197
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v12, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s 3xx from RedirectInterceptor, switch domain, attempts is %d"

    invoke-static {v11, v2, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 198
    throw v0

    .line 146
    :cond_1a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "CANCELED"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method processSingleRequest(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;)Lokhttp3/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 415
    invoke-interface {p1, p2}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method
