.class public Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;
.super Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;
.source "PostWebPageAuditRequest.java"


# instance fields
.field private final postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;-><init>(Ljava/lang/String;)V

    .line 57
    new-instance p1, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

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

    .line 108
    invoke-super {p0}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;->checkParameters()V

    .line 109
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;->url:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 112
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;->detectType:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    return-void
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 98
    const-string p1, "/webpage/auditing"

    return-object p1
.end method

.method public setCallback(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 88
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;->callback:Ljava/lang/String;

    return-void
.end method

.method public setConfig(Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;

    return-void
.end method

.method public setDetectType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;->detectType:Ljava/lang/String;

    return-void
.end method

.method public setInput(Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;

    return-void
.end method

.method public setReturnHighlightHtml(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;

    iput-boolean p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit$WebPageAuditConf;->returnHighlightHtml:Z

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;->url:Ljava/lang/String;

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

    .line 103
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostWebPageAuditRequest;->postWebPageAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostWebPageAudit;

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
