.class Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;
.super Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;
.source "UploadPartsTask.java"


# instance fields
.field private currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

.field private volatile httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

.field private mPartNumber:I

.field private mStartPointer:J


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;JJILjava/lang/String;)V
    .locals 0

    .line 183
    invoke-direct/range {p0 .. p8}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;JJILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;)J
    .locals 2

    .line 167
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    return-wide v0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mCosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    invoke-interface {v0, v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    :cond_0
    return-void
.end method

.method public cancel(Z)V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mCosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    invoke-interface {v0, v1, p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    :cond_0
    return-void
.end method

.method public upload()Ljava/util/Set;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 192
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mOffset:J

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    .line 193
    iget v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartNumber:I

    iput v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mPartNumber:I

    .line 195
    :goto_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mOffset:J

    iget-wide v4, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mSize:J

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 197
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mMaxPartSize:J

    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mOffset:J

    iget-wide v4, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mSize:J

    add-long/2addr v2, v4

    iget-wide v4, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 198
    iget v5, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mPartNumber:I

    iget-wide v6, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    move-object v4, p0

    move-wide v8, v0

    invoke-virtual/range {v4 .. v9}, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->getUploadRequest(IJJ)Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    .line 199
    new-instance v3, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;

    invoke-direct {v3, p0}, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;-><init>(Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;)V

    invoke-virtual {v2, v3}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V

    .line 205
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mCosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->currentUploadPartRequest:Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    invoke-interface {v2, v3}, Lcom/tencent/cos/xml/crypto/COSDirect;->uploadPart(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;

    move-result-object v2

    .line 206
    iget-object v5, v2, Lcom/tencent/cos/xml/model/object/UploadPartResult;->eTag:Ljava/lang/String;

    .line 207
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->taskId:Ljava/lang/String;

    iget v3, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mPartNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "QCloudUpload"

    const-string v6, "upload part %d, etag=%s"

    invoke-static {v4, v2, v6, v3}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 208
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 211
    new-instance v2, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;

    iget v6, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mPartNumber:I

    iget-wide v7, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    move-object v4, v2

    move-wide v9, v0

    invoke-direct/range {v4 .. v10}, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;-><init>(Ljava/lang/String;IJJ)V

    .line 213
    iget-wide v3, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    add-long/2addr v3, v0

    iput-wide v3, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mStartPointer:J

    .line 214
    iget v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mPartNumber:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mPartNumber:I

    .line 215
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->uploadParts:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 209
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->ETAG_NOT_FOUND:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-direct {v0, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(Lcom/tencent/cos/xml/common/ClientErrorCode;)V

    throw v0

    .line 217
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->uploadParts:Ljava/util/Set;

    return-object v0
.end method
