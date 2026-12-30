.class public Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "PutBucketRefererRequest.java"


# instance fields
.field private final refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLcom/tencent/cos/xml/model/tag/RefererConfiguration$RefererType;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 50
    new-instance p1, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    .line 51
    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->setEnabled(Z)V

    .line 52
    invoke-virtual {p1, p3}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->setRefererType(Lcom/tencent/cos/xml/model/tag/RefererConfiguration$RefererType;)V

    const/4 p2, 0x0

    .line 53
    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->setAllowEmptyRefer(Z)V

    .line 54
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p1, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->domainList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 120
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->checkParameters()V

    .line 121
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->domainList:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->domainList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    :cond_0
    return-void
.end method

.method public getAllowEmptyRefer()Z
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->getAllowEmptyRefer()Z

    move-result v0

    return v0
.end method

.method public getEnabled()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 103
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

    .line 108
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "referer"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRefererType()Lcom/tencent/cos/xml/model/tag/RefererConfiguration$RefererType;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->getRefererType()Lcom/tencent/cos/xml/model/tag/RefererConfiguration$RefererType;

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

    .line 114
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    .line 115
    invoke-static {v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->toXml(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 114
    const-string v1, "application/xml"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->string(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method

.method public isNeedMD5()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setAllowEmptyRefer(Z)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->setAllowEmptyRefer(Z)V

    return-void
.end method

.method public setDomainList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/RefererConfiguration$Domain;",
            ">;)V"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->domainList:Ljava/util/List;

    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->setEnabled(Z)V

    return-void
.end method

.method public setRefererType(Lcom/tencent/cos/xml/model/tag/RefererConfiguration$RefererType;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRefererRequest;->refererConfiguration:Lcom/tencent/cos/xml/model/tag/RefererConfiguration;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/model/tag/RefererConfiguration;->setRefererType(Lcom/tencent/cos/xml/model/tag/RefererConfiguration$RefererType;)V

    return-void
.end method
