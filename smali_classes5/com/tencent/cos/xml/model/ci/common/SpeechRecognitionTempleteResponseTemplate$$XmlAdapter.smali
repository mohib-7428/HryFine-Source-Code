.class public Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "SpeechRecognitionTempleteResponseTemplate$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;",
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
            "Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;",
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

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    .line 17
    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$1;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$1;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "TemplateId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$2;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$2;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "Name"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$3;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$3;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "BucketId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$4;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$4;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "Category"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$5;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$5;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "Tag"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$6;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$6;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "UpdateTime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$7;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$7;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "CreateTime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$8;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter$8;-><init>(Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;)V

    const-string v2, "SpeechRecognition"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 93
    new-instance v0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;-><init>()V

    .line 94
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

    .line 106
    const-string v1, "SpeechRecognitionTempleteResponseTemplate"

    goto :goto_1

    :cond_1
    move-object v1, p2

    .line 107
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    .line 98
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 99
    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    .line 101
    invoke-interface {v1, p1, v0, v2}, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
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
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;

    move-result-object p1

    return-object p1
.end method

.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;Ljava/lang/String;)V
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

    .line 123
    const-string p3, "SpeechRecognitionTempleteResponseTemplate"

    .line 124
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 125
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->templateId:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 126
    const-string v1, "TemplateId"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 127
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->templateId:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 128
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 130
    :cond_2
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->name:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 131
    const-string v1, "Name"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 132
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->name:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 133
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 135
    :cond_3
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->bucketId:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 136
    const-string v1, "BucketId"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 137
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->bucketId:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 138
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 140
    :cond_4
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->category:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 141
    const-string v1, "Category"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 142
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->category:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 143
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 145
    :cond_5
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->tag:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 146
    const-string v1, "Tag"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 147
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->tag:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 148
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 150
    :cond_6
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->updateTime:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 151
    const-string v1, "UpdateTime"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 152
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->updateTime:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 153
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 155
    :cond_7
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->createTime:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 156
    const-string v1, "CreateTime"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 157
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->createTime:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 158
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 160
    :cond_8
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->speechRecognition:Lcom/tencent/cos/xml/model/ci/common/SpeechRecognition;

    if-eqz v1, :cond_9

    .line 161
    iget-object p2, p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;->speechRecognition:Lcom/tencent/cos/xml/model/ci/common/SpeechRecognition;

    const-string v1, "SpeechRecognition"

    invoke-static {p1, p2, v1}, Lcom/tencent/qcloud/qcloudxml/core/QCloudXml;->toXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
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

    .line 13
    check-cast p2, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/common/SpeechRecognitionTempleteResponseTemplate;Ljava/lang/String;)V

    return-void
.end method
