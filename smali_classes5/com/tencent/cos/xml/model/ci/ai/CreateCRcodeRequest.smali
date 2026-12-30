.class public Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "CreateCRcodeRequest.java"


# instance fields
.field public ciProcess:Ljava/lang/String;

.field public mode:I

.field public qrcodeContent:Ljava/lang/String;

.field public width:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 49
    const-string p1, "qrcode-generate"

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->ciProcess:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 91
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 83
    const-string p1, "/"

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

    .line 75
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ci-process"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->ciProcess:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "qrcode-content"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->qrcodeContent:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->queryParameters:Ljava/util/Map;

    iget v1, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->mode:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mode"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "width"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateCRcodeRequest;->width:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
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
