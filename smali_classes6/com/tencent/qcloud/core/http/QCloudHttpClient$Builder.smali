.class public final Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
.super Ljava/lang/Object;
.source "QCloudHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/qcloud/core/http/QCloudHttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field clientCertificateBytes:[B

.field clientCertificatePassword:[C

.field connectionTimeout:I

.field customSSLContext:Ljavax/net/ssl/SSLContext;

.field customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

.field dnsCache:Z

.field mBuilder:Lokhttp3/OkHttpClient$Builder;

.field networkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

.field prefetchHost:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

.field redirectEnable:Z

.field retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

.field socketTimeout:I

.field verifySSLEnable:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 360
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3a98

    .line 343
    iput v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->connectionTimeout:I

    const/16 v0, 0x7530

    .line 344
    iput v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->socketTimeout:I

    .line 349
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->prefetchHost:Ljava/util/List;

    const/4 v0, 0x0

    .line 350
    iput-boolean v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->dnsCache:Z

    const/4 v1, 0x1

    .line 351
    iput-boolean v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->verifySSLEnable:Z

    .line 352
    iput-boolean v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->redirectEnable:Z

    return-void
.end method


# virtual methods
.method public addPrefetchHost(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->prefetchHost:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/tencent/qcloud/core/http/QCloudHttpClient;
    .locals 2

    .line 443
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    if-nez v0, :cond_0

    .line 444
    sget-object v0, Lcom/tencent/qcloud/core/task/RetryStrategy;->DEFAULT:Lcom/tencent/qcloud/core/task/RetryStrategy;

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    .line 446
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    if-eqz v0, :cond_1

    .line 447
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    invoke-virtual {v1, v0}, Lcom/tencent/qcloud/core/task/RetryStrategy;->setRetryHandler(Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;)V

    .line 449
    :cond_1
    sget-object v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okHttpClientBuilderLock:Ljava/lang/Object;

    monitor-enter v0

    .line 450
    :try_start_0
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    if-nez v1, :cond_3

    .line 452
    invoke-static {}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->access$500()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    if-nez v1, :cond_2

    .line 453
    new-instance v1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    invoke-static {v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->access$502(Lokhttp3/OkHttpClient$Builder;)Lokhttp3/OkHttpClient$Builder;

    .line 455
    :cond_2
    invoke-static {}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->access$500()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    .line 457
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 458
    new-instance v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;-><init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Lcom/tencent/qcloud/core/http/QCloudHttpClient$1;)V

    return-object v0

    :catchall_0
    move-exception v1

    .line 457
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public dnsCache(Z)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 405
    iput-boolean p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->dnsCache:Z

    return-object p0
.end method

.method public setClientCertificate([B[C)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->clientCertificateBytes:[B

    .line 421
    iput-object p2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->clientCertificatePassword:[C

    return-object p0
.end method

.method public setConnectionTimeout(I)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 1

    const/16 v0, 0xbb8

    if-lt p1, v0, :cond_0

    .line 367
    iput p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->connectionTimeout:I

    return-object p0

    .line 365
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "connection timeout must be larger than 3 seconds."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCustomSSLContext(Ljavax/net/ssl/SSLContext;Ljavax/net/ssl/X509TrustManager;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 432
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->customSSLContext:Ljavax/net/ssl/SSLContext;

    .line 433
    iput-object p2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    return-object p0
.end method

.method public setInheritBuilder(Lokhttp3/OkHttpClient$Builder;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 390
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    return-object p0
.end method

.method public setNetworkClient(Lcom/tencent/qcloud/core/http/NetworkClient;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 395
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->networkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-object p0
.end method

.method public setQCloudHttpRetryHandler(Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 385
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    return-object p0
.end method

.method public setRedirectEnable(Z)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 438
    iput-boolean p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->redirectEnable:Z

    return-object p0
.end method

.method public setRetryStrategy(Lcom/tencent/qcloud/core/task/RetryStrategy;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 380
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    return-object p0
.end method

.method public setSocketTimeout(I)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 1

    const/16 v0, 0xbb8

    if-lt p1, v0, :cond_0

    .line 375
    iput p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->socketTimeout:I

    return-object p0

    .line 373
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "socket timeout must be larger than 3 seconds."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setVerifySSLEnable(Z)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    .locals 0

    .line 410
    iput-boolean p1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->verifySSLEnable:Z

    return-object p0
.end method
