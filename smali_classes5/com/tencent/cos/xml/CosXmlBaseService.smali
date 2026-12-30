.class public Lcom/tencent/cos/xml/CosXmlBaseService;
.super Ljava/lang/Object;
.source "CosXmlBaseService.java"

# interfaces
.implements Lcom/tencent/cos/xml/BaseCosXml;


# static fields
.field public static BRIDGE:Ljava/lang/String; = null

.field public static IS_CLOSE_REPORT:Z = false

.field private static final TAG:Ljava/lang/String; = "CosXmlBaseService"

.field public static appCachePath:Ljava/lang/String;


# instance fields
.field protected volatile client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

.field protected config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

.field protected credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

.field protected requestDomain:Ljava/lang/String;

.field protected selfSigner:Lcom/tencent/qcloud/core/auth/QCloudSelfSigner;

.field protected signerType:Ljava/lang/String;

.field protected tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;)V
    .locals 3

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    const-string v0, "CosXml"

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->tag:Ljava/lang/String;

    .line 115
    const-string v0, "CosXmlSigner"

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->signerType:Ljava/lang/String;

    .line 142
    invoke-static {p1}, Lcom/tencent/qcloud/core/util/ContextHolder;->setContext(Landroid/content/Context;)V

    .line 145
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDebuggable()Z

    move-result v0

    invoke-static {v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->enableLogcat(Z)V

    .line 146
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDebuggable()Z

    move-result v0

    invoke-static {v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->enableLogFile(Z)V

    .line 148
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-boolean v1, Lcom/tencent/cos/xml/CosXmlBaseService;->IS_CLOSE_REPORT:Z

    sget-object v2, Lcom/tencent/cos/xml/CosXmlBaseService;->BRIDGE:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/tencent/cos/xml/CosTrackService;->init(Landroid/content/Context;ZLjava/lang/String;)V

    .line 150
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/tencent/cos/xml/CosXmlBaseService;->appCachePath:Ljava/lang/String;

    .line 152
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getUploadMaxThreadCount()I

    move-result p1

    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getDownloadMaxThreadCount()I

    move-result v0

    invoke-static {p1, v0}, Lcom/tencent/qcloud/core/task/TaskExecutors;->initExecutor(II)V

    .line 154
    invoke-virtual {p0, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;->setNetworkClient(Lcom/tencent/cos/xml/CosXmlServiceConfig;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V
    .locals 0

    .line 131
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;)V

    .line 132
    iput-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;Lcom/tencent/qcloud/core/auth/QCloudSelfSigner;)V
    .locals 0

    .line 185
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;)V

    .line 186
    iput-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->selfSigner:Lcom/tencent/qcloud/core/auth/QCloudSelfSigner;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;Lcom/tencent/qcloud/core/auth/QCloudSigner;)V
    .locals 0

    .line 170
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlServiceConfig;)V

    .line 171
    new-instance p1, Lcom/tencent/qcloud/core/auth/StaticCredentialProvider;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/tencent/qcloud/core/auth/StaticCredentialProvider;-><init>(Lcom/tencent/qcloud/core/auth/QCloudCredentials;)V

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    .line 172
    const-string p1, "UserCosXmlSigner"

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->signerType:Ljava/lang/String;

    .line 173
    invoke-static {p1, p3}, Lcom/tencent/qcloud/core/auth/SignerFactory;->registerSigner(Ljava/lang/String;Lcom/tencent/qcloud/core/auth/QCloudSigner;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/CosXmlBaseService;Lcom/tencent/cos/xml/model/CosXmlRequest;)V
    .locals 0

    .line 100
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->logRequestMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    return-void
.end method

.method private buildHttpTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Z)Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;Z)",
            "Lcom/tencent/qcloud/core/http/HttpTask;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 434
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 435
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 438
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    if-eqz v0, :cond_1

    .line 439
    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->setRegion(Ljava/lang/String;)V

    .line 442
    :cond_1
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    if-nez v0, :cond_2

    .line 443
    new-instance v0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;-><init>()V

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    .line 447
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCustomizeNetworkClient()Lcom/tencent/qcloud/core/http/NetworkClient;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 448
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCustomizeNetworkClient()Lcom/tencent/qcloud/core/http/NetworkClient;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 450
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isEnableQuic()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 451
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object v0

    const-string v1, "com.tencent.qcloud.quic.QuicClientImpl"

    if-nez v0, :cond_6

    .line 452
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v0

    sget-object v2, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->Aggressive:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    if-ne v0, v2, :cond_4

    if-eqz p3, :cond_8

    .line 454
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 458
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v0

    sget-object v2, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->Conservative:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    if-ne v0, v2, :cond_9

    if-eqz p3, :cond_5

    goto :goto_0

    .line 462
    :cond_5
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 466
    :cond_6
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object v0

    sget-object v2, Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;->OKHTTP:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    if-ne v0, v2, :cond_7

    .line 467
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 468
    :cond_7
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object v0

    sget-object v2, Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;->QUIC:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    if-ne v0, v2, :cond_9

    :cond_8
    :goto_0
    move-object v0, v1

    goto :goto_1

    :cond_9
    const/4 v0, 0x0

    goto :goto_1

    .line 473
    :cond_a
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 477
    :goto_1
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->buildHttpRequest(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZLjava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object p2

    .line 481
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p3

    if-eqz p3, :cond_b

    .line 482
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object v1

    invoke-virtual {p3, p2, v1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->resolveRequest(Lcom/tencent/qcloud/core/http/QCloudHttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p2

    goto :goto_2

    .line 484
    :cond_b
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {p3, p2, v1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->resolveRequest(Lcom/tencent/qcloud/core/http/QCloudHttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p2

    .line 487
    :goto_2
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isTransferThreadControl()Z

    move-result p3

    invoke-virtual {p2, p3}, Lcom/tencent/qcloud/core/http/HttpTask;->setTransferThreadControl(Z)V

    .line 488
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getUploadMaxThreadCount()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/tencent/qcloud/core/http/HttpTask;->setUploadMaxThreadCount(I)V

    .line 489
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getDownloadMaxThreadCount()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/tencent/qcloud/core/http/HttpTask;->setDownloadMaxThreadCount(I)V

    .line 490
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDomainSwitch()Z

    move-result p3

    invoke-virtual {p2, p3}, Lcom/tencent/qcloud/core/http/HttpTask;->setDomainSwitch(Z)V

    .line 491
    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/CosXmlRequest;->setTask(Lcom/tencent/qcloud/core/http/HttpTask;)V

    return-object p2
.end method

.method private init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Lcom/tencent/cos/xml/CosXmlServiceConfig;)V
    .locals 2

    .line 198
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getConnectionTimeout()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setConnectionTimeout(I)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    move-result-object v0

    .line 199
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getSocketTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setSocketTimeout(I)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 200
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRetryStrategy()Lcom/tencent/qcloud/core/task/RetryStrategy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 202
    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setRetryStrategy(Lcom/tencent/qcloud/core/task/RetryStrategy;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 204
    :cond_0
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getQCloudHttpRetryHandler()Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 206
    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setQCloudHttpRetryHandler(Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 208
    :cond_1
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCustomizeNetworkClient()Lcom/tencent/qcloud/core/http/NetworkClient;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 209
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCustomizeNetworkClient()Lcom/tencent/qcloud/core/http/NetworkClient;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setNetworkClient(Lcom/tencent/qcloud/core/http/NetworkClient;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    goto :goto_0

    .line 211
    :cond_2
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isEnableQuic()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 213
    :try_start_0
    const-string v0, "com.tencent.qcloud.quic.QuicClientImpl"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/core/http/NetworkClient;

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setNetworkClient(Lcom/tencent/qcloud/core/http/NetworkClient;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 216
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 217
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p1

    const-string v0, "CosXmlBaseService"

    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosTrackService;->reportError(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 218
    throw p2

    .line 221
    :cond_3
    new-instance v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;-><init>()V

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setNetworkClient(Lcom/tencent/qcloud/core/http/NetworkClient;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 224
    :goto_0
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDnsCache()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->dnsCache(Z)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 225
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getEndpointSuffix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->addPrefetchHost(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 226
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isVerifySSLEnable()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setVerifySSLEnable(Z)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 227
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getClientCertificateBytes()[B

    move-result-object v0

    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getClientCertificatePassword()[C

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setClientCertificate([B[C)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 228
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCustomSSLContext()Ljavax/net/ssl/SSLContext;

    move-result-object v0

    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCustomX509TrustManager()Ljavax/net/ssl/X509TrustManager;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setCustomSSLContext(Ljavax/net/ssl/SSLContext;Ljavax/net/ssl/X509TrustManager;)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    .line 229
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isRedirectEnable()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->setRedirectEnable(Z)Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    return-void
.end method

.method private logRequestMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V
    .locals 1

    .line 968
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 971
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toString()Ljava/lang/String;

    move-result-object p1

    .line 969
    const-string v0, "QCloudHttp"

    invoke-static {v0, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iNetwork(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addCustomerDNS(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 253
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->addDnsRecord(Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 255
    new-instance p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v0, Lcom/tencent/cos/xml/common/ClientErrorCode;->POOR_NETWORK:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v0

    invoke-direct {p2, v0, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw p2
.end method

.method public addCustomerDNSFetch(Lcom/tencent/qcloud/core/http/QCloudHttpClient$QCloudDnsFetch;)V
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->addDnsFetch(Lcom/tencent/qcloud/core/http/QCloudHttpClient$QCloudDnsFetch;)V

    return-void
.end method

.method public addVerifiedHost(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 270
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->addVerifiedHost(Ljava/lang/String;)V

    return-void
.end method

.method public basePutObject(Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;)Lcom/tencent/cos/xml/model/object/BasePutObjectResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 787
    new-instance v0, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;-><init>()V

    .line 788
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->getAccessUrl(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;->accessUrl:Ljava/lang/String;

    .line 789
    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;

    return-object p1
.end method

.method public basePutObjectAsync(Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 2

    .line 800
    new-instance v0, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;-><init>()V

    .line 801
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->getAccessUrl(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/cos/xml/model/object/BasePutObjectResult;->accessUrl:Ljava/lang/String;

    .line 802
    invoke-virtual {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method protected buildHttpRequest(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZLjava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;Z",
            "Ljava/lang/String;",
            ")",
            "Lcom/tencent/qcloud/core/http/QCloudHttpRequest;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 302
    new-instance v0, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;-><init>()V

    .line 303
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->method(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    move-result-object v0

    .line 304
    invoke-virtual {p0, p4}, Lcom/tencent/cos/xml/CosXmlBaseService;->getUserAgent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->userAgent(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    move-result-object p4

    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->tag:Ljava/lang/String;

    .line 305
    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->tag(Ljava/lang/Object;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    move-result-object p4

    .line 307
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getNoSignHeaders()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->addNoSignHeaderKeys(Ljava/util/Set;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 308
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getNoSignHeaders()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->addNoSignHeaderKeys(Ljava/util/Set;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 309
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getNoSignParams()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->addNoSignParamKeys(Ljava/util/Set;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 312
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestURL()Ljava/lang/String;

    move-result-object v0

    .line 313
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->getRequestHost(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    .line 314
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 315
    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v2

    sget-object v3, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->Aggressive:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    if-ne v2, v3, :cond_0

    if-eqz p3, :cond_1

    .line 317
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getBucket()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getDefaultRequestHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 319
    :cond_0
    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v2

    sget-object v3, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->Conservative:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    if-ne v2, v3, :cond_1

    if-nez p3, :cond_1

    .line 321
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getBucket()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getDefaultRequestHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    .line 327
    :try_start_0
    new-instance p3, Ljava/net/URL;

    invoke-direct {p3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->url(Ljava/net/URL;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 329
    new-instance p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object p3, Lcom/tencent/cos/xml/common/ClientErrorCode;->BAD_REQUEST:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result p3

    invoke-direct {p2, p3, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw p2

    .line 332
    :cond_2
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->checkParameters()V

    .line 333
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getProtocol()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->scheme(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    move-result-object p3

    .line 334
    invoke-virtual {p3, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->host(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    move-result-object p3

    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    .line 335
    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->path(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 337
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getPort()I

    move-result p3

    const/4 v0, -0x1

    if-eq p3, v0, :cond_3

    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getPort()I

    move-result p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->port(I)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 338
    :cond_3
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getQueryString()Ljava/util/Map;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->query(Ljava/util/Map;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 339
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getQueryEncodedString()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 340
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getQueryEncodedString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->encodedQuery(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 345
    :cond_4
    :goto_1
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->setCopySource(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 348
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    .line 349
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCommonHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 350
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 352
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 353
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_5
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 354
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_6

    .line 356
    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getCommonHeaders()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    :cond_6
    if-eqz v3, :cond_5

    .line 359
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 363
    :cond_7
    const-string p3, "Host"

    invoke-interface {v0, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 364
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 365
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 366
    invoke-interface {v0, p3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    :cond_8
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->headersHasUnsafeNonAscii()Z

    move-result p3

    if-eqz p3, :cond_9

    .line 370
    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->addHeadersUnsafeNonAscii(Ljava/util/Map;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    goto :goto_3

    .line 372
    :cond_9
    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->addHeaders(Ljava/util/Map;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 374
    :goto_3
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->isNeedMD5()Z

    move-result p3

    if-eqz p3, :cond_a

    .line 375
    invoke-virtual {p4}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->contentMD5()Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 378
    :cond_a
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getKeyTime()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->setKeyTime(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpRequest$Builder;

    .line 382
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    if-nez p3, :cond_c

    .line 383
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p3

    if-eqz p3, :cond_b

    .line 384
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->signerType:Ljava/lang/String;

    invoke-virtual {p0, p3, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->signerTypeCompat(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getSignSourceProvider()Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    move-result-object v0

    invoke-virtual {p4, p3, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->signer(Ljava/lang/String;Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    goto :goto_4

    :cond_b
    const/4 p3, 0x0

    .line 386
    invoke-virtual {p4, p3, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->signer(Ljava/lang/String;Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    goto :goto_4

    .line 389
    :cond_c
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->signerType:Ljava/lang/String;

    invoke-virtual {p0, p3, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->signerTypeCompat(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getSignSourceProvider()Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    move-result-object v0

    invoke-virtual {p4, p3, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->signer(Ljava/lang/String;Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 392
    :goto_4
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->selfSigner:Lcom/tencent/qcloud/core/auth/QCloudSelfSigner;

    if-eqz p3, :cond_d

    .line 393
    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->selfSigner(Lcom/tencent/qcloud/core/auth/QCloudSelfSigner;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 398
    :cond_d
    iget-object p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1, p3}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getSTSCredentialScope(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[Lcom/tencent/qcloud/core/auth/STSCredentialScope;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->credentialScope([Lcom/tencent/qcloud/core/auth/STSCredentialScope;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 400
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object p3

    if-eqz p3, :cond_e

    .line 401
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->body(Lcom/tencent/qcloud/core/http/RequestBodySerializer;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 404
    :cond_e
    instance-of p3, p1, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;

    if-eqz p3, :cond_10

    .line 405
    move-object p3, p1

    check-cast p3, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;

    .line 406
    invoke-interface {p3}, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;->getSaveLocalPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 407
    new-instance v0, Lcom/tencent/cos/xml/transfer/ResponseFileBodySerializer;

    check-cast p2, Lcom/tencent/cos/xml/model/object/GetObjectResult;

    .line 408
    invoke-interface {p3}, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;->getSaveLocalPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3}, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;->getSaveLocalOffset()J

    move-result-wide v2

    invoke-direct {v0, p2, v1, v2, v3}, Lcom/tencent/cos/xml/transfer/ResponseFileBodySerializer;-><init>(Lcom/tencent/cos/xml/model/object/GetObjectResult;Ljava/lang/String;J)V

    .line 407
    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->converter(Lcom/tencent/qcloud/core/http/ResponseBodyConverter;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    goto :goto_5

    .line 409
    :cond_f
    invoke-interface {p3}, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;->getSaveLocalUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 410
    new-instance v0, Lcom/tencent/cos/xml/transfer/ResponseFileBodySerializer;

    move-object v2, p2

    check-cast v2, Lcom/tencent/cos/xml/model/object/GetObjectResult;

    .line 411
    invoke-interface {p3}, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;->getSaveLocalUri()Landroid/net/Uri;

    move-result-object v3

    .line 412
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 413
    invoke-interface {p3}, Lcom/tencent/cos/xml/model/object/SaveLocalRequest;->getSaveLocalOffset()J

    move-result-wide v5

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/tencent/cos/xml/transfer/ResponseFileBodySerializer;-><init>(Lcom/tencent/cos/xml/model/object/GetObjectResult;Landroid/net/Uri;Landroid/content/ContentResolver;J)V

    .line 410
    invoke-virtual {p4, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->converter(Lcom/tencent/qcloud/core/http/ResponseBodyConverter;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    goto :goto_5

    .line 415
    :cond_10
    instance-of p3, p1, Lcom/tencent/cos/xml/model/object/GetObjectBytesRequest;

    if-eqz p3, :cond_11

    .line 416
    new-instance p3, Lcom/tencent/cos/xml/transfer/ResponseBytesConverter;

    check-cast p2, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;

    invoke-direct {p3, p2}, Lcom/tencent/cos/xml/transfer/ResponseBytesConverter;-><init>(Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;)V

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->converter(Lcom/tencent/qcloud/core/http/ResponseBodyConverter;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    goto :goto_5

    .line 417
    :cond_11
    invoke-virtual {p0, p1, p2, p4}, Lcom/tencent/cos/xml/CosXmlBaseService;->buildHttpRequestBodyConverter(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;)Z

    move-result p3

    if-eqz p3, :cond_12

    goto :goto_5

    .line 420
    :cond_12
    new-instance p3, Lcom/tencent/cos/xml/transfer/ResponseXmlS3BodySerializer;

    invoke-direct {p3, p2}, Lcom/tencent/cos/xml/transfer/ResponseXmlS3BodySerializer;-><init>(Lcom/tencent/cos/xml/model/CosXmlResult;)V

    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->converter(Lcom/tencent/qcloud/core/http/ResponseBodyConverter;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 422
    :cond_13
    :goto_5
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->isSignInUrl()Z

    move-result p1

    if-nez p1, :cond_15

    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isSignInUrl()Z

    move-result p1

    if-eqz p1, :cond_14

    goto :goto_6

    :cond_14
    const/4 p1, 0x0

    goto :goto_7

    :cond_15
    :goto_6
    const/4 p1, 0x1

    :goto_7
    invoke-virtual {p4, p1}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->signInUrl(Z)Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;

    .line 423
    invoke-virtual {p4}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;->build()Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object p1

    return-object p1
.end method

.method protected buildHttpRequestBodyConverter(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;",
            "Lcom/tencent/qcloud/core/http/QCloudHttpRequest$Builder<",
            "TT2;>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 874
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 875
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->cancel()V

    :cond_0
    return-void
.end method

.method public cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 885
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 886
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/tencent/qcloud/core/http/HttpTask;->cancel(Z)V

    :cond_0
    return-void
.end method

.method public cancelAll()V
    .locals 2

    .line 896
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->getTasksByTag(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 897
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/http/HttpTask;

    .line 898
    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->cancel()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public commonInterface(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/Class;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;",
            "Ljava/lang/Class<",
            "TT2;>;)TT2;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 840
    const-string v0, "Failed to create result instance"

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tencent/cos/xml/model/CosXmlResult;

    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 845
    new-instance p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {p2, v1, v0, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 842
    new-instance p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {p2, v1, v0, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public commonInterfaceAsync(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/Class;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;",
            "Ljava/lang/Class<",
            "TT2;>;",
            "Lcom/tencent/cos/xml/listener/CosXmlResultListener;",
            ")V"
        }
    .end annotation

    .line 856
    const-string v0, "Failed to create result instance"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tencent/cos/xml/model/CosXmlResult;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 862
    new-instance v2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v3, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 863
    invoke-virtual {v3}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v3

    invoke-direct {v2, v3, v0, p2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 862
    invoke-interface {p3, p1, v2, v1}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    goto :goto_0

    :catch_1
    move-exception p2

    .line 858
    new-instance v2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v3, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 859
    invoke-virtual {v3}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v3

    invoke-direct {v2, v3, v0, p2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 858
    invoke-interface {p3, p1, v2, v1}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    :goto_0
    return-void
.end method

.method protected execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;)TT2;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 501
    invoke-virtual {p0, p1, p2, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Z)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    return-object p1
.end method

.method protected execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Z)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;Z)TT2;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 508
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZZ)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    return-object p1
.end method

.method protected execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZZ)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;ZZ)TT2;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 515
    :try_start_0
    invoke-direct {p0, p1, p2, p4}, Lcom/tencent/cos/xml/CosXmlBaseService;->buildHttpTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Z)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    const/4 v2, 0x0

    .line 516
    invoke-virtual {p0, p1, v1, v2}, Lcom/tencent/cos/xml/CosXmlBaseService;->setProgressListener(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/http/HttpTask;Z)V

    .line 518
    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->executeNow()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/http/HttpResult;

    .line 520
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, p1, p3, v3}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;ZLjava/util/Map;)V

    .line 521
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/CosTrackService;->reportHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 522
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->logRequestMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    if-eqz v1, :cond_0

    .line 524
    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpResult;->content()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/model/CosXmlResult;
    :try_end_0
    .catch Lcom/tencent/qcloud/core/common/QCloudServiceException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/tencent/qcloud/core/common/QCloudClientException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1

    :catch_0
    move-exception v1

    .line 534
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/CosTrackService;->reportHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 535
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/tencent/cos/xml/CosTrackService;->convertClientException(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v2

    .line 537
    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v3

    if-eqz v3, :cond_2

    if-nez p4, :cond_2

    iget p4, v2, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object v3, Lcom/tencent/cos/xml/common/ClientErrorCode;->POOR_NETWORK:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v3

    if-eq p4, v3, :cond_1

    iget p4, v2, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 538
    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    if-ne p4, v2, :cond_2

    .line 539
    :cond_1
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZZ)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    return-object p1

    .line 541
    :cond_2
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    iget-object p4, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p4}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object p4

    invoke-virtual {p2, p1, v1, p3, p4}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    :catch_1
    move-exception v1

    .line 526
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/CosTrackService;->reportHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 527
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/tencent/cos/xml/CosTrackService;->convertServerException(Lcom/tencent/qcloud/core/common/QCloudServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object v2

    .line 529
    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v3

    if-eqz v3, :cond_4

    if-nez p4, :cond_4

    const-string p4, "RequestTimeout"

    invoke-virtual {v2}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    const-string p4, "UserNetworkTooSlow"

    invoke-virtual {v2}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_4

    .line 530
    :cond_3
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZZ)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    return-object p1

    .line 532
    :cond_4
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    iget-object p4, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p4}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object p4

    invoke-virtual {p2, p1, v1, p3, p4}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p1

    throw p1
.end method

.method public getAccessUrl(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 4

    .line 656
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestURL()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 658
    const-string p1, "?"

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    const/4 v1, 0x0

    .line 659
    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0

    .line 661
    :cond_1
    new-instance v0, Lokhttp3/HttpUrl$Builder;

    invoke-direct {v0}, Lokhttp3/HttpUrl$Builder;-><init>()V

    .line 662
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->scheme(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 666
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->getRequestHost(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 668
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    const-string v3, "CosXmlBaseService"

    invoke-virtual {v2, v3, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportError(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 669
    invoke-virtual {v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v1, 0x0

    .line 671
    :goto_0
    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->host(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 673
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1, v1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object p1

    .line 674
    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    .line 675
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 677
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 678
    invoke-virtual {v0, p1}, Lokhttp3/HttpUrl$Builder;->addPathSegments(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 680
    :cond_3
    invoke-virtual {v0}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAppid()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 915
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getAppid()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;
    .locals 1

    .line 929
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    return-object v0
.end method

.method public getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    return-object v0
.end method

.method public getLogFiles(I)[Ljava/io/File;
    .locals 0

    .line 964
    invoke-static {p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->getLogFiles(I)[Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getObject(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/model/object/GetObjectResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 736
    new-instance v0, Lcom/tencent/cos/xml/model/object/GetObjectResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/GetObjectResult;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/object/GetObjectResult;

    return-object p1
.end method

.method public getObject(Lcom/tencent/cos/xml/model/object/GetObjectBytesRequest;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 775
    new-instance v0, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;

    if-eqz p1, :cond_0

    .line 776
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;->data:[B

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    new-array p1, p1, [B

    :goto_0
    return-object p1
.end method

.method public getObject(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 762
    new-instance v0, Lcom/tencent/cos/xml/model/object/GetObjectBytesRequest;

    invoke-direct {v0, p1, p2}, Lcom/tencent/cos/xml/model/object/GetObjectBytesRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 763
    new-instance p1, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;-><init>()V

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;

    if-eqz p1, :cond_0

    .line 764
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/GetObjectBytesResult;->data:[B

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    new-array p1, p1, [B

    :goto_0
    return-object p1
.end method

.method public getObjectAsync(Lcom/tencent/cos/xml/model/object/GetObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 1

    .line 747
    new-instance v0, Lcom/tencent/cos/xml/model/object/GetObjectResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/GetObjectResult;-><init>()V

    invoke-virtual {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method public getObjectUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 829
    new-instance v0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;

    const-string v1, ""

    invoke-direct {v0, p1, p3, v1}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 830
    invoke-virtual {v0, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 831
    invoke-virtual {p0, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->getAccessUrl(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPresignedURL(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 696
    :try_start_0
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 697
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;->getCredentials()Lcom/tencent/qcloud/core/auth/QCloudCredentials;

    move-result-object v0

    goto :goto_0

    .line 699
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    instance-of v1, v0, Lcom/tencent/qcloud/core/auth/ScopeLimitCredentialProvider;

    if-eqz v1, :cond_1

    .line 700
    check-cast v0, Lcom/tencent/qcloud/core/auth/ScopeLimitCredentialProvider;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    .line 701
    invoke-virtual {p1, v1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getSTSCredentialScope(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[Lcom/tencent/qcloud/core/auth/STSCredentialScope;

    move-result-object v1

    .line 700
    invoke-interface {v0, v1}, Lcom/tencent/qcloud/core/auth/ScopeLimitCredentialProvider;->getCredentials([Lcom/tencent/qcloud/core/auth/STSCredentialScope;)Lcom/tencent/qcloud/core/auth/SessionQCloudCredentials;

    move-result-object v0

    goto :goto_0

    .line 703
    :cond_1
    invoke-interface {v0}, Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;->getCredentials()Lcom/tencent/qcloud/core/auth/QCloudCredentials;

    move-result-object v0

    .line 707
    :goto_0
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->signerType:Ljava/lang/String;

    invoke-virtual {p0, v1, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->signerTypeCompat(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/tencent/qcloud/core/auth/SignerFactory;->getSigner(Ljava/lang/String;)Lcom/tencent/qcloud/core/auth/QCloudSigner;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 709
    invoke-virtual {p0, p1, v3, v2, v3}, Lcom/tencent/cos/xml/CosXmlBaseService;->buildHttpRequest(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;ZLjava/lang/String;)Lcom/tencent/qcloud/core/http/QCloudHttpRequest;

    move-result-object v2

    .line 710
    invoke-interface {v1, v2, v0}, Lcom/tencent/qcloud/core/auth/QCloudSigner;->sign(Lcom/tencent/qcloud/core/http/QCloudHttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentials;)V

    .line 711
    const-string v0, "Authorization"

    invoke-virtual {v2, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 712
    const-string/jumbo v1, "x-cos-security-token"

    invoke-virtual {v2, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 713
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 714
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "&x-cos-security-token="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 717
    :cond_2
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->getAccessUrl(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    .line 720
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getQueryString()Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/utils/StringUtils;->flat(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 721
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catch Lcom/tencent/qcloud/core/common/QCloudClientException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "?"

    if-eqz v2, :cond_3

    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 722
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "&"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Lcom/tencent/qcloud/core/common/QCloudClientException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_1
    return-object p1

    :catch_0
    move-exception p1

    .line 724
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_CREDENTIALS:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 920
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRegion(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 925
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method protected getRequestHost(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 284
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 285
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->requestDomain:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 289
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->requestDomain:Ljava/lang/String;

    return-object p1

    .line 291
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUserAgent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 937
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    if-nez v0, :cond_0

    .line 938
    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getUserAgent()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 942
    :cond_0
    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isEnableQuic()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 943
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 944
    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getUserAgent()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 945
    :cond_1
    const-string v0, "com.tencent.qcloud.quic.QuicClientImpl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 946
    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getQuicUserAgent()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 948
    :cond_2
    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getQuicUserAgent()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 951
    :cond_3
    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getUserAgent()Ljava/lang/String;

    move-result-object p1

    .line 953
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getUserAgentExtended()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-object p1

    .line 956
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getUserAgentExtended()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public internalGetObjectAsync(Lcom/tencent/cos/xml/model/object/GetObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 2

    .line 750
    new-instance v0, Lcom/tencent/cos/xml/model/object/GetObjectResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/GetObjectResult;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;Z)V

    return-void
.end method

.method public release()V
    .locals 0

    .line 908
    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosXmlBaseService;->cancelAll()V

    return-void
.end method

.method protected schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;",
            "Lcom/tencent/cos/xml/listener/CosXmlResultListener;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 547
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;Z)V

    return-void
.end method

.method protected schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;",
            "Lcom/tencent/cos/xml/listener/CosXmlResultListener;",
            "Z)V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 554
    invoke-virtual/range {v0 .. v5}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;ZZ)V

    return-void
.end method

.method protected schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;ZZ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;TT2;",
            "Lcom/tencent/cos/xml/listener/CosXmlResultListener;",
            "ZZ)V"
        }
    .end annotation

    .line 560
    new-instance v7, Lcom/tencent/cos/xml/CosXmlBaseService$1;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move v3, p4

    move-object v4, p3

    move v5, p5

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/CosXmlBaseService$1;-><init>(Lcom/tencent/cos/xml/CosXmlBaseService;Lcom/tencent/cos/xml/model/CosXmlRequest;ZLcom/tencent/cos/xml/listener/CosXmlResultListener;ZLcom/tencent/cos/xml/model/CosXmlResult;)V

    .line 596
    :try_start_0
    invoke-direct {p0, p1, p2, p5}, Lcom/tencent/cos/xml/CosXmlBaseService;->buildHttpTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Z)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v0

    const/4 v1, 0x1

    .line 597
    invoke-virtual {p0, p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlBaseService;->setProgressListener(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/http/HttpTask;Z)V

    .line 599
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    .line 600
    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getObserveExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 602
    invoke-virtual {v0, v2}, Lcom/tencent/qcloud/core/http/HttpTask;->observeOn(Ljava/util/concurrent/Executor;)Lcom/tencent/qcloud/core/task/QCloudTask;

    .line 604
    :cond_0
    invoke-virtual {v0, v7}, Lcom/tencent/qcloud/core/http/HttpTask;->addResultListener(Lcom/tencent/qcloud/core/common/QCloudResultListener;)Lcom/tencent/qcloud/core/task/QCloudTask;

    if-eqz v1, :cond_1

    .line 606
    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/HttpTask;->scheduleOn(Ljava/util/concurrent/Executor;)Lcom/tencent/qcloud/core/http/HttpTask;

    goto :goto_0

    .line 607
    :cond_1
    instance-of v1, p1, Lcom/tencent/cos/xml/model/object/UploadRequest;

    if-eqz v1, :cond_2

    .line 608
    sget-object v1, Lcom/tencent/qcloud/core/task/TaskExecutors;->UPLOAD_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getPriority()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/tencent/qcloud/core/http/HttpTask;->scheduleOn(Ljava/util/concurrent/Executor;I)Lcom/tencent/qcloud/core/http/HttpTask;

    goto :goto_0

    .line 611
    :cond_2
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTask;->schedule()Lcom/tencent/qcloud/core/http/HttpTask;
    :try_end_0
    .catch Lcom/tencent/qcloud/core/common/QCloudClientException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 615
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/tencent/cos/xml/CosTrackService;->convertClientException(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v1

    .line 617
    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v2

    if-eqz v2, :cond_4

    if-nez p5, :cond_4

    iget p5, v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->POOR_NETWORK:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    if-eq p5, v2, :cond_3

    iget p5, v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 618
    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    if-ne p5, v1, :cond_4

    :cond_3
    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    .line 619
    invoke-virtual/range {v2 .. v7}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;ZZ)V

    .line 622
    :cond_4
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    iget-object p5, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {p5}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object p5

    invoke-virtual {p2, p1, v0, p4, p5}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p2

    const/4 p4, 0x0

    .line 621
    invoke-interface {p3, p1, p2, p4}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    :goto_0
    return-void
.end method

.method protected setCopySource(Lcom/tencent/cos/xml/model/CosXmlRequest;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            ">(TT1;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    return-void
.end method

.method public setDomain(Ljava/lang/String;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->requestDomain:Ljava/lang/String;

    return-void
.end method

.method public setNetworkClient(Lcom/tencent/cos/xml/CosXmlServiceConfig;)V
    .locals 4

    .line 234
    new-instance v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;-><init>()V

    .line 235
    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Lcom/tencent/cos/xml/CosXmlServiceConfig;)V

    .line 236
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->build()Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    .line 237
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    invoke-virtual {v1, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->setNetworkClientType(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;)V

    .line 238
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    .line 239
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "*."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getEndpointSuffix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->addVerifiedHost(Ljava/lang/String;)V

    .line 240
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService;->client:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 240
    invoke-virtual {p1, v2, v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getEndpointSuffix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->addVerifiedHost(Ljava/lang/String;)V

    return-void
.end method

.method protected setProgressListener(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/http/HttpTask;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "T2:",
            "Lcom/tencent/cos/xml/model/CosXmlResult;",
            ">(TT1;",
            "Lcom/tencent/qcloud/core/http/HttpTask<",
            "TT2;>;Z)V"
        }
    .end annotation

    .line 632
    instance-of v0, p1, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;

    if-eqz v0, :cond_0

    .line 633
    check-cast p1, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/tencent/qcloud/core/http/HttpTask;->addProgressListener(Lcom/tencent/qcloud/core/common/QCloudProgressListener;)Lcom/tencent/qcloud/core/task/QCloudTask;

    goto :goto_0

    .line 634
    :cond_0
    instance-of v0, p1, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    if-eqz v0, :cond_1

    .line 635
    move-object v0, p1

    check-cast v0, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/tencent/qcloud/core/http/HttpTask;->addProgressListener(Lcom/tencent/qcloud/core/common/QCloudProgressListener;)Lcom/tencent/qcloud/core/task/QCloudTask;

    if-eqz p3, :cond_2

    .line 637
    new-instance p3, Lcom/tencent/cos/xml/CosXmlBaseService$2;

    invoke-direct {p3, p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService$2;-><init>(Lcom/tencent/cos/xml/CosXmlBaseService;Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    invoke-virtual {p2, p3}, Lcom/tencent/qcloud/core/http/HttpTask;->setOnRequestWeightListener(Lcom/tencent/qcloud/core/task/QCloudTask$OnRequestWeightListener;)V

    goto :goto_0

    .line 644
    :cond_1
    instance-of p3, p1, Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    if-eqz p3, :cond_2

    .line 645
    check-cast p1, Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/tencent/qcloud/core/http/HttpTask;->addProgressListener(Lcom/tencent/qcloud/core/common/QCloudProgressListener;)Lcom/tencent/qcloud/core/task/QCloudTask;

    :cond_2
    :goto_0
    return-void
.end method

.method protected signerTypeCompat(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method

.method public uploadPart(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 813
    new-instance v0, Lcom/tencent/cos/xml/model/object/UploadPartResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/UploadPartResult;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/CosXmlBaseService;->execute(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/object/UploadPartResult;

    return-object p1
.end method

.method public uploadPartAsync(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 1

    .line 824
    new-instance v0, Lcom/tencent/cos/xml/model/object/UploadPartResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/UploadPartResult;-><init>()V

    invoke-virtual {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method
