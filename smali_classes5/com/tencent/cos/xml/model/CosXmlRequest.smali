.class public abstract Lcom/tencent/cos/xml/model/CosXmlRequest;
.super Ljava/lang/Object;
.source "CosXmlRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;,
        Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;
    }
.end annotation


# instance fields
.field protected bucket:Ljava/lang/String;

.field private clientTraceId:Ljava/lang/String;

.field private credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

.field private host:Ljava/lang/String;

.field private httpTask:Lcom/tencent/qcloud/core/http/HttpTask;

.field private isNeedMD5:Z

.field private isSupportAccelerate:Z

.field private keyTime:Ljava/lang/String;

.field private metrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

.field private networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

.field protected noSignHeaders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected noSignParams:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private onRequestWeightListener:Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;

.field protected priority:I

.field protected qCloudTaskStateListener:Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;

.field private queryParameterEncodedString:Ljava/lang/String;

.field protected queryParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected region:Ljava/lang/String;

.field protected requestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field protected requestURL:Ljava/lang/String;

.field private signInUrl:Z

.field protected signSourceProvider:Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->queryParameters:Ljava/util/Map;

    .line 72
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestHeaders:Ljava/util/Map;

    .line 76
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignHeaders:Ljava/util/Set;

    .line 81
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignParams:Ljava/util/Set;

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isNeedMD5:Z

    .line 89
    iput-boolean v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isSupportAccelerate:Z

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    const/4 v0, -0x1

    .line 94
    iput v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->priority:I

    return-void
.end method


# virtual methods
.method protected addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestHeaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestHeaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto :goto_0

    .line 388
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 390
    :goto_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 391
    iget-object p2, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestHeaders:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addNoSignHeader(Ljava/lang/String;)V
    .locals 1

    .line 204
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 205
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignHeaders:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addNoSignHeader(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 214
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignHeaders:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method public addNoSignParams(Ljava/lang/String;)V
    .locals 1

    .line 219
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 220
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignParams:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addQuery(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->queryParameters:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->metrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    return-void
.end method

.method public checkParameters()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    return-void
.end method

.method public getBucket()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->bucket:Ljava/lang/String;

    return-object v0
.end method

.method public getClientTraceId()Ljava/lang/String;
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->clientTraceId:Ljava/lang/String;

    return-object v0
.end method

.method public getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;
    .locals 1

    .line 621
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 651
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 1

    .line 568
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->httpTask:Lcom/tencent/qcloud/core/http/HttpTask;

    return-object v0
.end method

.method public getKeyTime()Ljava/lang/String;
    .locals 1

    .line 365
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->keyTime:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getMethod()Ljava/lang/String;
.end method

.method public getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->metrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    return-object v0
.end method

.method public getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;
    .locals 1

    .line 639
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    return-object v0
.end method

.method public getNoSignHeaders()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 229
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignHeaders:Ljava/util/Set;

    return-object v0
.end method

.method public getNoSignParams()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->noSignParams:Ljava/util/Set;

    return-object v0
.end method

.method public abstract getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
.end method

.method public getPriority()I
    .locals 1

    .line 575
    iget v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->priority:I

    return v0
.end method

.method public getQueryEncodedString()Ljava/lang/String;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->queryParameterEncodedString:Ljava/lang/String;

    return-object v0
.end method

.method public getQueryString()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->queryParameters:Ljava/util/Map;

    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    .line 550
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->region:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 263
    :try_start_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 267
    new-instance v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    invoke-direct {v1, v2, v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 265
    new-instance v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    invoke-direct {v1, v2, v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw v1
.end method

.method public getRequestHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 411
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->host:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 412
    iget-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->host:Ljava/lang/String;

    return-object p1

    .line 414
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->bucket:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isSupportAccelerate:Z

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestURL()Ljava/lang/String;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestURL:Ljava/lang/String;

    return-object v0
.end method

.method public getSTSCredentialScope(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[Lcom/tencent/qcloud/core/auth/STSCredentialScope;
    .locals 4

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "name/cos:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Request"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 480
    new-instance v1, Lcom/tencent/qcloud/core/auth/STSCredentialScope;

    iget-object v2, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->bucket:Ljava/lang/String;

    .line 482
    invoke-virtual {p1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getBucket(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 483
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v3

    .line 484
    :goto_0
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, v2, v3, p1}, Lcom/tencent/qcloud/core/auth/STSCredentialScope;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    invoke-virtual {v1}, Lcom/tencent/qcloud/core/auth/STSCredentialScope;->toArray()[Lcom/tencent/qcloud/core/auth/STSCredentialScope;

    move-result-object p1

    return-object p1
.end method

.method public getSignSourceProvider()Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signSourceProvider:Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    if-nez v0, :cond_0

    .line 460
    new-instance v0, Lcom/tencent/qcloud/core/auth/COSXmlSignSourceProvider;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/auth/COSXmlSignSourceProvider;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signSourceProvider:Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    .line 462
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signSourceProvider:Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    return-object v0
.end method

.method public getWeight()I
    .locals 1

    .line 583
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->onRequestWeightListener:Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;->onWeight()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public headersHasUnsafeNonAscii()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isNeedMD5()Z
    .locals 1

    .line 293
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isNeedMD5:Z

    return v0
.end method

.method public isSignInUrl()Z
    .locals 1

    .line 336
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signInUrl:Z

    return v0
.end method

.method public isSupportAccelerate(Z)V
    .locals 0

    .line 423
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isSupportAccelerate:Z

    return-void
.end method

.method public isSupportAccelerate()Z
    .locals 1

    .line 431
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isSupportAccelerate:Z

    return v0
.end method

.method public setClientTraceId(Ljava/lang/String;)V
    .locals 0

    .line 635
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->clientTraceId:Ljava/lang/String;

    return-void
.end method

.method public setCredential(Lcom/tencent/qcloud/core/auth/SessionQCloudCredentials;)V
    .locals 1

    .line 608
    new-instance v0, Lcom/tencent/cos/xml/model/CosXmlRequest$1;

    invoke-direct {v0, p0, p1}, Lcom/tencent/cos/xml/model/CosXmlRequest$1;-><init>(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/auth/SessionQCloudCredentials;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    return-void
.end method

.method public setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V
    .locals 0

    .line 617
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    return-void
.end method

.method public setHost(Ljava/lang/String;)V
    .locals 0

    .line 658
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->host:Ljava/lang/String;

    return-void
.end method

.method public setNeedMD5(Z)V
    .locals 0

    .line 303
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->isNeedMD5:Z

    return-void
.end method

.method public setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V
    .locals 0

    .line 647
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    return-void
.end method

.method public setOnRequestWeightListener(Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;)V
    .locals 0

    .line 600
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->onRequestWeightListener:Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;

    return-void
.end method

.method public setQueryEncodedString(Ljava/lang/String;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->queryParameterEncodedString:Ljava/lang/String;

    return-void
.end method

.method public setQueryParameters(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->queryParameters:Ljava/util/Map;

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .locals 1

    .line 540
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 541
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->region:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 343
    invoke-static {p2}, Lcom/tencent/cos/xml/utils/URLEncodeUtils;->cosPathEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 344
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/CosXmlRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setRequestHeaders(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    .line 358
    invoke-static {p2}, Lcom/tencent/cos/xml/utils/URLEncodeUtils;->cosPathEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 360
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/CosXmlRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public setRequestHeaders(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 195
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestHeaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public setRequestURL(Ljava/lang/String;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->requestURL:Ljava/lang/String;

    return-void
.end method

.method public setSign(J)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setSign(JJ)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setSign(JJLjava/util/Set;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 519
    invoke-virtual {p0, p5, p6}, Lcom/tencent/cos/xml/model/CosXmlRequest;->setSignParamsAndHeaders(Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public setSign(JLjava/util/Set;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 510
    invoke-virtual {p0, p3, p4}, Lcom/tencent/cos/xml/model/CosXmlRequest;->setSignParamsAndHeaders(Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public setSign(Ljava/lang/String;)V
    .locals 1

    .line 439
    const-string v0, "Authorization"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSign(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 448
    const-string v0, "Authorization"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 450
    const-string/jumbo p1, "x-cos-security-token"

    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/CosXmlRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setSignInUrl(Z)V
    .locals 0

    .line 332
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signInUrl:Z

    return-void
.end method

.method public setSignKeyTime(I)V
    .locals 4

    .line 373
    invoke-static {}, Lcom/tencent/qcloud/core/http/HttpConfiguration;->getDeviceTimeWithOffset()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v2, v0

    .line 375
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->keyTime:Ljava/lang/String;

    return-void
.end method

.method public setSignParamsAndHeaders(Ljava/util/Set;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 529
    new-instance v0, Lcom/tencent/qcloud/core/auth/COSXmlSignSourceProvider;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/auth/COSXmlSignSourceProvider;-><init>()V

    .line 530
    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/core/auth/COSXmlSignSourceProvider;->parameters(Ljava/util/Set;)V

    .line 531
    invoke-virtual {v0, p2}, Lcom/tencent/qcloud/core/auth/COSXmlSignSourceProvider;->headers(Ljava/util/Set;)V

    .line 532
    iput-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signSourceProvider:Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    return-void
.end method

.method public setSignSourceProvider(Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;)V
    .locals 0

    .line 470
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->signSourceProvider:Lcom/tencent/qcloud/core/auth/QCloudSignSourceProvider;

    return-void
.end method

.method public setTask(Lcom/tencent/qcloud/core/http/HttpTask;)V
    .locals 1

    .line 558
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->httpTask:Lcom/tencent/qcloud/core/http/HttpTask;

    .line 559
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->qCloudTaskStateListener:Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/HttpTask;->addStateListener(Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;)Lcom/tencent/qcloud/core/task/QCloudTask;

    .line 560
    iget-object v0, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->metrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/HttpTask;->attachMetric(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)Lcom/tencent/qcloud/core/http/HttpTask;

    return-void
.end method

.method public setTaskStateListener(Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lcom/tencent/cos/xml/model/CosXmlRequest;->qCloudTaskStateListener:Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;

    return-void
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;,
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 275
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string/jumbo v2, "xmlBuilder empty implementation"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0
.end method
