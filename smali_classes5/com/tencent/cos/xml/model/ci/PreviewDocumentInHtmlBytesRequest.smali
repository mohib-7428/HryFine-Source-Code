.class public Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
.super Lcom/tencent/cos/xml/model/object/ObjectRequest;
.source "PreviewDocumentInHtmlBytesRequest.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string p2, "ci-process"

    const-string v0, "doc-preview"

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string p2, "dstType"

    const-string v0, "html"

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 156
    const-string v0, "GET"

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

.method public setCopyable(Z)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    if-eqz p1, :cond_0

    const-string p1, "1"

    goto :goto_0

    :cond_0
    const-string p1, "0"

    :goto_0
    const-string v1, "copyable"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setHtmlParams(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlParams"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setSrcType(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "srcType"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setWatermark(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlwaterword"

    invoke-static {p1}, Lcom/tencent/cos/xml/utils/DigestUtils;->getSecurityBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setWatermarkColor(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlfillstyle"

    invoke-static {p1}, Lcom/tencent/cos/xml/utils/DigestUtils;->getSecurityBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setWatermarkFont(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlfront"

    invoke-static {p1}, Lcom/tencent/cos/xml/utils/DigestUtils;->getSecurityBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setWatermarkHorizontal(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlhorizontal"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setWatermarkRotate(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlrotate"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setWatermarkVertical(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlBytesRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "htmlvertical"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
