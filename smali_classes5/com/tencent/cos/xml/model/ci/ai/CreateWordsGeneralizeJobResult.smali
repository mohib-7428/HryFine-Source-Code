.class public final Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "CreateWordsGeneralizeJobResult.java"


# instance fields
.field public createWordsGeneralizeJobResponse:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJobResponse;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlResult;-><init>()V

    return-void
.end method


# virtual methods
.method public parseResponseBody(Lcom/tencent/qcloud/core/http/HttpResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;,
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 45
    invoke-super {p0, p1}, Lcom/tencent/cos/xml/model/CosXmlResult;->parseResponseBody(Lcom/tencent/qcloud/core/http/HttpResponse;)V

    .line 46
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    const-class v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJobResponse;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->fromXml(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJobResponse;

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobResult;->createWordsGeneralizeJobResponse:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJobResponse;

    return-void
.end method
