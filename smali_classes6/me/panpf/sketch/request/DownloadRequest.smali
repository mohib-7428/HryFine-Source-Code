.class public Lme/panpf/sketch/request/DownloadRequest;
.super Lme/panpf/sketch/request/AsyncRequest;
.source "DownloadRequest.java"


# instance fields
.field private downloadListener:Lme/panpf/sketch/request/DownloadListener;

.field private downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

.field protected downloadResult:Lme/panpf/sketch/request/DownloadResult;

.field private options:Lme/panpf/sketch/request/DownloadOptions;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3, p4}, Lme/panpf/sketch/request/AsyncRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)V

    .line 41
    iput-object p5, p0, Lme/panpf/sketch/request/DownloadRequest;->options:Lme/panpf/sketch/request/DownloadOptions;

    .line 42
    iput-object p6, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    .line 43
    iput-object p7, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    .line 45
    const-string p1, "DownloadRequest"

    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DownloadRequest;->setLogName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected doCancel(Lme/panpf/sketch/request/CancelCause;)V
    .locals 0

    .line 74
    invoke-super {p0, p1}, Lme/panpf/sketch/request/AsyncRequest;->doCancel(Lme/panpf/sketch/request/CancelCause;)V

    .line 76
    iget-object p1, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->postRunCanceled()V

    :cond_0
    return-void
.end method

.method protected doError(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 0

    .line 65
    invoke-super {p0, p1}, Lme/panpf/sketch/request/AsyncRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    .line 67
    iget-object p1, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->postRunError()V

    :cond_0
    return-void
.end method

.method protected downloadCompleted()V
    .locals 3

    .line 180
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadResult;->hasData()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->postRunCompleted()V

    goto :goto_0

    .line 183
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Not found data after download completed. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 184
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DATA_LOST_AFTER_DOWNLOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    :goto_0
    return-void
.end method

.method public getDownloadResult()Lme/panpf/sketch/request/DownloadResult;
    .locals 1

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;

    return-object v0
.end method

.method public getOptions()Lme/panpf/sketch/request/DownloadOptions;
    .locals 1

    .line 52
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->options:Lme/panpf/sketch/request/DownloadOptions;

    return-object v0
.end method

.method public bridge synthetic isSync()Z
    .locals 1

    .line 30
    invoke-super {p0}, Lme/panpf/sketch/request/AsyncRequest;->isSync()Z

    move-result v0

    return v0
.end method

.method protected runCanceledInMainThread()V
    .locals 2

    .line 227
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getCancelCause()Lme/panpf/sketch/request/CancelCause;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/DownloadListener;->onCanceled(Lme/panpf/sketch/request/CancelCause;)V

    :cond_0
    return-void
.end method

.method protected runCompletedInMainThread()V
    .locals 3

    .line 197
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x10002

    .line 198
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before call completed. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 204
    :cond_1
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->COMPLETED:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 206
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadResult;->hasData()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 207
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    iget-object v1, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/DownloadListener;->onCompleted(Lme/panpf/sketch/request/DownloadResult;)V

    :cond_2
    return-void
.end method

.method protected runDispatch()V
    .locals 4

    .line 101
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v0

    const v1, 0x10002

    if-eqz v0, :cond_1

    .line 102
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before dispatch. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 109
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->options:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadOptions;->isCacheInDiskDisabled()Z

    move-result v0

    if-nez v0, :cond_3

    .line 110
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->CHECK_DISK_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 112
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 113
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getDiskCacheKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 115
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 116
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Dispatch. Disk cache. %s. %s"

    invoke-static {v1, v3, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 118
    :cond_2
    new-instance v1, Lme/panpf/sketch/request/DownloadResult;

    sget-object v2, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/request/DownloadResult;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    iput-object v1, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;

    .line 119
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->downloadCompleted()V

    return-void

    .line 125
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->options:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadOptions;->getRequestLevel()Lme/panpf/sketch/request/RequestLevel;

    move-result-object v0

    sget-object v2, Lme/panpf/sketch/request/RequestLevel;->LOCAL:Lme/panpf/sketch/request/RequestLevel;

    if-ne v0, v2, :cond_5

    .line 126
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->doCancel(Lme/panpf/sketch/request/CancelCause;)V

    const/4 v0, 0x2

    .line 128
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 129
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end because %s. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_4
    return-void

    .line 134
    :cond_5
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 135
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Dispatch. Download. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 137
    :cond_6
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->submitRunDownload()V

    return-void
.end method

.method protected runDownload()V
    .locals 3

    .line 142
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x10002

    .line 143
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before download. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 150
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDownloader()Lme/panpf/sketch/http/ImageDownloader;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/http/ImageDownloader;->download(Lme/panpf/sketch/request/DownloadRequest;)Lme/panpf/sketch/request/DownloadResult;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;
    :try_end_0
    .catch Lme/panpf/sketch/request/CanceledException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lme/panpf/sketch/http/DownloadException; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->downloadCompleted()V

    return-void

    :catch_0
    move-exception v0

    .line 154
    invoke-virtual {v0}, Lme/panpf/sketch/http/DownloadException;->printStackTrace()V

    .line 155
    invoke-virtual {v0}, Lme/panpf/sketch/http/DownloadException;->getErrorCause()Lme/panpf/sketch/request/ErrorCause;

    move-result-object v0

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    :catch_1
    return-void
.end method

.method protected runErrorInMainThread()V
    .locals 3

    .line 213
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x10002

    .line 214
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before call error. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 220
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    if-eqz v0, :cond_2

    .line 221
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->getErrorCause()Lme/panpf/sketch/request/ErrorCause;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/DownloadListener;->onError(Lme/panpf/sketch/request/ErrorCause;)V

    :cond_2
    return-void
.end method

.method protected runLoad()V
    .locals 0

    return-void
.end method

.method protected runUpdateProgressInMainThread(II)V
    .locals 1

    .line 190
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadRequest;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    if-eqz v0, :cond_0

    .line 191
    invoke-interface {v0, p1, p2}, Lme/panpf/sketch/request/DownloadProgressListener;->onUpdateDownloadProgress(II)V

    :cond_0
    return-void
.end method

.method public bridge synthetic setSync(Z)V
    .locals 0

    .line 30
    invoke-super {p0, p1}, Lme/panpf/sketch/request/AsyncRequest;->setSync(Z)V

    return-void
.end method

.method protected submitRunDispatch()V
    .locals 1

    .line 83
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DISPATCH:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 84
    invoke-super {p0}, Lme/panpf/sketch/request/AsyncRequest;->submitRunDispatch()V

    return-void
.end method

.method protected submitRunDownload()V
    .locals 1

    .line 89
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DOWNLOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 90
    invoke-super {p0}, Lme/panpf/sketch/request/AsyncRequest;->submitRunDownload()V

    return-void
.end method

.method protected submitRunLoad()V
    .locals 1

    .line 95
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_LOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 96
    invoke-super {p0}, Lme/panpf/sketch/request/AsyncRequest;->submitRunLoad()V

    return-void
.end method

.method public updateProgress(II)V
    .locals 1

    .line 171
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadRequest;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    if-eqz v0, :cond_0

    if-lez p1, :cond_0

    .line 172
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/request/DownloadRequest;->postRunUpdateProgress(II)V

    :cond_0
    return-void
.end method
