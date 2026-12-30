.class public Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "PostNoiseReduction$PostNoiseReductionOperation$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;",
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
.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;Ljava/lang/String;)V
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

    .line 18
    const-string p3, "Operation"

    .line 19
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 20
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->templateId:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 21
    const-string v1, "TemplateId"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 22
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->templateId:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 23
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 25
    :cond_2
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->noiseReduction:Lcom/tencent/cos/xml/model/ci/common/NoiseReduction;

    if-eqz v1, :cond_3

    .line 26
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->noiseReduction:Lcom/tencent/cos/xml/model/ci/common/NoiseReduction;

    const-string v2, "NoiseReduction"

    invoke-static {p1, v1, v2}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    :cond_3
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->jobLevel:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 29
    const-string v1, "JobLevel"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 30
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->jobLevel:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 31
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 33
    :cond_4
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->userData:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 34
    const-string v1, "UserData"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 35
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->userData:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 36
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 38
    :cond_5
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->output:Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOutput;

    if-eqz v1, :cond_6

    .line 39
    iget-object p2, p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;->output:Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOutput;

    const-string v1, "Output"

    invoke-static {p1, p2, v1}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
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
    check-cast p2, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;Ljava/lang/String;)V

    return-void
.end method
