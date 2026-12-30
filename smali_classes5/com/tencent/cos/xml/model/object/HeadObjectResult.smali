.class public final Lcom/tencent/cos/xml/model/object/HeadObjectResult;
.super Lcom/tencent/cos/xml/model/CosXmlResult;
.source "HeadObjectResult.java"


# instance fields
.field public cosObjectType:Ljava/lang/String;

.field public cosStorageClass:Ljava/lang/String;

.field public eTag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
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

    .line 47
    invoke-super {p0, p1}, Lcom/tencent/cos/xml/model/CosXmlResult;->parseResponseBody(Lcom/tencent/qcloud/core/http/HttpResponse;)V

    .line 48
    const-string/jumbo v0, "x-cos-object-type"

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/HttpResponse;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/model/object/HeadObjectResult;->cosObjectType:Ljava/lang/String;

    .line 49
    const-string/jumbo v0, "x-cos-storage-class"

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/HttpResponse;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/model/object/HeadObjectResult;->cosStorageClass:Ljava/lang/String;

    .line 51
    const-string v0, "ETag"

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/HttpResponse;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/HeadObjectResult;->eTag:Ljava/lang/String;

    return-void
.end method
