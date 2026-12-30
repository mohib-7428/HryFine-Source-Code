.class public Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;
.super Lcom/tencent/cos/xml/model/object/ObjectRequest;
.source "FormatConversionRequest.java"


# instance fields
.field public fileId:Ljava/lang/String;

.field private final format:Ljava/lang/String;

.field public saveBucket:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    iput-object p3, p0, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->format:Ljava/lang/String;

    .line 34
    const-string p1, "image_process"

    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->setQueryEncodedString(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 46
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->checkParameters()V

    .line 48
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->getPicOperations()Lcom/tencent/cos/xml/model/tag/pic/PicOperations;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    const-string v1, "Pic-Operations"

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/pic/PicOperations;->toJsonStr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 56
    const-string v0, "POST"

    return-object v0
.end method

.method public getPicOperations()Lcom/tencent/cos/xml/model/tag/pic/PicOperations;
    .locals 3

    .line 38
    new-instance v0, Lcom/tencent/cos/xml/model/tag/pic/PicOperationRule;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "imageView2/format/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->format:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/tencent/cos/xml/model/tag/pic/PicOperationRule;-><init>(Ljava/lang/String;)V

    .line 39
    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->saveBucket:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/tag/pic/PicOperationRule;->setBucket(Ljava/lang/String;)V

    .line 40
    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/FormatConversionRequest;->fileId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/tag/pic/PicOperationRule;->setFileId(Ljava/lang/String;)V

    .line 41
    new-instance v1, Lcom/tencent/cos/xml/model/tag/pic/PicOperations;

    const/4 v2, 0x0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/tencent/cos/xml/model/tag/pic/PicOperations;-><init>(ZLjava/util/List;)V

    return-object v1
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 61
    const-string/jumbo v0, "text/plain"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->string(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method

.method public headersHasUnsafeNonAscii()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
