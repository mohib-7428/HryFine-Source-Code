.class public Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;
.super Lcom/tencent/cos/xml/model/appid/AppIdRequest;
.source "DescribeDatasetBindingsRequest.java"


# instance fields
.field public datasetname:Ljava/lang/String;

.field public maxresults:I

.field public nexttoken:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 65
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/appid/AppIdRequest;-><init>(Ljava/lang/String;)V

    .line 57
    const-string p1, ""

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->nexttoken:Ljava/lang/String;

    .line 66
    const-string p1, "Accept"

    const-string v0, "application/json"

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 86
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 78
    const-string p1, "/datasetbindings"

    return-object p1
.end method

.method public getQueryString()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "datasetname"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->datasetname:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->queryParameters:Ljava/util/Map;

    iget v1, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->maxresults:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "maxresults"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "nexttoken"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DescribeDatasetBindingsRequest;->nexttoken:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-super {p0}, Lcom/tencent/cos/xml/model/appid/AppIdRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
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
