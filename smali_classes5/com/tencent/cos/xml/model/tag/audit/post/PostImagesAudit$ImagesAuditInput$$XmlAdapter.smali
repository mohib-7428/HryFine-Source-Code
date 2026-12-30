.class public Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "PostImagesAudit$ImagesAuditInput$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    :cond_0
    if-nez p3, :cond_1

    .line 17
    const-string p3, "Input"

    .line 18
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 19
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->content:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 20
    const-string v1, "Content"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 21
    iget-object v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->content:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 22
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 24
    :cond_2
    iget v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->interval:I

    if-eqz v1, :cond_3

    .line 25
    const-string v1, "Interval"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 26
    iget v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->interval:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 27
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 29
    :cond_3
    iget v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->maxFrames:I

    if-eqz v1, :cond_4

    .line 30
    const-string v1, "MaxFrames"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 31
    iget v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->maxFrames:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 32
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 34
    :cond_4
    const-string v1, "LargeImageDetect"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 35
    iget v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->largeImageDetect:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 36
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 37
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->encryption:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditEncryption;

    if-eqz v1, :cond_5

    .line 38
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->encryption:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditEncryption;

    const-string v2, "Encryption"

    invoke-static {p1, v1, v2}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    :cond_5
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->object:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 41
    const-string v1, "Object"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 42
    iget-object v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->object:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 43
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 45
    :cond_6
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->url:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 46
    const-string v1, "Url"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 47
    iget-object v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->url:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 48
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 50
    :cond_7
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->dataId:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 51
    const-string v1, "DataId"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 52
    iget-object v2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->dataId:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 53
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 55
    :cond_8
    iget-object v1, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->userInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditUserInfo;

    if-eqz v1, :cond_9

    .line 56
    iget-object p2, p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;->userInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditUserInfo;

    const-string v1, "UserInfo"

    invoke-static {p1, p2, v1}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    :cond_9
    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public bridge synthetic toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    check-cast p2, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/tag/audit/post/PostImagesAudit$ImagesAuditInput;Ljava/lang/String;)V

    return-void
.end method
