.class public Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
.super Lcom/tencent/cos/xml/model/object/GetObjectRequest;
.source "PreviewDocumentRequest.java"


# instance fields
.field private page:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string p2, "ci-process"

    const-string p3, "doc-preview"

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    iput p5, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->page:I

    .line 65
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string p2, "page"

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 217
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->checkParameters()V

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 225
    const-string v0, "GET"

    return-object v0
.end method

.method public setComment(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "comment"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setDstType(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "dstType"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setExcelCol(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "excelCol"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setExcelPaperDirection(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "excelPaperDirection"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setExcelPaperSize(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "excelPaperSize"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setExcelRow(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "excelRow"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setExcelSheet(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "sheet"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setImageDpi(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "imageDpi"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setImageParams(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 181
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ImageParams"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setPassword(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "password"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setQuality(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 191
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "quality"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setScale(I)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "scale"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setSrcType(Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "srcType"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setTxtPagination(Z)Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "txtPagination"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
