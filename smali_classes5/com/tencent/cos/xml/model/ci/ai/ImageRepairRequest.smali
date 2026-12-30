.class public Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;
.super Lcom/tencent/cos/xml/model/ci/CiSaveLocalRequest;
.source "ImageRepairRequest.java"


# instance fields
.field public ciProcess:Ljava/lang/String;

.field public detectUrl:Ljava/lang/String;

.field public maskPic:Ljava/lang/String;

.field public maskPoly:Ljava/lang/String;

.field protected final objectKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 73
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/ci/CiSaveLocalRequest;-><init>()V

    .line 56
    const-string v0, "ImageRepair"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->ciProcess:Ljava/lang/String;

    .line 74
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/CiSaveLocalRequest;->bucket:Ljava/lang/String;

    .line 75
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->objectKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 103
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 91
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->objectKey:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const-string v0, "/"

    if-eqz p1, :cond_0

    return-object v0

    .line 94
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->objectKey:Ljava/lang/String;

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

    .line 81
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ci-process"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->ciProcess:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->detectUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "detect-url"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->detectUrl:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "maskPic"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->maskPic:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "maskPoly"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/ImageRepairRequest;->maskPoly:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    invoke-super {p0}, Lcom/tencent/cos/xml/model/ci/CiSaveLocalRequest;->getQueryString()Ljava/util/Map;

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
