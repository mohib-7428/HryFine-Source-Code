.class public final Lcom/tencent/cos/xml/model/object/GetObjectTaggingResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "GetObjectTaggingResult.java"


# instance fields
.field public tagging:Lcom/tencent/cos/xml/model/tag/Tagging;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    .line 43
    new-instance v0, Lcom/tencent/cos/xml/model/tag/Tagging;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/Tagging;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectTaggingResult;->tagging:Lcom/tencent/cos/xml/model/tag/Tagging;

    return-void
.end method


# virtual methods
.method protected xmlParser(Lcom/tencent/qcloud/core/http/HttpResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectTaggingResult;->tagging:Lcom/tencent/cos/xml/model/tag/Tagging;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/transfer/XmlParser;->parseTagging(Ljava/io/InputStream;Lcom/tencent/cos/xml/model/tag/Tagging;)V

    return-void
.end method
