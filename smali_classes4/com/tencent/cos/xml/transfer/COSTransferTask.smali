.class public abstract Lcom/tencent/cos/xml/transfer/COSTransferTask;
.super Ljava/lang/Object;
.source "COSTransferTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/transfer/COSTransferTask$TaskThreadFactory;,
        Lcom/tencent/cos/xml/transfer/COSTransferTask$TransferRunnable;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field protected bucket:Ljava/lang/String;

.field protected clientException:Lcom/tencent/cos/xml/exception/CosXmlClientException;

.field protected cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

.field protected cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

.field protected cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

.field protected cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

.field protected cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

.field protected cosXmlServiceConfig:Lcom/tencent/cos/xml/CosXmlServiceConfig;

.field protected cryptoModuleBase:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

.field protected key:Ljava/lang/String;

.field protected volatile mTransferTaskCts:Lbolts/CancellationTokenSource;

.field protected volatile manualCancel:Z

.field protected volatile manualPause:Z

.field protected region:Ljava/lang/String;

.field protected serviceException:Lcom/tencent/cos/xml/exception/CosXmlServiceException;

.field protected volatile taskId:Ljava/lang/String;

.field volatile taskState:Lcom/tencent/cos/xml/transfer/TransferState;

.field protected transferStateListener:Lcom/tencent/cos/xml/transfer/TransferStateListener;

.field protected volatile transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/ObjectRequest;)V
    .locals 4

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->WAITING:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualPause:Z

    .line 85
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualCancel:Z

    .line 97
    invoke-interface {p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->getCosService()Lcom/tencent/cos/xml/CosXmlSimpleService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlServiceConfig:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    .line 98
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    .line 99
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    .line 100
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    .line 101
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->bucket:Ljava/lang/String;

    .line 102
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->region:Ljava/lang/String;

    .line 103
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 104
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlServiceConfig:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->region:Ljava/lang/String;

    .line 105
    invoke-virtual {p2, v1}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 107
    :cond_0
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->getCosPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->key:Ljava/lang/String;

    .line 108
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->tag()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    .line 110
    invoke-interface {p1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 111
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    const-string v2, "encrypted transmission enabled"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, p1, v2, v0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    :cond_1
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    .line 114
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->region:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->bucket:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->key:Ljava/lang/String;

    filled-new-array {p2, v0, v2, v3}, [Ljava/lang/Object;

    move-result-object p2

    .line 113
    const-string v0, "create a %s task, region: %s, bucket: %s, key: %s"

    invoke-static {v1, p1, v0, p2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static varargs compose(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 3

    .line 436
    array-length v0, p1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 437
    aput-object p0, v0, v2

    .line 438
    array-length p0, p1

    invoke-static {p1, v2, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method protected static varargs loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[%s]: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->compose(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iProcess(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected static varargs loggerWarn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[%s]: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->compose(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private notifyTransferProgressChange(JJ)V
    .locals 2

    .line 363
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    sget-object v1, Lcom/tencent/cos/xml/transfer/TransferState;->IN_PROGRESS:Lcom/tencent/cos/xml/transfer/TransferState;

    if-ne v0, v1, :cond_0

    .line 364
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    :cond_0
    return-void
.end method

.method private notifyTransferResultFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 377
    invoke-virtual {p3}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 378
    invoke-virtual {p3}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getHttpMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setErrorCode(Ljava/lang/String;)Lcom/tencent/qcloud/core/common/QCloudServiceException;

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    if-eqz v0, :cond_1

    .line 382
    invoke-interface {v0, p1, p2, p3}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    :cond_1
    return-void
.end method

.method private notifyTransferResultSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    if-eqz v0, :cond_0

    .line 371
    invoke-interface {v0, p1, p2}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V

    :cond_0
    return-void
.end method

.method private notifyTransferStateChange()V
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferStateListener:Lcom/tencent/cos/xml/transfer/TransferStateListener;

    if-eqz v0, :cond_0

    .line 357
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    invoke-interface {v0, v1}, Lcom/tencent/cos/xml/transfer/TransferStateListener;->onStateChanged(Lcom/tencent/cos/xml/transfer/TransferState;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 4

    .line 189
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "cancel upload task"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 192
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualCancel:Z

    .line 193
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-static {}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->manualCancelException()Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->onTransferFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    .line 194
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    invoke-virtual {v0}, Lbolts/CancellationTokenSource;->cancel()V

    :cond_0
    return-void
.end method

.method public cancel(Z)V
    .locals 0

    .line 198
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cancel()V

    return-void
.end method

.method protected checking()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->bucket:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 264
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->region:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 265
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "region is null"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 261
    :cond_1
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "bucket is null"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method protected abstract execute()Lcom/tencent/cos/xml/model/CosXmlResult;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method protected abstract executor()Ljava/util/concurrent/Executor;
.end method

.method public getClientException()Lcom/tencent/cos/xml/exception/CosXmlClientException;
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->clientException:Lcom/tencent/cos/xml/exception/CosXmlClientException;

    return-object v0
.end method

.method public getServiceException()Lcom/tencent/cos/xml/exception/CosXmlServiceException;
    .locals 1

    .line 391
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->serviceException:Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    return-object v0
.end method

.method public getTaskState()Lcom/tencent/cos/xml/transfer/TransferState;
    .locals 1

    .line 270
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    return-object v0
.end method

.method public getTransferTaskMetrics()Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    return-object v0
.end method

.method protected isManualCanceled()Z
    .locals 1

    .line 351
    iget-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualCancel:Z

    return v0
.end method

.method protected isManualPaused()Z
    .locals 1

    .line 347
    iget-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualPause:Z

    return v0
.end method

.method protected onTransferFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 4

    if-eqz p2, :cond_0

    .line 316
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    iget v2, p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->getMessage()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "transfer failed, clientException=%d, %s"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 318
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "transfer failed, serviceException=%s, %s"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 321
    :cond_1
    :goto_0
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->clientException:Lcom/tencent/cos/xml/exception/CosXmlClientException;

    .line 322
    iput-object p3, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->serviceException:Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    .line 324
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->onComplete()V

    .line 325
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 326
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferStateChange()V

    .line 327
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferResultFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    if-eqz p2, :cond_2

    .line 331
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p3

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v1

    invoke-virtual {p3, p1, v0, p2, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportTransferClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;Lcom/tencent/cos/xml/exception/CosXmlClientException;Z)V

    goto :goto_1

    :cond_2
    if-eqz p3, :cond_3

    .line 333
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v1

    invoke-virtual {p2, p1, v0, p3, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportTransferServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;Lcom/tencent/cos/xml/exception/CosXmlServiceException;Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method protected onTransferInProgress()V
    .locals 1

    .line 284
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->IN_PROGRESS:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 286
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->onInProgress()V

    .line 287
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferStateChange()V

    return-void
.end method

.method protected onTransferPaused()V
    .locals 1

    .line 291
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->PAUSED:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 294
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->onComplete()V

    .line 296
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferStateChange()V

    return-void
.end method

.method protected declared-synchronized onTransferProgressChange(JJ)V
    .locals 1

    monitor-enter p0

    .line 341
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->onFirstProgressCallback()V

    .line 342
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferProgressChange(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected onTransferSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V
    .locals 2

    .line 300
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

    .line 301
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->COMPLETED:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 304
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->onComplete()V

    .line 306
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferStateChange()V

    .line 307
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferResultSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V

    .line 310
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    invoke-interface {v1}, Lcom/tencent/cos/xml/crypto/COSDirect;->isTransferSecurely()Z

    move-result v1

    invoke-virtual {p2, p1, v0, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportTransferSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;Z)V

    return-void
.end method

.method protected onTransferWaiting()V
    .locals 1

    .line 277
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->WAITING:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 279
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->onStart()V

    .line 280
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferStateChange()V

    return-void
.end method

.method public pause()V
    .locals 4

    .line 156
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    sget-object v1, Lcom/tencent/cos/xml/transfer/TransferState;->IN_PROGRESS:Lcom/tencent/cos/xml/transfer/TransferState;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    sget-object v1, Lcom/tencent/cos/xml/transfer/TransferState;->WAITING:Lcom/tencent/cos/xml/transfer/TransferState;

    if-eq v0, v1, :cond_0

    .line 157
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "cannot pause upload task in state %s"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "pause upload task"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 163
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualPause:Z

    .line 164
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->onTransferPaused()V

    .line 165
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    invoke-virtual {v0}, Lbolts/CancellationTokenSource;->cancel()V

    :cond_1
    return-void
.end method

.method public pause(Z)V
    .locals 0

    .line 169
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->pause()V

    return-void
.end method

.method public resume()V
    .locals 4

    .line 176
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    sget-object v1, Lcom/tencent/cos/xml/transfer/TransferState;->PAUSED:Lcom/tencent/cos/xml/transfer/TransferState;

    if-eq v0, v1, :cond_0

    .line 177
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "cannot resume upload task in state %s"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskId:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "resume upload task"

    invoke-static {v0, v1, v3, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->loggerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->start()V

    return-void
.end method

.method public setCosXmlProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-void
.end method

.method public setCosXmlResultListener(Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 2

    .line 118
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    .line 120
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->COMPLETED:Lcom/tencent/cos/xml/transfer/TransferState;

    if-ne p1, v0, :cond_0

    .line 121
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

    invoke-direct {p0, p1, v0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferResultSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V

    goto :goto_0

    .line 122
    :cond_0
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    if-ne p1, v0, :cond_1

    .line 123
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->clientException:Lcom/tencent/cos/xml/exception/CosXmlClientException;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->serviceException:Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    invoke-direct {p0, p1, v0, v1}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferResultFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setTransferStateListener(Lcom/tencent/cos/xml/transfer/TransferStateListener;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferStateListener:Lcom/tencent/cos/xml/transfer/TransferStateListener;

    .line 130
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->notifyTransferStateChange()V

    return-void
.end method

.method protected start()V
    .locals 3

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualPause:Z

    .line 143
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->manualCancel:Z

    .line 144
    new-instance v0, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    invoke-direct {v0}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    .line 145
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->transferTaskMetrics:Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->cosXmlServiceConfig:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->domain:Ljava/lang/String;

    .line 146
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->onTransferWaiting()V

    .line 147
    new-instance v0, Lbolts/CancellationTokenSource;

    invoke-direct {v0}, Lbolts/CancellationTokenSource;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSTransferTask;->mTransferTaskCts:Lbolts/CancellationTokenSource;

    .line 148
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSTransferTask;->executor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSTransferTask$TransferRunnable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/tencent/cos/xml/transfer/COSTransferTask$TransferRunnable;-><init>(Lcom/tencent/cos/xml/transfer/COSTransferTask;Lcom/tencent/cos/xml/transfer/COSTransferTask$1;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected abstract tag()Ljava/lang/String;
.end method
