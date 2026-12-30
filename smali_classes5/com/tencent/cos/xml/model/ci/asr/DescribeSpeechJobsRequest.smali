.class public final Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "DescribeSpeechJobsRequest.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 42
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 43
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v0, "tag"

    const-string v1, "SpeechRecognition"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;-><init>(Ljava/lang/String;)V

    .line 48
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->region:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 123
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->checkParameters()V

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 103
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 118
    const-string p1, "/asr_jobs"

    return-object p1
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 108
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setEndCreationTime(Ljava/lang/String;)V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "endCreationTime"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setNextToken(Ljava/lang/String;)V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "nextToken"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setOrderByTime(Ljava/lang/String;)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "orderByTime"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setQueueId(Ljava/lang/String;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "queueId"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setSize(I)V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "size"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setStartCreationTime(Ljava/lang/String;)V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "startCreationTime"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setStates(Ljava/lang/String;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/DescribeSpeechJobsRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "states"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
