.class public Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;
.super Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;
.source "PostVideoAuditRequest.java"


# instance fields
.field private final postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;-><init>(Ljava/lang/String;)V

    .line 56
    new-instance p1, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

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

    .line 142
    invoke-super {p0}, Lcom/tencent/cos/xml/model/ci/audit/BasePostAuditRequest;->checkParameters()V

    .line 143
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;->object:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;->url:Ljava/lang/String;

    .line 144
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->snapshot:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;

    iget v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;->count:I

    return-void
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 132
    const-string p1, "/video/auditing"

    return-object p1
.end method

.method public setBizType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->bizType:Ljava/lang/String;

    return-void
.end method

.method public setCallback(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->callback:Ljava/lang/String;

    return-void
.end method

.method public setCallbackVersion(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->callbackVersion:Ljava/lang/String;

    return-void
.end method

.method public setConfig(Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    return-void
.end method

.method public setCount(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->snapshot:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;

    iput p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;->count:I

    return-void
.end method

.method public setDataId(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;->dataId:Ljava/lang/String;

    return-void
.end method

.method public setDetectContent(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iput p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->detectContent:I

    return-void
.end method

.method public setDetectType(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->detectType:Ljava/lang/String;

    return-void
.end method

.method public setInput(Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;

    return-void
.end method

.method public setMode(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->snapshot:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;->mode:Ljava/lang/String;

    return-void
.end method

.method public setObject(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;->object:Ljava/lang/String;

    return-void
.end method

.method public setTimeInterval(F)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 127
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditConf;->snapshot:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;

    iput p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;->timeInterval:F

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$VideoAuditInput;->url:Ljava/lang/String;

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

    .line 137
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostVideoAuditRequest;->postVideoAudit:Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;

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
