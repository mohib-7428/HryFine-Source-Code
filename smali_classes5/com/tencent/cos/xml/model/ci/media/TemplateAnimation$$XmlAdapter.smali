.class public Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "TemplateAnimation$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;",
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
.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;Ljava/lang/String;)V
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
    const-string p3, "Request"

    .line 18
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 19
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->tag:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 20
    const-string v1, "Tag"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 21
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->tag:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 22
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 24
    :cond_2
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->name:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 25
    const-string v1, "Name"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 26
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->name:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 27
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 29
    :cond_3
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->container:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;

    if-eqz v1, :cond_4

    .line 30
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->container:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;

    const-string v2, "Container"

    invoke-static {p1, v1, v2}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    :cond_4
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->video:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationVideo;

    if-eqz v1, :cond_5

    .line 33
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->video:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationVideo;

    const-string v2, "Video"

    invoke-static {p1, v1, v2}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    :cond_5
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->timeInterval:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationTimeInterval;

    if-eqz v1, :cond_6

    .line 36
    iget-object p2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;->timeInterval:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationTimeInterval;

    const-string v1, "TimeInterval"

    invoke-static {p1, p2, v1}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    :cond_6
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
    check-cast p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation;Ljava/lang/String;)V

    return-void
.end method
