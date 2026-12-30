.class public Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "COSOCRRequest.java"


# instance fields
.field public ciProcess:Ljava/lang/String;

.field public detectUrl:Ljava/lang/String;

.field public enableWordPolygon:Z

.field public ispdf:Z

.field public isword:Z

.field public languageType:Ljava/lang/String;

.field protected final objectKey:Ljava/lang/String;

.field public pdfPagenumber:I

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 86
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 50
    const-string p1, "OCR"

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->ciProcess:Ljava/lang/String;

    .line 87
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->objectKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 113
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 105
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->objectKey:Ljava/lang/String;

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

    .line 93
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ci-process"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->ciProcess:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "detect-url"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->detectUrl:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "type"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->type:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "language-type"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->languageType:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    iget-boolean v1, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->ispdf:Z

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ispdf"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    iget v1, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->pdfPagenumber:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pdf-pagenumber"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    iget-boolean v1, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->isword:Z

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "isword"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->queryParameters:Ljava/util/Map;

    iget-boolean v1, p0, Lcom/tencent/cos/xml/model/ci/ai/COSOCRRequest;->enableWordPolygon:Z

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "enable-word-polygon"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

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
