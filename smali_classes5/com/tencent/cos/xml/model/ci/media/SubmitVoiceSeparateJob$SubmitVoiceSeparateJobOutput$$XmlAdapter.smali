.class public Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;",
        ">;"
    }
.end annotation


# instance fields
.field private childElementBinders:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder<",
            "Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 16
    invoke-direct {p0}, Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;-><init>()V

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    .line 17
    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$1;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$1;-><init>(Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;)V

    const-string v2, "Region"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$2;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$2;-><init>(Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;)V

    const-string v2, "Bucket"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$3;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$3;-><init>(Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;)V

    const-string v2, "Object"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$4;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter$4;-><init>(Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;)V

    const-string v2, "AuObject"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 58
    new-instance v0, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;-><init>()V

    .line 59
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    :goto_0
    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    goto :goto_2

    :cond_0
    if-nez p2, :cond_1

    .line 71
    const-string v1, "Output"

    goto :goto_1

    :cond_1
    move-object v1, p2

    .line 72
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    .line 63
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 64
    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    .line 66
    invoke-interface {v1, p1, v0, v2}, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    :cond_3
    :goto_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public bridge synthetic fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;

    move-result-object p1

    return-object p1
.end method

.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;Ljava/lang/String;)V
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

    .line 89
    const-string p3, "Output"

    .line 90
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 91
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->region:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 92
    const-string v1, "Region"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 93
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->region:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 94
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 96
    :cond_2
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->bucket:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 97
    const-string v1, "Bucket"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 98
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->bucket:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 99
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 101
    :cond_3
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->object:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 102
    const-string v1, "Object"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 103
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->object:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 104
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 106
    :cond_4
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->auObject:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 107
    const-string v1, "AuObject"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 108
    iget-object p2, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;->auObject:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 109
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 111
    :cond_5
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

    .line 13
    check-cast p2, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;Ljava/lang/String;)V

    return-void
.end method
