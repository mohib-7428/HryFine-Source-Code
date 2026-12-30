.class Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;
.super Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;
.source "COSUploadTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/transfer/COSUploadTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MultipartUploadTask"
.end annotation


# instance fields
.field private bucket:Ljava/lang/String;

.field private volatile completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

.field private cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

.field private volatile initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

.field private key:Ljava/lang/String;

.field private volatile listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

.field private volatile listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

.field private mCryptoContext:Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

.field private mMaxPartSize:J

.field private mUploadId:Ljava/lang/String;

.field private region:Ljava/lang/String;

.field private uploadParts:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;",
            ">;"
        }
    .end annotation
.end field

.field private uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

.field private verifyCRC64:Z


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lbolts/CancellationTokenSource;J)V
    .locals 0

    .line 426
    invoke-direct/range {p0 .. p5}, Lcom/tencent/cos/xml/transfer/COSUploadTask$BaseUploadTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lbolts/CancellationTokenSource;J)V

    const-wide/32 p3, 0x100000

    .line 420
    iput-wide p3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mMaxPartSize:J

    const/4 p1, 0x1

    .line 421
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->verifyCRC64:Z

    .line 427
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    .line 428
    new-instance p1, Lbolts/TaskCompletionSource;

    invoke-direct {p1}, Lbolts/TaskCompletionSource;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->tcs:Lbolts/TaskCompletionSource;

    .line 429
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    .line 430
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->region:Ljava/lang/String;

    .line 431
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getCosPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    .line 432
    new-instance p1, Ljava/util/TreeSet;

    new-instance p2, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$1;

    invoke-direct {p2, p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$1;-><init>(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V

    invoke-direct {p1, p2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    .line 440
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->getCosService()Lcom/tencent/cos/xml/CosXmlSimpleService;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    return-void
.end method

.method private abort()V
    .locals 4

    .line 530
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 531
    new-instance v0, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setRegion(Ljava/lang/String;)V

    .line 533
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$2;

    invoke-direct {v2, p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$2;-><init>(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V

    invoke-virtual {v1, v0, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->abortMultiUploadAsync(Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V
    .locals 0

    .line 400
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->abort()V

    return-void
.end method

.method static synthetic access$202(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;J)J
    .locals 0

    .line 400
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mMaxPartSize:J

    return-wide p1
.end method

.method static synthetic access$302(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;Z)Z
    .locals 0

    .line 400
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->verifyCRC64:Z

    return p1
.end method

.method static synthetic access$400(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;Ljava/lang/String;)J
    .locals 0

    .line 400
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->parseInitiatedDate(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method private assetNotNull(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    if-eqz p1, :cond_0

    return-void

    .line 870
    :cond_0
    new-instance p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v0, Lcom/tencent/cos/xml/common/ClientErrorCode;->INTERNAL_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v2, Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "is null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method private checkoutManualCanceled()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 547
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    invoke-virtual {v0}, Lbolts/CancellationTokenSource;->isCancellationRequested()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 548
    :cond_0
    invoke-static {}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->manualCancelException()Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0
.end method

.method private checkoutUploadId(Ljava/lang/String;)Z
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 655
    const-string v2, "QCloudUpload"

    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->clear()V

    .line 657
    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v3}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 658
    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v3}, Lcom/tencent/cos/xml/crypto/COSDirect;->getCryptoModule()Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 661
    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v3}, Lcom/tencent/cos/xml/crypto/COSDirect;->getCryptoModule()Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->hasMultipartUploadContext(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    return v4

    .line 659
    :cond_0
    const-string v0, "cannot client size encryption, crypto module is null"

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0

    .line 666
    :cond_1
    new-instance v3, Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    iget-object v6, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    invoke-direct {v3, v5, v6, v0}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    .line 667
    iget-object v0, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setRegion(Ljava/lang/String;)V

    .line 668
    iget-object v0, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    invoke-virtual {v0, v3}, Lcom/tencent/cos/xml/CosXmlSimpleService;->listParts(Lcom/tencent/cos/xml/model/object/ListPartsRequest;)Lcom/tencent/cos/xml/model/object/ListPartsResult;

    move-result-object v0

    .line 669
    iget-object v0, v0, Lcom/tencent/cos/xml/model/object/ListPartsResult;->listParts:Lcom/tencent/cos/xml/model/tag/ListParts;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/ListParts;->parts:Ljava/util/List;

    .line 670
    new-instance v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$4;

    invoke-direct {v3, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$4;-><init>(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 684
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->openInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 685
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v4

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 686
    iget-object v8, v7, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 687
    iget-object v8, v7, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->size:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    add-int/lit8 v4, v4, 0x1

    if-eq v4, v11, :cond_2

    .line 690
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v7, "part number %d not continuous"

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v2, v5, v7, v8}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move/from16 p1, v4

    goto :goto_2

    :cond_2
    const-wide/16 v8, 0x0

    .line 694
    invoke-static {v3, v8, v9, v14, v15}, Lcom/tencent/cos/xml/utils/DigestUtils;->getCOSMd5(Ljava/io/InputStream;JJ)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 695
    iget-object v9, v7, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_1

    .line 699
    :cond_3
    iget-object v8, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v9, "check part %d success"

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v2, v8, v9, v10}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 700
    iget-object v8, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    new-instance v12, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;

    iget-object v10, v7, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    int-to-long v6, v6

    move-object v9, v12

    move/from16 p1, v4

    move-object v4, v12

    move-wide v12, v6

    move-wide/from16 v16, v14

    invoke-direct/range {v9 .. v15}, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;-><init>(Ljava/lang/String;IJJ)V

    invoke-virtual {v8, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-long v6, v6, v16

    long-to-int v6, v6

    move/from16 v4, p1

    goto :goto_0

    :cond_4
    :goto_1
    move/from16 p1, v4

    .line 696
    iget-object v4, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v5, "part number %d md5 not the same, local md5=%s, part md5=%s"

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v7, v7, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    filled-new-array {v9, v8, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v2, v4, v5, v7}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2
    move/from16 v4, p1

    .line 703
    :cond_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 710
    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v5, v4}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "you have uploaded %d parts of it, upload offset: %s, partNumber: %d"

    invoke-static {v2, v3, v4, v0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 706
    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "check parts encounter exception: %s"

    invoke-static {v2, v3, v5, v4}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerWarn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 707
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0
.end method

.method private completeMultipartUpload(Ljava/lang/String;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 761
    const-string v0, "QCloudUpload"

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 762
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    invoke-virtual {v2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;

    .line 763
    iget v4, v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->number:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v3, v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->etag:Ljava/lang/String;

    invoke-virtual {v1, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 767
    :cond_0
    :try_start_0
    new-instance v2, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    invoke-direct {v2, v3, v4, p1, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iput-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    .line 768
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-direct {p0, v2}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->getCompleteHeaders(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 769
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/crypto/COSDirect;->completeMultipartUpload(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    move-result-object v1

    .line 770
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v3, "complete upload task"

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    filled-new-array {v4, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v2, v3, v4}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlServiceException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 773
    const-string v2, "NoSuchUpload"

    invoke-virtual {v1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 776
    :try_start_1
    new-instance v2, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 777
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 778
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v4, "complete uploadId [%s] failed with NoSuchUpload. check if it has been uploaded by HeadObjectRequest."

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v3, v4, p1}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 781
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {p1, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->headObject(Lcom/tencent/cos/xml/model/object/HeadObjectRequest;)Lcom/tencent/cos/xml/model/object/HeadObjectResult;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    .line 783
    :catch_1
    throw v1

    .line 786
    :cond_1
    throw v1
.end method

.method private crc64Verify(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 793
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 797
    :try_start_0
    invoke-static {p1}, Lcom/tencent/cos/xml/utils/DigestUtils;->getBigIntFromString(Ljava/lang/String;)J

    move-result-wide v0

    .line 798
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->openInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 799
    invoke-static {v2}, Lcom/tencent/cos/xml/utils/DigestUtils;->getCRC64(Ljava/io/InputStream;)J

    move-result-wide v3

    .line 800
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    cmp-long v2, v0, v3

    if-nez v2, :cond_0

    .line 806
    const-string v0, "QCloudUpload"

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v2, "verify crc64 %s success"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 802
    :cond_0
    new-instance p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INTERNAL_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v6, "crc64 verify failed, remote crc 64bit value is %d, but local crc 64bit value is %d"

    .line 803
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 804
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 803
    invoke-static {v5, v6, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v2, v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 808
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 809
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v3, "failed open inputStream to verify crc64: %s"

    invoke-static {v2, v3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 794
    :cond_1
    new-instance p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v0, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v0

    const-string v1, "unable to verify with crc64 is null"

    invoke-direct {p1, v0, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method private getCompleteHeaders(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/object/PutObjectRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 638
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_0

    .line 640
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    return-object p1

    .line 642
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 645
    const-string p1, "Content-Type"

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getInitHeaders(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/object/PutObjectRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 630
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_0

    .line 632
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    return-object p1

    .line 634
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method private getStorageClass()Ljava/lang/String;
    .locals 2

    .line 555
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "x-cos-storage-class"

    .line 556
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 557
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 560
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 558
    :cond_1
    :goto_0
    const-string v0, "STANDARD"

    return-object v0
.end method

.method private initUploadId()Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 606
    new-instance v0, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    .line 607
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRegion(Ljava/lang/String;)V

    .line 608
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-direct {p0, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->getInitHeaders(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 609
    new-instance v0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;-><init>()V

    .line 610
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-virtual {v1, v0}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    .line 613
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 614
    new-instance v1, Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    invoke-direct {v1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;-><init>()V

    .line 615
    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->totalUploadSize:J

    invoke-virtual {v1, v2, v3}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->setContentLength(J)V

    .line 616
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->openUnencryptedInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-wide/16 v3, 0x0

    iget-wide v5, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->totalUploadSize:J

    invoke-static {v2, v3, v4, v5, v6}, Lcom/tencent/cos/xml/utils/DigestUtils;->getCOSMd5(Ljava/io/InputStream;JJ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->setContentMD5(Ljava/lang/String;)V

    .line 617
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-virtual {v2, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;)V

    .line 619
    :cond_0
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/crypto/COSDirect;->initMultipartUpload(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;

    move-result-object v1

    .line 620
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mTransferMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, v2, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    .line 621
    iget-object v0, v1, Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;->initMultipartUpload:Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;->uploadId:Ljava/lang/String;

    .line 622
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 623
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->getCryptoModule()Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->getCryptoContext(Ljava/lang/String;)Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mCryptoContext:Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    .line 625
    :cond_1
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    const-string v2, "create a new uploadId %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "QCloudUpload"

    invoke-static {v4, v1, v2, v3}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method private isParallelUpload()Z
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v0}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private listObjectUploadIds()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 567
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->key:Ljava/lang/String;

    .line 568
    :goto_0
    new-instance v1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-direct {v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;-><init>()V

    .line 569
    new-instance v2, Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->bucket:Ljava/lang/String;

    invoke-direct {v2, v3}, Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    .line 570
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    invoke-virtual {v2, v0}, Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;->setPrefix(Ljava/lang/String;)V

    .line 571
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;->setRegion(Ljava/lang/String;)V

    .line 573
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    invoke-virtual {v2, v1}, Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;->attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    .line 574
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 575
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    invoke-virtual {v3, v4}, Lcom/tencent/cos/xml/CosXmlSimpleService;->listMultiUploads(Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;)Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsResult;

    move-result-object v3

    .line 576
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mTransferMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object v1

    iput-object v1, v4, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    .line 577
    iget-object v1, v3, Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsResult;->listMultipartUploads:Lcom/tencent/cos/xml/model/tag/ListMultipartUploads;

    .line 578
    const-string v3, "QCloudUpload"

    if-eqz v1, :cond_2

    .line 579
    iget-object v1, v1, Lcom/tencent/cos/xml/model/tag/ListMultipartUploads;->uploads:Ljava/util/List;

    .line 580
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "find %d uploadIds with prefix %s"

    invoke-static {v3, v4, v6, v5}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 581
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 583
    new-instance v4, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$3;

    invoke-direct {v4, p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask$3;-><init>(Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;)V

    invoke-static {v1, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 592
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tencent/cos/xml/model/tag/ListMultipartUploads$Upload;

    .line 593
    iget-object v5, v4, Lcom/tencent/cos/xml/model/tag/ListMultipartUploads$Upload;->key:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, v4, Lcom/tencent/cos/xml/model/tag/ListMultipartUploads$Upload;->storageClass:Ljava/lang/String;

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->getStorageClass()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 594
    iget-object v4, v4, Lcom/tencent/cos/xml/model/tag/ListMultipartUploads$Upload;->uploadID:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 599
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "find %d plan uploadId"

    invoke-static {v3, v0, v4, v1}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method

.method private openInputStream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 835
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->openUnencryptedInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 836
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 838
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mCryptoContext:Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    if-eqz v0, :cond_0

    .line 839
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v0}, Lcom/tencent/cos/xml/crypto/COSDirect;->getCryptoModule()Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mCryptoContext:Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    .line 840
    invoke-virtual {v2}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->getCipherLite()Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v2

    .line 839
    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->newCOSCipherLiteInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/CipherLite;)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    move-result-object v0

    goto :goto_0

    .line 842
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " crypto context not found"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0

    .line 845
    :cond_1
    :goto_0
    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->assetNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private openUnencryptedInputStream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 853
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object v0

    .line 854
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 857
    new-instance v1, Lcom/tencent/cos/xml/crypto/ResettableInputStream;

    invoke-direct {v1, v0}, Lcom/tencent/cos/xml/crypto/ResettableInputStream;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 858
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 859
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 864
    :goto_0
    invoke-direct {p0, v1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->assetNotNull(Ljava/lang/Object;)V

    return-object v1

    .line 862
    :catch_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INTERNAL_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "open InputStream failed"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method private parseInitiatedDate(Ljava/lang/String;)J
    .locals 3

    .line 717
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 719
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception p1

    .line 721
    const-string v0, "QCloudUpload"

    invoke-virtual {p1}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private uploadParts(Ljava/lang/String;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 730
    iget-wide v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->totalUploadSize:J

    .line 732
    iget-object v3, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    iget-object v3, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;

    :goto_0
    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_1

    .line 734
    iget-wide v7, v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->offset:J

    iget-wide v9, v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->size:J

    add-long/2addr v7, v9

    sub-long/2addr v1, v7

    .line 736
    iget v3, v3, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->number:I

    add-int/2addr v6, v3

    move-wide v14, v1

    move/from16 v16, v6

    move-wide v12, v7

    goto :goto_1

    :cond_1
    move-wide v14, v1

    move-wide v12, v4

    move/from16 v16, v6

    .line 740
    :goto_1
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mTransferMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    iput-wide v14, v1, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->size:J

    cmp-long v1, v14, v4

    if-lez v1, :cond_3

    .line 743
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "QCloudUpload"

    const-string v4, "start upload parts, offset=%s, size=%d, startNumber=%d"

    invoke-static {v3, v1, v4, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 744
    invoke-direct/range {p0 .. p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->isParallelUpload()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 745
    new-instance v1, Lcom/tencent/cos/xml/transfer/ParallelUploadPartsTask;

    iget-object v10, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v11, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    move-object v9, v1

    move-object/from16 v17, p1

    invoke-direct/range {v9 .. v17}, Lcom/tencent/cos/xml/transfer/ParallelUploadPartsTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;JJILjava/lang/String;)V

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    goto :goto_2

    .line 747
    :cond_2
    new-instance v1, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;

    iget-object v10, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v11, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    move-object v9, v1

    move-object/from16 v17, p1

    invoke-direct/range {v9 .. v17}, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;JJILjava/lang/String;)V

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    .line 749
    :goto_2
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    iget-wide v2, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mMaxPartSize:J

    iput-wide v2, v1, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mMaxPartSize:J

    .line 750
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    iget-object v2, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->setTaskId(Ljava/lang/String;)V

    .line 751
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    iget-object v2, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V

    .line 752
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts:Ljava/util/TreeSet;

    iget-object v2, v0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->upload()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    :cond_3
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 492
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    if-eqz v0, :cond_0

    .line 493
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    invoke-interface {v0, v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 495
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    if-eqz v0, :cond_1

    .line 496
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-interface {v0, v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 498
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    if-eqz v0, :cond_2

    .line 499
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    invoke-interface {v0, v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 501
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    if-eqz v0, :cond_3

    .line 502
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    invoke-interface {v0, v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 504
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    if-eqz v0, :cond_4

    .line 505
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->cancel()V

    :cond_4
    return-void
.end method

.method public cancel(Z)V
    .locals 2

    .line 512
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    if-eqz v0, :cond_0

    .line 513
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listMultiUploadsRequest:Lcom/tencent/cos/xml/model/bucket/ListMultiUploadsRequest;

    invoke-interface {v0, v1, p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 515
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    if-eqz v0, :cond_1

    .line 516
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-interface {v0, v1, p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 518
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    if-eqz v0, :cond_2

    .line 519
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    invoke-interface {v0, v1, p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 521
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    if-eqz v0, :cond_3

    .line 522
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    invoke-interface {v0, v1, p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 524
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadPartsTask:Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;

    if-eqz v0, :cond_4

    .line 525
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->cancel(Z)V

    :cond_4
    return-void
.end method

.method public setTaskId(Ljava/lang/String;)V
    .locals 0

    .line 444
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->taskId:Ljava/lang/String;

    return-void
.end method

.method protected upload(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 450
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result p1

    if-nez p1, :cond_1

    .line 453
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutManualCanceled()V

    .line 454
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->listObjectUploadIds()Ljava/util/List;

    move-result-object p1

    .line 457
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutManualCanceled()V

    .line 458
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 459
    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutUploadId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 460
    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    .line 467
    :cond_1
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutManualCanceled()V

    .line 468
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 469
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->initUploadId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    .line 473
    :cond_2
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutManualCanceled()V

    .line 474
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->uploadParts(Ljava/lang/String;)V

    .line 477
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutManualCanceled()V

    .line 478
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->mUploadId:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->completeMultipartUpload(Ljava/lang/String;)Lcom/tencent/cos/xml/model/CosXmlResult;

    move-result-object p1

    .line 481
    iget-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->verifyCRC64:Z

    if-eqz v0, :cond_3

    .line 482
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->checkoutManualCanceled()V

    .line 483
    const-string v0, "x-cos-hash-crc64ecma"

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlResult;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask$MultipartUploadTask;->crc64Verify(Ljava/lang/String;)V

    :cond_3
    return-object p1
.end method
