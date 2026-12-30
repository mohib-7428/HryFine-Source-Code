.class public Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;
.super Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter;
.source "UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/qcloudxml/core/IXmlAdapter<",
        "Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;",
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
            "Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;",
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

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    .line 17
    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$1;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$1;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "State"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$2;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$2;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "Event"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$3;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$3;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "ResultFormat"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$4;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$4;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "Type"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$5;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$5;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "Url"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$6;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$6;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "MqMode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$7;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$7;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "MqRegion"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    new-instance v1, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$8;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter$8;-><init>(Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;)V

    const-string v2, "MqName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;-><init>()V

    .line 95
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

    .line 107
    const-string v1, "NotifyConfig"

    goto :goto_1

    :cond_1
    move-object v1, p2

    .line 108
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    .line 99
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 100
    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->childElementBinders:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    .line 102
    invoke-interface {v1, p1, v0, v2}, Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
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
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;

    move-result-object p1

    return-object p1
.end method

.method public toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;Ljava/lang/String;)V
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

    .line 125
    const-string p3, "NotifyConfig"

    .line 126
    :cond_1
    const-string v0, ""

    invoke-interface {p1, v0, p3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 127
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->state:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 128
    const-string v1, "State"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 129
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->state:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 130
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 132
    :cond_2
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->event:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 133
    const-string v1, "Event"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 134
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->event:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 135
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 137
    :cond_3
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->resultFormat:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 138
    const-string v1, "ResultFormat"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 139
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->resultFormat:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 140
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 142
    :cond_4
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->type:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 143
    const-string v1, "Type"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 144
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->type:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 145
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 147
    :cond_5
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->url:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 148
    const-string v1, "Url"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 149
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->url:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 150
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 152
    :cond_6
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->mqMode:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 153
    const-string v1, "MqMode"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 154
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->mqMode:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 155
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 157
    :cond_7
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->mqRegion:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 158
    const-string v1, "MqRegion"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 159
    iget-object v2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->mqRegion:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 160
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 162
    :cond_8
    iget-object v1, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->mqName:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 163
    const-string v1, "MqName"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 164
    iget-object p2, p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;->mqName:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 165
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 167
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
    check-cast p2, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig$$XmlAdapter;->toXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/tencent/cos/xml/model/ci/media/UpdateMediaQueue$UpdateMediaQueueNotifyConfig;Ljava/lang/String;)V

    return-void
.end method
