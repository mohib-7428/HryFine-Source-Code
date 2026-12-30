.class public Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "DeleteImageSearchRequest.java"


# instance fields
.field public action:Ljava/lang/String;

.field public ciProcess:Ljava/lang/String;

.field private deleteImageSearch:Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearch;

.field protected final objectKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 53
    const-string p1, "ImageSearch"

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->ciProcess:Ljava/lang/String;

    .line 57
    const-string p1, "DeleteImage"

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->action:Ljava/lang/String;

    .line 66
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->objectKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 95
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 85
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->objectKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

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

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ci-process"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->ciProcess:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "action"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->action:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public setDeleteImageSearch(Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearch;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->deleteImageSearch:Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearch;

    return-void
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;,
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearchRequest;->deleteImageSearch:Lcom/tencent/cos/xml/model/ci/ai/DeleteImageSearch;

    invoke-static {v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->toXml(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "utf-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "application/xml"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method
