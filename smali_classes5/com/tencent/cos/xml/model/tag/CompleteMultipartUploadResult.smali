.class public Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;
.super Ljava/lang/Object;
.source "CompleteMultipartUploadResult.java"


# instance fields
.field public callbackResult:Lcom/tencent/cos/xml/model/tag/CallbackResult;

.field public eTag:Ljava/lang/String;

.field public imageInfo:Lcom/tencent/cos/xml/model/tag/pic/ImageInfo;

.field public key:Ljava/lang/String;

.field public location:Ljava/lang/String;

.field public processResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/pic/PicObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOriginInfo()Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;
    .locals 2

    .line 63
    new-instance v0, Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;-><init>()V

    .line 64
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->location:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;->location:Ljava/lang/String;

    .line 65
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->key:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;->key:Ljava/lang/String;

    .line 66
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;->etag:Ljava/lang/String;

    .line 67
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->imageInfo:Lcom/tencent/cos/xml/model/tag/pic/ImageInfo;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;->imageInfo:Lcom/tencent/cos/xml/model/tag/pic/ImageInfo;

    return-object v0
.end method

.method public getPicUploadResult()Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;
    .locals 2

    .line 72
    new-instance v0, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;-><init>()V

    .line 73
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->processResults:Ljava/util/List;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;->processResults:Ljava/util/List;

    .line 74
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->getOriginInfo()Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;->originalInfo:Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;

    return-object v0
.end method
