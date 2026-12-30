.class public Lcom/tencent/cos/xml/model/bucket/ListBucketVersionsResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "ListBucketVersionsResult.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public listBucketVersions:Lcom/tencent/cos/xml/model/tag/ListBucketVersions;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    .line 44
    new-instance v0, Lcom/tencent/cos/xml/model/tag/ListBucketVersions;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/ListBucketVersions;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/bucket/ListBucketVersionsResult;->listBucketVersions:Lcom/tencent/cos/xml/model/tag/ListBucketVersions;

    return-void
.end method


# virtual methods
.method public printResult()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/ListBucketVersionsResult;->listBucketVersions:Lcom/tencent/cos/xml/model/tag/ListBucketVersions;

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/ListBucketVersions;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 56
    :cond_0
    invoke-super {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;->printResult()Ljava/lang/String;

    move-result-object v0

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

    .line 48
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/ListBucketVersionsResult;->listBucketVersions:Lcom/tencent/cos/xml/model/tag/ListBucketVersions;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/transfer/XmlParser;->parseListBucketVersions(Ljava/io/InputStream;Lcom/tencent/cos/xml/model/tag/ListBucketVersions;)V

    return-void
.end method
