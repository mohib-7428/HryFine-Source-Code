.class public Lcom/tencent/cos/xml/model/bucket/ListBucketInventoryResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "ListBucketInventoryResult.java"


# instance fields
.field public listInventoryConfiguration:Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    .line 43
    new-instance v0, Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/bucket/ListBucketInventoryResult;->listInventoryConfiguration:Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;

    return-void
.end method


# virtual methods
.method public printResult()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/ListBucketInventoryResult;->listInventoryConfiguration:Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;->toString()Ljava/lang/String;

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

    .line 47
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/ListBucketInventoryResult;->listInventoryConfiguration:Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/transfer/XmlParser;->parseListInventoryConfiguration(Ljava/io/InputStream;Lcom/tencent/cos/xml/model/tag/ListInventoryConfiguration;)V

    return-void
.end method
