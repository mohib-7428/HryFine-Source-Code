.class public Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;
.super Lcom/tencent/cos/xml/model/object/ObjectRequest;
.source "PutObjectTaggingRequest.java"


# instance fields
.field private tagging:Lcom/tencent/cos/xml/model/tag/Tagging;

.field private versionId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    new-instance p1, Lcom/tencent/cos/xml/model/tag/Tagging;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/Tagging;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->tagging:Lcom/tencent/cos/xml/model/tag/Tagging;

    return-void
.end method


# virtual methods
.method public addTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->tagging:Lcom/tencent/cos/xml/model/tag/Tagging;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/Tagging;->tagSet:Lcom/tencent/cos/xml/model/tag/Tagging$TagSet;

    new-instance v1, Lcom/tencent/cos/xml/model/tag/Tagging$Tag;

    invoke-direct {v1, p1, p2}, Lcom/tencent/cos/xml/model/tag/Tagging$Tag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/tag/Tagging$TagSet;->addTag(Lcom/tencent/cos/xml/model/tag/Tagging$Tag;)V

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 68
    const-string v0, "PUT"

    return-object v0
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

    .line 73
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "tagging"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->versionId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "versionId"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->versionId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    :cond_0
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->tagging:Lcom/tencent/cos/xml/model/tag/Tagging;

    .line 85
    invoke-static {v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->toXml(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 84
    const-string v1, "application/xml"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->string(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method

.method public setVersionId(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/PutObjectTaggingRequest;->versionId:Ljava/lang/String;

    return-void
.end method
