.class public Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "DescribeDocProcessBucketsResult.java"


# instance fields
.field public describeDocProcessBuckets:Lcom/tencent/cos/xml/model/tag/DescribeDocProcessBuckets;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    return-void
.end method


# virtual methods
.method public parseResponseBody(Lcom/tencent/qcloud/core/http/HttpResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 24
    invoke-super {p0, p1}, Lcom/tencent/cos/xml/model/CosXmlResult;->parseResponseBody(Lcom/tencent/qcloud/core/http/HttpResponse;)V

    .line 25
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    const-class v0, Lcom/tencent/cos/xml/model/tag/DescribeDocProcessBuckets;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->fromXml(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/tag/DescribeDocProcessBuckets;

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/DescribeDocProcessBucketsResult;->describeDocProcessBuckets:Lcom/tencent/cos/xml/model/tag/DescribeDocProcessBuckets;

    return-void
.end method
