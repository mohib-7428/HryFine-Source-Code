.class public Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;",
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
            "Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;",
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

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    .line 17
    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$1;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$1;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Codec"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$2;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$2;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Width"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$3;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$3;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Height"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$4;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$4;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Fps"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$5;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$5;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Remove"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$6;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$6;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Profile"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$7;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$7;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Bitrate"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$8;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$8;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Crf"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$9;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$9;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Gop"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$10;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$10;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Preset"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$11;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$11;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Bufsize"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$12;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$12;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Maxrate"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$13;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$13;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Pixfmt"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$14;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$14;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "LongShortMode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$15;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$15;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Rotate"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$16;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$16;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Roi"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$17;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$17;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Crop"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$18;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter$18;-><init>(Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;)V

    const-string v2, "Interlaced"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 184
    new-instance v0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;-><init>()V

    .line 185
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

    .line 197
    const-string v1, "Video"

    goto :goto_1

    :cond_1
    move-object v1, p2

    .line 198
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    .line 189
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 190
    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    .line 192
    invoke-interface {v1, p1, v0, v2}, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;Ljava/lang/String;)V

    .line 203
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
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;

    move-result-object p1

    return-object p1
.end method

.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;Ljava/lang/String;)V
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

    .line 214
    const-string p3, "Video"

    .line 215
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 216
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->codec:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 217
    const-string v1, "Codec"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 218
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->codec:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 219
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 221
    :cond_2
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->width:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 222
    const-string v1, "Width"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 223
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->width:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 224
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 226
    :cond_3
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->height:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 227
    const-string v1, "Height"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 228
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->height:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 229
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 231
    :cond_4
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->fps:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 232
    const-string v1, "Fps"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 233
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->fps:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 234
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 236
    :cond_5
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->remove:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 237
    const-string v1, "Remove"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 238
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->remove:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 239
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 241
    :cond_6
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->profile:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 242
    const-string v1, "Profile"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 243
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->profile:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 244
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 246
    :cond_7
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->bitrate:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 247
    const-string v1, "Bitrate"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 248
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->bitrate:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 249
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 251
    :cond_8
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->crf:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 252
    const-string v1, "Crf"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 253
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->crf:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 254
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 256
    :cond_9
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->gop:Ljava/lang/String;

    if-eqz v1, :cond_a

    .line 257
    const-string v1, "Gop"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 258
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->gop:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 259
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 261
    :cond_a
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->preset:Ljava/lang/String;

    if-eqz v1, :cond_b

    .line 262
    const-string v1, "Preset"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 263
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->preset:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 264
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 266
    :cond_b
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->bufsize:Ljava/lang/String;

    if-eqz v1, :cond_c

    .line 267
    const-string v1, "Bufsize"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 268
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->bufsize:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 269
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 271
    :cond_c
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->maxrate:Ljava/lang/String;

    if-eqz v1, :cond_d

    .line 272
    const-string v1, "Maxrate"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 273
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->maxrate:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 274
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 276
    :cond_d
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->pixfmt:Ljava/lang/String;

    if-eqz v1, :cond_e

    .line 277
    const-string v1, "Pixfmt"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 278
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->pixfmt:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 279
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 281
    :cond_e
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->longShortMode:Ljava/lang/String;

    if-eqz v1, :cond_f

    .line 282
    const-string v1, "LongShortMode"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 283
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->longShortMode:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 284
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 286
    :cond_f
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->rotate:Ljava/lang/String;

    if-eqz v1, :cond_10

    .line 287
    const-string v1, "Rotate"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 288
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->rotate:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 289
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 291
    :cond_10
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->roi:Ljava/lang/String;

    if-eqz v1, :cond_11

    .line 292
    const-string v1, "Roi"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 293
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->roi:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 294
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 296
    :cond_11
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->crop:Ljava/lang/String;

    if-eqz v1, :cond_12

    .line 297
    const-string v1, "Crop"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 298
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->crop:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 299
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 301
    :cond_12
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->interlaced:Ljava/lang/String;

    if-eqz v1, :cond_13

    .line 302
    const-string v1, "Interlaced"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 303
    iget-object p2, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;->interlaced:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 304
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 306
    :cond_13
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
    check-cast p2, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/TemplateTranscode$TemplateTranscodeVideo;Ljava/lang/String;)V

    return-void
.end method
