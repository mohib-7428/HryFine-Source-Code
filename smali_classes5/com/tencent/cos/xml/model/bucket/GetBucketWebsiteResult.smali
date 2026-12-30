.class public Lcom/tencent/cos/xml/model/bucket/GetBucketWebsiteResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "GetBucketWebsiteResult.java"


# instance fields
.field public websiteConfiguration:Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    .line 46
    new-instance v0, Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/bucket/GetBucketWebsiteResult;->websiteConfiguration:Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;

    return-void
.end method


# virtual methods
.method public printResult()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/GetBucketWebsiteResult;->websiteConfiguration:Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-super {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;->printResult()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method protected xmlParser(Lcom/tencent/qcloud/core/http/HttpResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/GetBucketWebsiteResult;->websiteConfiguration:Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/transfer/XmlParser;->parseWebsiteConfig(Ljava/io/InputStream;Lcom/tencent/cos/xml/model/tag/WebsiteConfiguration;)V

    return-void
.end method
