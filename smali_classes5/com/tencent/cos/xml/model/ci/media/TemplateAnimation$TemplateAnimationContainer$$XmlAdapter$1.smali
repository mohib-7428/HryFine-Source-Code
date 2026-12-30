.class Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter$1;
.super Ljava/lang/Object;
.source "TemplateAnimation$TemplateAnimationContainer$$XmlAdapter.java"

# interfaces
.implements Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/qcloudxml/core/ChildElementBinder<",
        "Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter;


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter$1;->this$0:Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fromXml(Lorg/xmlpull/v1/XmlPullParser;Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 22
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 23
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;->format:Ljava/lang/String;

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

    .line 17
    check-cast p2, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer$$XmlAdapter$1;->fromXml(Lorg/xmlpull/v1/XmlPullParser;Lcom/tencent/cos/xml/model/ci/media/TemplateAnimation$TemplateAnimationContainer;Ljava/lang/String;)V

    return-void
.end method
