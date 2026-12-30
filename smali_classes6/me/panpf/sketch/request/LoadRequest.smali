.class public Lme/panpf/sketch/request/LoadRequest;
.super Lme/panpf/sketch/request/FreeRideDownloadRequest;
.source "LoadRequest.java"


# instance fields
.field private loadListener:Lme/panpf/sketch/request/LoadListener;

.field private loadOptions:Lme/panpf/sketch/request/LoadOptions;

.field private loadResult:Lme/panpf/sketch/request/LoadResult;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/LoadOptions;Lme/panpf/sketch/request/LoadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V
    .locals 8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p7

    .line 48
    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/request/FreeRideDownloadRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    .line 50
    iput-object p5, p0, Lme/panpf/sketch/request/LoadRequest;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    .line 51
    iput-object p6, p0, Lme/panpf/sketch/request/LoadRequest;->loadListener:Lme/panpf/sketch/request/LoadListener;

    .line 53
    const-string p1, "LoadRequest"

    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/LoadRequest;->setLogName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected doCancel(Lme/panpf/sketch/request/CancelCause;)V
    .locals 0

    .line 114
    invoke-super {p0, p1}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->doCancel(Lme/panpf/sketch/request/CancelCause;)V

    .line 116
    iget-object p1, p0, Lme/panpf/sketch/request/LoadRequest;->loadListener:Lme/panpf/sketch/request/LoadListener;

    if-eqz p1, :cond_0

    .line 117
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->postRunCanceled()V

    :cond_0
    return-void
.end method

.method protected doError(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 0

    .line 105
    invoke-super {p0, p1}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    .line 107
    iget-object p1, p0, Lme/panpf/sketch/request/LoadRequest;->loadListener:Lme/panpf/sketch/request/LoadListener;

    if-eqz p1, :cond_0

    .line 108
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->postRunError()V

    :cond_0
    return-void
.end method

.method protected downloadCompleted()V
    .locals 3

    .line 154
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getDownloadResult()Lme/panpf/sketch/request/DownloadResult;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 155
    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadResult;->hasData()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->submitRunLoad()V

    goto :goto_0

    .line 158
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Not found data after download completed. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 159
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DATA_LOST_AFTER_DOWNLOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    :goto_0
    return-void
.end method

.method public getDataSource()Lme/panpf/sketch/datasource/DataSource;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getUriModel()Lme/panpf/sketch/uri/UriModel;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/uri/UriModel;->isFromNet()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getDownloadResult()Lme/panpf/sketch/request/DownloadResult;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 69
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getUriModel()Lme/panpf/sketch/uri/UriModel;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lme/panpf/sketch/uri/UriModel;->getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;

    move-result-object v0

    return-object v0
.end method

.method public getDataSourceWithPressedCache()Lme/panpf/sketch/datasource/DataSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getProcessedImageCache()Lme/panpf/sketch/decode/ProcessedImageCache;

    move-result-object v0

    .line 78
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/decode/ProcessedImageCache;->canUse(Lme/panpf/sketch/request/LoadOptions;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {v0, p0}, Lme/panpf/sketch/decode/ProcessedImageCache;->getDiskCache(Lme/panpf/sketch/request/LoadRequest;)Lme/panpf/sketch/datasource/DiskCacheDataSource;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 85
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getDataSource()Lme/panpf/sketch/datasource/DataSource;

    move-result-object v0

    return-object v0
.end method

.method public getLoadResult()Lme/panpf/sketch/request/LoadResult;
    .locals 1

    .line 100
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    return-object v0
.end method

.method public bridge synthetic getOptions()Lme/panpf/sketch/request/DownloadOptions;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v0

    return-object v0
.end method

.method public getOptions()Lme/panpf/sketch/request/LoadOptions;
    .locals 1

    .line 93
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    return-object v0
.end method

.method public getProcessedDiskCacheKey()Ljava/lang/String;
    .locals 1

    .line 60
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected loadCompleted()V
    .locals 0

    .line 246
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->postRunCompleted()V

    return-void
.end method

.method protected runCanceledInMainThread()V
    .locals 2

    .line 287
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadListener:Lme/panpf/sketch/request/LoadListener;

    if-eqz v0, :cond_0

    .line 288
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getCancelCause()Lme/panpf/sketch/request/CancelCause;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/LoadListener;->onCanceled(Lme/panpf/sketch/request/CancelCause;)V

    :cond_0
    return-void
.end method

.method protected runCompletedInMainThread()V
    .locals 3

    .line 251
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 252
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v1

    invoke-static {v0, v1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    goto :goto_0

    .line 254
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 255
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object v0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchGifDrawable;->recycle()V

    :cond_1
    :goto_0
    const v0, 0x10002

    .line 258
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 259
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before call completed. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_2
    return-void

    .line 264
    :cond_3
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->COMPLETED:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 266
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadListener:Lme/panpf/sketch/request/LoadListener;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    if-eqz v1, :cond_4

    .line 267
    invoke-interface {v0, v1}, Lme/panpf/sketch/request/LoadListener;->onCompleted(Lme/panpf/sketch/request/LoadResult;)V

    :cond_4
    return-void
.end method

.method protected runDispatch()V
    .locals 3

    .line 123
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v0

    const v1, 0x10002

    if-eqz v0, :cond_1

    .line 124
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before dispatch. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 130
    :cond_1
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->INTERCEPT_LOCAL_TASK:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 132
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getUriModel()Lme/panpf/sketch/uri/UriModel;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/uri/UriModel;->isFromNet()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 134
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getProcessedImageCache()Lme/panpf/sketch/decode/ProcessedImageCache;

    move-result-object v0

    .line 135
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v2

    invoke-virtual {v0, v2}, Lme/panpf/sketch/decode/ProcessedImageCache;->canUse(Lme/panpf/sketch/request/LoadOptions;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0, p0}, Lme/panpf/sketch/decode/ProcessedImageCache;->checkDiskCache(Lme/panpf/sketch/request/LoadRequest;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 136
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 137
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Dispatch. Processed disk cache. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 139
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->submitRunLoad()V

    goto :goto_0

    .line 141
    :cond_3
    invoke-super {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->runDispatch()V

    goto :goto_0

    .line 145
    :cond_4
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 146
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Dispatch. Local image. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 148
    :cond_5
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->submitRunLoad()V

    :goto_0
    return-void
.end method

.method protected runErrorInMainThread()V
    .locals 3

    .line 273
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x10002

    .line 274
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before call err. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 280
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/LoadRequest;->loadListener:Lme/panpf/sketch/request/LoadListener;

    if-eqz v0, :cond_2

    .line 281
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getErrorCause()Lme/panpf/sketch/request/ErrorCause;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/LoadListener;->onError(Lme/panpf/sketch/request/ErrorCause;)V

    :cond_2
    return-void
.end method

.method protected runLoad()V
    .locals 13

    .line 165
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v0

    const v1, 0x10002

    if-eqz v0, :cond_1

    .line 166
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 167
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before decode. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 172
    :cond_1
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->DECODING:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 175
    :try_start_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDecoder()Lme/panpf/sketch/decode/ImageDecoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/decode/ImageDecoder;->decode(Lme/panpf/sketch/request/LoadRequest;)Lme/panpf/sketch/decode/DecodeResult;

    move-result-object v0
    :try_end_0
    .catch Lme/panpf/sketch/decode/DecodeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 182
    instance-of v2, v0, Lme/panpf/sketch/decode/BitmapDecodeResult;

    const-string v3, "Request end after decode. %s. %s"

    if-eqz v2, :cond_6

    .line 183
    move-object v2, v0

    check-cast v2, Lme/panpf/sketch/decode/BitmapDecodeResult;

    invoke-virtual {v2}, Lme/panpf/sketch/decode/BitmapDecodeResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 185
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 186
    invoke-interface {v0}, Lme/panpf/sketch/decode/DecodeResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    .line 187
    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getWidth()I

    move-result v5

    .line 188
    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getHeight()I

    move-result v6

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getMimeType()Ljava/lang/String;

    move-result-object v7

    .line 189
    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getExifOrientation()I

    move-result v8

    invoke-static {v2}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result v0

    int-to-long v10, v0

    const/4 v12, 0x0

    const/4 v4, 0x0

    move-object v9, v2

    .line 187
    invoke-static/range {v4 .. v12}, Lme/panpf/sketch/util/SketchUtils;->makeImageInfo(Ljava/lang/String;IILjava/lang/String;ILandroid/graphics/Bitmap;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Decode failed because bitmap recycled. bitmapInfo: %s. %s. %s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 191
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->BITMAP_RECYCLED:Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    return-void

    .line 195
    :cond_2
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 196
    invoke-interface {v0}, Lme/panpf/sketch/decode/DecodeResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v4

    .line 197
    invoke-virtual {v4}, Lme/panpf/sketch/decode/ImageAttrs;->getWidth()I

    move-result v5

    .line 198
    invoke-virtual {v4}, Lme/panpf/sketch/decode/ImageAttrs;->getHeight()I

    move-result v6

    invoke-virtual {v4}, Lme/panpf/sketch/decode/ImageAttrs;->getMimeType()Ljava/lang/String;

    move-result-object v7

    .line 199
    invoke-virtual {v4}, Lme/panpf/sketch/decode/ImageAttrs;->getExifOrientation()I

    move-result v8

    invoke-static {v2}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result v4

    int-to-long v10, v4

    const/4 v12, 0x0

    const/4 v4, 0x0

    move-object v9, v2

    .line 197
    invoke-static/range {v4 .. v12}, Lme/panpf/sketch/util/SketchUtils;->makeImageInfo(Ljava/lang/String;IILjava/lang/String;ILandroid/graphics/Bitmap;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 200
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "Decode success. bitmapInfo: %s. %s. %s"

    invoke-static {v5, v6, v4}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 203
    :cond_3
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 204
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    invoke-static {v2, v0}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 206
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 207
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_4
    return-void

    .line 212
    :cond_5
    new-instance v1, Lme/panpf/sketch/request/LoadResult;

    invoke-direct {v1, v2, v0}, Lme/panpf/sketch/request/LoadResult;-><init>(Landroid/graphics/Bitmap;Lme/panpf/sketch/decode/DecodeResult;)V

    iput-object v1, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    .line 213
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->loadCompleted()V

    goto/16 :goto_0

    .line 214
    :cond_6
    instance-of v2, v0, Lme/panpf/sketch/decode/GifDecodeResult;

    if-eqz v2, :cond_b

    .line 215
    move-object v2, v0

    check-cast v2, Lme/panpf/sketch/decode/GifDecodeResult;

    invoke-virtual {v2}, Lme/panpf/sketch/decode/GifDecodeResult;->getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object v2

    .line 217
    invoke-interface {v2}, Lme/panpf/sketch/drawable/SketchGifDrawable;->isRecycled()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 218
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-interface {v2}, Lme/panpf/sketch/drawable/SketchGifDrawable;->getInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 218
    const-string v2, "Decode failed because gif drawable recycled. gifInfo: %s. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 220
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->GIF_DRAWABLE_RECYCLED:Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    return-void

    .line 224
    :cond_7
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 225
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Lme/panpf/sketch/drawable/SketchGifDrawable;->getInfo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Decode gif success. gifInfo: %s. %s. %s"

    invoke-static {v4, v6, v5}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 228
    :cond_8
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 229
    invoke-interface {v2}, Lme/panpf/sketch/drawable/SketchGifDrawable;->recycle()V

    .line 231
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 232
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_9
    return-void

    .line 237
    :cond_a
    new-instance v1, Lme/panpf/sketch/request/LoadResult;

    invoke-direct {v1, v2, v0}, Lme/panpf/sketch/request/LoadResult;-><init>(Lme/panpf/sketch/drawable/SketchGifDrawable;Lme/panpf/sketch/decode/DecodeResult;)V

    iput-object v1, p0, Lme/panpf/sketch/request/LoadRequest;->loadResult:Lme/panpf/sketch/request/LoadResult;

    .line 238
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->loadCompleted()V

    goto :goto_0

    .line 240
    :cond_b
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getLogName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Unknown DecodeResult type. %S. %s. %s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 241
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_RESULT_TYPE:Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    :goto_0
    return-void

    :catch_0
    move-exception v0

    .line 177
    invoke-virtual {v0}, Lme/panpf/sketch/decode/DecodeException;->printStackTrace()V

    .line 178
    invoke-virtual {v0}, Lme/panpf/sketch/decode/DecodeException;->getErrorCause()Lme/panpf/sketch/request/ErrorCause;

    move-result-object v0

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/LoadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    return-void
.end method
