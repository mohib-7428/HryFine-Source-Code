.class public final Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechBucketsRequest;
.super Lcom/tencent/cos/xml/model/CosXmlRequest;
.source "DescribeSpeechBucketsRequest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;-><init>()V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 84
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 89
    const-string p1, "/asrbucket"

    return-object p1
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 99
    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ci.%s.myqcloud.com"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setBucketName(Ljava/lang/String;)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "bucketName"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setBucketNames(Ljava/lang/String;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "bucketNames"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setPageNumber(I)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "pageNumber"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setPageSize(I)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "pageSize"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setRegions(Ljava/lang/String;)V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "regions"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
