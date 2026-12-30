.class public Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;
.super Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;
.source "PostImagesAuditRequest.java"


# instance fields
.field private final postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;-><init>(Ljava/lang/String;)V

    .line 54
    new-instance p1, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    return-void
.end method


# virtual methods
.method public addImage(Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->input:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public checkParameters()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 110
    invoke-super {p0}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;->checkParameters()V

    .line 111
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->input:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->input:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    :cond_0
    return-void
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 100
    const-string p1, "/image/auditing"

    return-object p1
.end method

.method public setAsync(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->async:I

    return-void
.end method

.method public setBizType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->bizType:Ljava/lang/String;

    return-void
.end method

.method public setCallback(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->callback:Ljava/lang/String;

    return-void
.end method

.method public setConfig(Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    return-void
.end method

.method public setDetectType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->detectType:Ljava/lang/String;

    return-void
.end method

.method public setFreeze(Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf$Freeze;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->freeze:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf$Freeze;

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

    .line 105
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImagesAuditRequest;->postImagesAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit;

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
