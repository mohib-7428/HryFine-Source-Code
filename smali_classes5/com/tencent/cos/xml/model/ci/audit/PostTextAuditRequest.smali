.class public Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;
.super Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;
.source "PostTextAuditRequest.java"


# instance fields
.field protected final postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;-><init>(Ljava/lang/String;)V

    .line 53
    new-instance p1, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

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

    .line 124
    invoke-super {p0}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;->checkParameters()V

    .line 125
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->object:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->url:Ljava/lang/String;

    .line 126
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->content:Ljava/lang/String;

    .line 127
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    :cond_0
    return-void
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 114
    const-string p1, "/text/auditing"

    return-object p1
.end method

.method public setBizType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;->bizType:Ljava/lang/String;

    return-void
.end method

.method public setCallback(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;->callback:Ljava/lang/String;

    return-void
.end method

.method public setCallbackVersion(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 109
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;->callbackVersion:Ljava/lang/String;

    return-void
.end method

.method public setConfig(Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->content:Ljava/lang/String;

    return-void
.end method

.method public setDataId(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->dataId:Ljava/lang/String;

    return-void
.end method

.method public setDetectType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 94
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;->detectType:Ljava/lang/String;

    return-void
.end method

.method public setInput(Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    return-void
.end method

.method public setObject(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->object:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;->url:Ljava/lang/String;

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

    .line 119
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditRequest;->postTextAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;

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
