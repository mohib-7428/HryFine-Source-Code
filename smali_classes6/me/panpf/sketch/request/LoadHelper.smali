.class public Lme/panpf/sketch/request/LoadHelper;
.super Ljava/lang/Object;
.source "LoadHelper.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "LoadHelper"


# instance fields
.field private downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

.field private key:Ljava/lang/String;

.field private loadListener:Lme/panpf/sketch/request/LoadListener;

.field private loadOptions:Lme/panpf/sketch/request/LoadOptions;

.field private sketch:Lme/panpf/sketch/Sketch;

.field private sync:Z

.field private uri:Ljava/lang/String;

.field private uriModel:Lme/panpf/sketch/uri/UriModel;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lme/panpf/sketch/request/LoadOptions;

    invoke-direct {v0}, Lme/panpf/sketch/request/LoadOptions;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    .line 53
    iput-object p1, p0, Lme/panpf/sketch/request/LoadHelper;->sketch:Lme/panpf/sketch/Sketch;

    .line 54
    iput-object p2, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    .line 55
    invoke-static {p1, p2}, Lme/panpf/sketch/uri/UriModel;->match(Lme/panpf/sketch/Sketch;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/LoadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    .line 56
    iput-object p3, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    return-void
.end method

.method private checkParam()Z
    .locals 4

    .line 324
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    const-string v1, "LoadHelper"

    if-nez v0, :cond_0

    .line 325
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Load request must have LoadListener. %s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 328
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 329
    const-string v0, "Uri is empty"

    invoke-static {v1, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->URI_INVALID:Lme/panpf/sketch/request/ErrorCause;

    iget-boolean v3, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    invoke-static {v0, v1, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v2

    .line 334
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    if-nez v0, :cond_2

    .line 335
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "Not support uri. %s"

    invoke-static {v1, v3, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 336
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;

    iget-boolean v3, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    invoke-static {v0, v1, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v2

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private checkRequestLevel()Z
    .locals 3

    .line 386
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadOptions;->getRequestLevel()Lme/panpf/sketch/request/RequestLevel;

    move-result-object v0

    sget-object v1, Lme/panpf/sketch/request/RequestLevel;->LOCAL:Lme/panpf/sketch/request/RequestLevel;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    invoke-virtual {v0}, Lme/panpf/sketch/uri/UriModel;->isFromNet()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->sketch:Lme/panpf/sketch/Sketch;

    .line 387
    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v2, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lme/panpf/sketch/uri/UriModel;->getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/DiskCache;->exist(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x10002

    .line 389
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 390
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->key:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "LoadHelper"

    const-string v2, "Request cancel. %s. %s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 393
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    sget-object v1, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    iget-boolean v2, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackCanceled(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/CancelCause;Z)V

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private submitRequest()Lme/panpf/sketch/request/LoadRequest;
    .locals 9

    .line 401
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    invoke-static {v0, v1}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackStarted(Lme/panpf/sketch/request/Listener;Z)V

    .line 403
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getRequestFactory()Lme/panpf/sketch/request/RequestFactory;

    move-result-object v1

    .line 404
    iget-object v2, p0, Lme/panpf/sketch/request/LoadHelper;->sketch:Lme/panpf/sketch/Sketch;

    iget-object v3, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    iget-object v4, p0, Lme/panpf/sketch/request/LoadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v5, p0, Lme/panpf/sketch/request/LoadHelper;->key:Ljava/lang/String;

    iget-object v6, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    iget-object v7, p0, Lme/panpf/sketch/request/LoadHelper;->loadListener:Lme/panpf/sketch/request/LoadListener;

    iget-object v8, p0, Lme/panpf/sketch/request/LoadHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    invoke-virtual/range {v1 .. v8}, Lme/panpf/sketch/request/RequestFactory;->newLoadRequest(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/LoadOptions;Lme/panpf/sketch/request/LoadListener;Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/LoadRequest;

    move-result-object v0

    .line 405
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadRequest;->setSync(Z)V

    const v1, 0x10002

    .line 407
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 408
    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->key:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "LoadHelper"

    const-string v3, "Run dispatch submitted. %s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 410
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadRequest;->submit()V

    return-object v0
.end method


# virtual methods
.method public bitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 209
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public cacheProcessedImageInDisk()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 246
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public commit()Lme/panpf/sketch/request/LoadRequest;
    .locals 2

    .line 305
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 306
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot sync perform the load in the UI thread "

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 309
    :cond_1
    :goto_0
    invoke-direct {p0}, Lme/panpf/sketch/request/LoadHelper;->checkParam()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    return-object v1

    .line 313
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadHelper;->preProcessOptions()V

    .line 315
    invoke-direct {p0}, Lme/panpf/sketch/request/LoadHelper;->checkRequestLevel()Z

    move-result v0

    if-nez v0, :cond_3

    return-object v1

    .line 319
    :cond_3
    invoke-direct {p0}, Lme/panpf/sketch/request/LoadHelper;->submitRequest()Lme/panpf/sketch/request/LoadRequest;

    move-result-object v0

    return-object v0
.end method

.method public decodeGifImage()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 106
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setDecodeGifImage(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public disableBitmapPool()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 94
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public disableCacheInDisk()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 82
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public disableCorrectImageOrientation()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 258
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public downloadProgressListener(Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/LoadHelper;
    .locals 0

    .line 282
    iput-object p1, p0, Lme/panpf/sketch/request/LoadHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    return-object p0
.end method

.method public inPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 222
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public lowQualityImage()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 183
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setLowQualityImage(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public maxSize(II)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 133
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/request/LoadOptions;->setMaxSize(II)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public maxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 119
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public options(Lme/panpf/sketch/request/LoadOptions;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 270
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->copy(Lme/panpf/sketch/request/LoadOptions;)V

    return-object p0
.end method

.method protected preProcessOptions()V
    .locals 4

    .line 344
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    .line 347
    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/LoadOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 348
    instance-of v2, v1, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    if-eqz v2, :cond_0

    .line 350
    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lme/panpf/sketch/request/LoadOptions;->setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/LoadOptions;

    move-object v1, v2

    :cond_0
    if-eqz v1, :cond_2

    .line 354
    invoke-virtual {v1}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v2

    if-lez v2, :cond_1

    goto :goto_0

    .line 355
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Resize width and height must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 360
    :cond_2
    :goto_0
    iget-object v2, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->getMaxSize()Lme/panpf/sketch/request/MaxSize;

    move-result-object v2

    if-nez v2, :cond_3

    .line 362
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v2

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getDefaultImageMaxSize(Landroid/content/Context;)Lme/panpf/sketch/request/MaxSize;

    move-result-object v2

    .line 363
    iget-object v3, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v3, v2}, Lme/panpf/sketch/request/LoadOptions;->setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/LoadOptions;

    :cond_3
    if-eqz v2, :cond_5

    .line 367
    invoke-virtual {v2}, Lme/panpf/sketch/request/MaxSize;->getWidth()I

    move-result v3

    if-gtz v3, :cond_5

    invoke-virtual {v2}, Lme/panpf/sketch/request/MaxSize;->getHeight()I

    move-result v2

    if-lez v2, :cond_4

    goto :goto_1

    .line 368
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "MaxSize width or height must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 373
    :cond_5
    :goto_1
    iget-object v2, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->getProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v2

    if-nez v2, :cond_6

    if-eqz v1, :cond_6

    .line 374
    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getResizeProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v2

    invoke-virtual {v1, v2}, Lme/panpf/sketch/request/LoadOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/LoadOptions;

    .line 378
    :cond_6
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getOptionsFilterManager()Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 381
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->uri:Ljava/lang/String;

    iget-object v1, p0, Lme/panpf/sketch/request/LoadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v2, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->makeKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/util/SketchUtils;->makeRequestKey(Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->key:Ljava/lang/String;

    return-void
.end method

.method public processor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 196
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public requestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    if-eqz p1, :cond_0

    .line 69
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/LoadOptions;

    :cond_0
    return-object p0
.end method

.method public resize(II)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 158
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/request/LoadOptions;->setResize(II)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public resize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 172
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/request/LoadOptions;->setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public resize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 145
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/LoadOptions;->setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method

.method public sync()Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    const/4 v0, 0x1

    .line 294
    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadHelper;->sync:Z

    return-object p0
.end method

.method public thumbnailMode()Lme/panpf/sketch/request/LoadHelper;
    .locals 2

    .line 234
    iget-object v0, p0, Lme/panpf/sketch/request/LoadHelper;->loadOptions:Lme/panpf/sketch/request/LoadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/LoadOptions;->setThumbnailMode(Z)Lme/panpf/sketch/request/LoadOptions;

    return-object p0
.end method
