.class public Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;
.super Lcom/tencent/cos/xml/model/CosXmlRequest;
.source "DescribeDocProcessBucketsRequest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->region:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 66
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 71
    const-string p1, "/docbucket"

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
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->region:Ljava/lang/String;

    const-string v1, "ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setBucketName(Ljava/lang/String;)V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "bucketName"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setBucketNames(Ljava/lang/String;)V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "bucketNames"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setPageNumber(I)V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "pageNumber"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setPageSize(I)V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "pageSize"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setRegions(Ljava/lang/String;)V
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "regions"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
