.class public Lcom/tencent/cos/xml/transfer/COSUploadTask;
.super Lcom/tencent/cos/xml/transfer/COSTransferTask;
.source "COSUploadTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;,
        Lcom/tencent/cos/xml/transfer/COSUploadTask$SimpleUploadTask;,
        Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;,
        Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "QCloudUpload"

.field private static final UPLOAD_CONCURRENT:I = 0x2

.field private static uploadTaskExecutor:Ljava/util/concurrent/ThreadPoolExecutor;


# instance fields
.field private mForceSimpleUpload:Z

.field private mMaxPartSize:J

.field private mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

.field private multipartUploadThreshold:J

.field private uploadLength:J

.field private uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

.field private verifyCRC64:Z


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 91
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    const v0, 0x7fffffff

    invoke-direct {v6, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v7, Lcom/tencent/cos/xml/transfer/COSTransferTask$TaskThreadFactory;

    const-string v0, "QCloudUpload-"

    const/16 v1, 0x8

    invoke-direct {v7, v0, v1}, Lcom/tencent/cos/xml/transfer/COSTransferTask$TaskThreadFactory;-><init>(Ljava/lang/String;I)V

    const/4 v1, 0x2

    const/4 v2, 0x2

    const-wide/16 v3, 0x5

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v8, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTaskExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public constructor <init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;)V
    .locals 2

    .line 113
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/ObjectRequest;)V

    const-wide/32 v0, 0x200000

    .line 99
    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->multipartUploadThreshold:J

    const-wide/32 v0, 0x100000

    .line 102
    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mMaxPartSize:J

    const/4 p1, 0x1

    .line 103
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->verifyCRC64:Z

    const/4 p1, 0x0

    .line 105
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mForceSimpleUpload:Z

    const-wide/16 v0, -0x1

    .line 110
    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    .line 114
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    return-void
.end method

.method static synthetic access$100(Lcom/tencent/cos/xml/transfer/COSUploadTask;)J
    .locals 2

    .line 84
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->getUploadLength()J

    move-result-wide v0

    return-wide v0
.end method

.method private buildPutObjectResult(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;)Lcom/tencent/cos/xml/model/object/PutObjectResult;
    .locals 2

    .line 284
    new-instance v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/object/PutObjectResult;-><init>()V

    .line 285
    iget v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->httpCode:I

    iput v1, v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;->httpCode:I

    .line 286
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->httpMessage:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;->httpMessage:Ljava/lang/String;

    .line 287
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->headers:Ljava/util/Map;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;->headers:Ljava/util/Map;

    .line 288
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->accessUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;->accessUrl:Ljava/lang/String;

    .line 289
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    iget-object v1, v1, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;->eTag:Ljava/lang/String;

    .line 290
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->getPicUploadResult()Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    move-result-object p1

    iput-object p1, v0, Lcom/tencent/cos/xml/model/object/PutObjectResult;->picUploadResult:Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    return-object v0
.end method

.method private getUploadLength()J
    .locals 2

    .line 312
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    return-wide v0
.end method

.method private isMultipartUploadLength()Z
    .locals 4

    .line 299
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->multipartUploadThreshold:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isMultipartUploadRequest()Z
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private shouldMultipartUpload()Z
    .locals 1

    .line 295
    iget-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mForceSimpleUpload:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->isMultipartUploadRequest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->isMultipartUploadLength()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 147
    invoke-super {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cancel()V

    .line 149
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->cancel()V

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    instance-of v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;

    if-eqz v1, :cond_1

    .line 154
    check-cast v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V

    :cond_1
    return-void
.end method

.method public cancel(Z)V
    .locals 1

    .line 160
    invoke-super {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cancel()V

    .line 162
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->cancel(Z)V

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    instance-of v0, p1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;

    if-eqz v0, :cond_1

    .line 167
    check-cast p1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V

    :cond_1
    return-void
.end method

.method protected checking()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 210
    invoke-super {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->checking()V

    .line 211
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$1;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$1;-><init>(Lcom/tencent/cos/xml/transfer/COSUploadTask;)V

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V

    .line 218
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getData()[B

    move-result-object v0

    .line 219
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getInputStream()Ljava/io/InputStream;

    .line 220
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object v1

    .line 221
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 222
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUrl()Ljava/net/URL;

    .line 223
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getStrData()Ljava/lang/String;

    move-result-object v3

    .line 224
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v4}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUrlUploadPolicy()Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    .line 226
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    if-nez v2, :cond_1

    if-nez v0, :cond_1

    if-eqz v3, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "Only support upload file path, uri, bytes array and string"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 231
    :cond_1
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 232
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 233
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 235
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_3

    .line 237
    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 240
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    goto/16 :goto_1

    .line 238
    :cond_2
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " read "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " failed, please check permission to read this file."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 236
    :cond_3
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " is directory."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 234
    :cond_4
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " is not exist."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_5
    if-eqz v2, :cond_7

    .line 242
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 244
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/tencent/qcloud/core/util/QCloudUtils;->doesUriFileExist(Landroid/net/Uri;Landroid/content/ContentResolver;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 247
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/tencent/qcloud/core/util/QCloudUtils;->getUriContentLength(Landroid/net/Uri;Landroid/content/ContentResolver;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    goto :goto_1

    .line 245
    :cond_6
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "uri "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not exist"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_7
    if-eqz v0, :cond_8

    .line 250
    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    goto :goto_1

    :cond_8
    if-eqz v3, :cond_9

    .line 252
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    .line 255
    :cond_9
    :goto_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->taskId:Ljava/lang/String;

    iget-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadLength:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "QCloudUpload"

    const-string v3, "checkout upload length=%d"

    invoke-static {v2, v0, v3, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected execute()Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 261
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->shouldMultipartUpload()Z

    move-result v0

    const-string v1, "QCloudUpload"

    if-eqz v0, :cond_0

    .line 262
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->taskId:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "start upload with multipart upload"

    invoke-static {v1, v0, v3, v2}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 263
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v7, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    .line 264
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->getUploadLength()J

    move-result-wide v8

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lbolts/CancellationTokenSource;J)V

    .line 265
    iget-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mMaxPartSize:J

    invoke-static {v0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->access$202(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;J)J

    .line 266
    iget-boolean v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->verifyCRC64:Z

    invoke-static {v0, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->access$302(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;Z)Z

    .line 267
    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    goto :goto_0

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->taskId:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->key:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "start upload with simple upload."

    invoke-static {v1, v0, v3, v2}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 270
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$SimpleUploadTask;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v7, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->getUploadLength()J

    move-result-wide v8

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/tencent/cos/xml/transfer/COSUploadTask$SimpleUploadTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lbolts/CancellationTokenSource;J)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    .line 272
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->mTransferMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    .line 273
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->taskId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->setTaskId(Ljava/lang/String;)V

    .line 275
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->upload(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object v0

    .line 276
    instance-of v1, v0, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    if-eqz v1, :cond_1

    .line 277
    check-cast v0, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->buildPutObjectResult(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;)Lcom/tencent/cos/xml/model/object/PutObjectResult;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method protected executor()Ljava/util/concurrent/Executor;
    .locals 1

    .line 124
    sget-object v0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTaskExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method forceSimpleUpload(Z)V
    .locals 0

    .line 204
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mForceSimpleUpload:Z

    return-void
.end method

.method public pause()V
    .locals 1

    .line 129
    invoke-super {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->pause()V

    .line 131
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->cancel()V

    :cond_0
    return-void
.end method

.method public pause(Z)V
    .locals 1

    .line 138
    invoke-super {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->pause()V

    .line 140
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->uploadTask:Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;->cancel(Z)V

    :cond_0
    return-void
.end method

.method setPartSize(J)V
    .locals 0

    .line 177
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->mMaxPartSize:J

    return-void
.end method

.method setSliceSizeThreshold(J)V
    .locals 0

    .line 195
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->multipartUploadThreshold:J

    return-void
.end method

.method setVerifyCRC64(Z)V
    .locals 0

    .line 186
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask;->verifyCRC64:Z

    return-void
.end method

.method protected tag()Ljava/lang/String;
    .locals 1

    .line 119
    const-string v0, "QCloudUpload"

    return-object v0
.end method
