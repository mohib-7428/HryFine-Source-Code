.class public Lcom/tencent/cos/xml/model/bucket/GetBucketObjectVersionsResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "GetBucketObjectVersionsResult.java"


# instance fields
.field public listVersionResult:Lcom/tencent/cos/xml/model/tag/ListVersionResult;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    .line 43
    new-instance v0, Lcom/tencent/cos/xml/model/tag/ListVersionResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/ListVersionResult;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/bucket/GetBucketObjectVersionsResult;->listVersionResult:Lcom/tencent/cos/xml/model/tag/ListVersionResult;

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

    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/GetBucketObjectVersionsResult;->listVersionResult:Lcom/tencent/cos/xml/model/tag/ListVersionResult;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/transfer/XmlParser;->parseGetBucketObjectVersionsResult(Ljava/io/InputStream;Lcom/tencent/cos/xml/model/tag/ListVersionResult;)V

    return-void
.end method
