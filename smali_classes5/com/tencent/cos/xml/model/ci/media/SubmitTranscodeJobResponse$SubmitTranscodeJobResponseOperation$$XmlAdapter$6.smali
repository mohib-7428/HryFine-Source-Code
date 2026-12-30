.class Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter$6;
.super Ljava/lang/Object;
.source "SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter.java"

# interfaces
.implements Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder<",
        "Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter;


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter$6;->this$0:Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fromXml(Lorg/xmlpull/v1/XmlPullParser;Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 66
    iget-object p3, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;->watermarkTemplateId:Ljava/util/List;

    if-nez p3, :cond_0

    .line 67
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;->watermarkTemplateId:Ljava/util/List;

    .line 69
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p3

    :goto_0
    const/4 v0, 0x1

    if-eq p3, v0, :cond_4

    const/4 v0, 0x2

    if-eq p3, v0, :cond_2

    const/4 v0, 0x3

    if-eq p3, v0, :cond_1

    goto :goto_1

    .line 78
    :cond_1
    const-string p3, "WatermarkTemplateId"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    return-void

    .line 73
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 74
    iget-object p3, p2, Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;->watermarkTemplateId:Ljava/util/List;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    :cond_3
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p3

    goto :goto_0

    :cond_4
    return-void
.end method

.method public bridge synthetic fromXml(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 61
    check-cast p2, Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation$$XmlAdapter$6;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Lcom/tencent/cos/xml/model/ci/media/SubmitTranscodeJobResponse$SubmitTranscodeJobResponseOperation;Ljava/lang/String;)V

    return-void
.end method
