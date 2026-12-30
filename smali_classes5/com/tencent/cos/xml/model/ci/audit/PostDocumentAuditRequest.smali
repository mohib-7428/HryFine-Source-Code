.class public Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;
.super Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;
.source "PostDocumentAuditRequest.java"


# instance fields
.field private final postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;-><init>(Ljava/lang/String;)V

    .line 56
    new-instance p1, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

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

    .line 122
    invoke-super {p0}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;->checkParameters()V

    .line 123
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;->object:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;->url:Ljava/lang/String;

    .line 124
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    :cond_0
    return-void
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 112
    const-string p1, "/document/auditing"

    return-object p1
.end method

.method public setBizType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->bizType:Ljava/lang/String;

    return-void
.end method

.method public setCallback(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->callback:Ljava/lang/String;

    return-void
.end method

.method public setConfig(Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    return-void
.end method

.method public setDataId(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;->dataId:Ljava/lang/String;

    return-void
.end method

.method public setDetectType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;->detectType:Ljava/lang/String;

    return-void
.end method

.method public setInput(Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    return-void
.end method

.method public setObject(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;->object:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;->type:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit$DocumentAuditInput;->url:Ljava/lang/String;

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

    .line 117
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostDocumentAuditRequest;->postDocumentAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostDocumentAudit;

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
