.class public final Lme/panpf/sketch/Configuration;
.super Ljava/lang/Object;
.source "Configuration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/Configuration$MemoryChangedListener;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "Configuration"


# instance fields
.field private bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

.field private context:Landroid/content/Context;

.field private decoder:Lme/panpf/sketch/decode/ImageDecoder;

.field private defaultDisplayer:Lme/panpf/sketch/display/ImageDisplayer;

.field private diskCache:Lme/panpf/sketch/cache/DiskCache;

.field private downloader:Lme/panpf/sketch/http/ImageDownloader;

.field private errorTracker:Lme/panpf/sketch/ErrorTracker;

.field private executor:Lme/panpf/sketch/request/RequestExecutor;

.field private freeRideManager:Lme/panpf/sketch/request/FreeRideManager;

.field private helperFactory:Lme/panpf/sketch/request/HelperFactory;

.field private httpStack:Lme/panpf/sketch/http/HttpStack;

.field private memoryCache:Lme/panpf/sketch/cache/MemoryCache;

.field private optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

.field private orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

.field private processedImageCache:Lme/panpf/sketch/decode/ProcessedImageCache;

.field private requestFactory:Lme/panpf/sketch/request/RequestFactory;

.field private resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

.field private resizeProcessor:Lme/panpf/sketch/process/ImageProcessor;

.field private sizeCalculator:Lme/panpf/sketch/decode/ImageSizeCalculator;

.field private uriModelManager:Lme/panpf/sketch/uri/UriModelManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 90
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->context:Landroid/content/Context;

    .line 92
    new-instance v0, Lme/panpf/sketch/uri/UriModelManager;

    invoke-direct {v0}, Lme/panpf/sketch/uri/UriModelManager;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->uriModelManager:Lme/panpf/sketch/uri/UriModelManager;

    .line 93
    new-instance v0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-direct {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    .line 96
    new-instance v0, Lme/panpf/sketch/cache/LruDiskCache;

    const/4 v1, 0x2

    const/high16 v2, 0x6400000

    invoke-direct {v0, p1, p0, v1, v2}, Lme/panpf/sketch/cache/LruDiskCache;-><init>(Landroid/content/Context;Lme/panpf/sketch/Configuration;II)V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->diskCache:Lme/panpf/sketch/cache/DiskCache;

    .line 97
    new-instance v0, Lme/panpf/sketch/cache/MemorySizeCalculator;

    invoke-direct {v0, p1}, Lme/panpf/sketch/cache/MemorySizeCalculator;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v1, Lme/panpf/sketch/cache/LruBitmapPool;

    invoke-virtual {v0}, Lme/panpf/sketch/cache/MemorySizeCalculator;->getBitmapPoolSize()I

    move-result v2

    invoke-direct {v1, p1, v2}, Lme/panpf/sketch/cache/LruBitmapPool;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lme/panpf/sketch/Configuration;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    .line 99
    new-instance v1, Lme/panpf/sketch/cache/LruMemoryCache;

    invoke-virtual {v0}, Lme/panpf/sketch/cache/MemorySizeCalculator;->getMemoryCacheSize()I

    move-result v0

    invoke-direct {v1, p1, v0}, Lme/panpf/sketch/cache/LruMemoryCache;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lme/panpf/sketch/Configuration;->memoryCache:Lme/panpf/sketch/cache/MemoryCache;

    .line 101
    new-instance v0, Lme/panpf/sketch/decode/ImageDecoder;

    invoke-direct {v0}, Lme/panpf/sketch/decode/ImageDecoder;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->decoder:Lme/panpf/sketch/decode/ImageDecoder;

    .line 102
    new-instance v0, Lme/panpf/sketch/request/RequestExecutor;

    invoke-direct {v0}, Lme/panpf/sketch/request/RequestExecutor;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->executor:Lme/panpf/sketch/request/RequestExecutor;

    .line 103
    new-instance v0, Lme/panpf/sketch/http/HurlStack;

    invoke-direct {v0}, Lme/panpf/sketch/http/HurlStack;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->httpStack:Lme/panpf/sketch/http/HttpStack;

    .line 104
    new-instance v0, Lme/panpf/sketch/http/ImageDownloader;

    invoke-direct {v0}, Lme/panpf/sketch/http/ImageDownloader;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->downloader:Lme/panpf/sketch/http/ImageDownloader;

    .line 105
    new-instance v0, Lme/panpf/sketch/decode/ImageSizeCalculator;

    invoke-direct {v0}, Lme/panpf/sketch/decode/ImageSizeCalculator;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->sizeCalculator:Lme/panpf/sketch/decode/ImageSizeCalculator;

    .line 106
    new-instance v0, Lme/panpf/sketch/request/FreeRideManager;

    invoke-direct {v0}, Lme/panpf/sketch/request/FreeRideManager;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->freeRideManager:Lme/panpf/sketch/request/FreeRideManager;

    .line 107
    new-instance v0, Lme/panpf/sketch/process/ResizeImageProcessor;

    invoke-direct {v0}, Lme/panpf/sketch/process/ResizeImageProcessor;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->resizeProcessor:Lme/panpf/sketch/process/ImageProcessor;

    .line 108
    new-instance v0, Lme/panpf/sketch/decode/ResizeCalculator;

    invoke-direct {v0}, Lme/panpf/sketch/decode/ResizeCalculator;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

    .line 109
    new-instance v0, Lme/panpf/sketch/display/DefaultImageDisplayer;

    invoke-direct {v0}, Lme/panpf/sketch/display/DefaultImageDisplayer;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->defaultDisplayer:Lme/panpf/sketch/display/ImageDisplayer;

    .line 110
    new-instance v0, Lme/panpf/sketch/decode/ProcessedImageCache;

    invoke-direct {v0}, Lme/panpf/sketch/decode/ProcessedImageCache;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->processedImageCache:Lme/panpf/sketch/decode/ProcessedImageCache;

    .line 111
    new-instance v0, Lme/panpf/sketch/decode/ImageOrientationCorrector;

    invoke-direct {v0}, Lme/panpf/sketch/decode/ImageOrientationCorrector;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    .line 113
    new-instance v0, Lme/panpf/sketch/request/HelperFactory;

    invoke-direct {v0}, Lme/panpf/sketch/request/HelperFactory;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->helperFactory:Lme/panpf/sketch/request/HelperFactory;

    .line 114
    new-instance v0, Lme/panpf/sketch/request/RequestFactory;

    invoke-direct {v0}, Lme/panpf/sketch/request/RequestFactory;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->requestFactory:Lme/panpf/sketch/request/RequestFactory;

    .line 115
    new-instance v0, Lme/panpf/sketch/ErrorTracker;

    invoke-direct {v0, p1}, Lme/panpf/sketch/ErrorTracker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/panpf/sketch/Configuration;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    .line 118
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lme/panpf/sketch/Configuration$MemoryChangedListener;

    invoke-direct {v1, p1}, Lme/panpf/sketch/Configuration$MemoryChangedListener;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void
.end method


# virtual methods
.method public getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;
    .locals 1

    .line 190
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 129
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getDecoder()Lme/panpf/sketch/decode/ImageDecoder;
    .locals 1

    .line 309
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->decoder:Lme/panpf/sketch/decode/ImageDecoder;

    return-object v0
.end method

.method public getDefaultDisplayer()Lme/panpf/sketch/display/ImageDisplayer;
    .locals 1

    .line 391
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->defaultDisplayer:Lme/panpf/sketch/display/ImageDisplayer;

    return-object v0
.end method

.method public getDiskCache()Lme/panpf/sketch/cache/DiskCache;
    .locals 1

    .line 158
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->diskCache:Lme/panpf/sketch/cache/DiskCache;

    return-object v0
.end method

.method public getDownloader()Lme/panpf/sketch/http/ImageDownloader;
    .locals 1

    .line 336
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->downloader:Lme/panpf/sketch/http/ImageDownloader;

    return-object v0
.end method

.method public getErrorTracker()Lme/panpf/sketch/ErrorTracker;
    .locals 1

    .line 613
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    return-object v0
.end method

.method public getExecutor()Lme/panpf/sketch/request/RequestExecutor;
    .locals 1

    .line 527
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->executor:Lme/panpf/sketch/request/RequestExecutor;

    return-object v0
.end method

.method public getFreeRideManager()Lme/panpf/sketch/request/FreeRideManager;
    .locals 1

    .line 500
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->freeRideManager:Lme/panpf/sketch/request/FreeRideManager;

    return-object v0
.end method

.method public getHelperFactory()Lme/panpf/sketch/request/HelperFactory;
    .locals 1

    .line 558
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->helperFactory:Lme/panpf/sketch/request/HelperFactory;

    return-object v0
.end method

.method public getHttpStack()Lme/panpf/sketch/http/HttpStack;
    .locals 1

    .line 282
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->httpStack:Lme/panpf/sketch/http/HttpStack;

    return-object v0
.end method

.method public getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;
    .locals 1

    .line 221
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->memoryCache:Lme/panpf/sketch/cache/MemoryCache;

    return-object v0
.end method

.method public getOptionsFilterManager()Lme/panpf/sketch/optionsfilter/OptionsFilterManager;
    .locals 1

    .line 148
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    return-object v0
.end method

.method public getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;
    .locals 1

    .line 363
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    return-object v0
.end method

.method public getProcessedImageCache()Lme/panpf/sketch/decode/ProcessedImageCache;
    .locals 1

    .line 253
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->processedImageCache:Lme/panpf/sketch/decode/ProcessedImageCache;

    return-object v0
.end method

.method public getRequestFactory()Lme/panpf/sketch/request/RequestFactory;
    .locals 1

    .line 585
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->requestFactory:Lme/panpf/sketch/request/RequestFactory;

    return-object v0
.end method

.method public getResizeCalculator()Lme/panpf/sketch/decode/ResizeCalculator;
    .locals 1

    .line 445
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

    return-object v0
.end method

.method public getResizeProcessor()Lme/panpf/sketch/process/ImageProcessor;
    .locals 1

    .line 418
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->resizeProcessor:Lme/panpf/sketch/process/ImageProcessor;

    return-object v0
.end method

.method public getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;
    .locals 1

    .line 472
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->sizeCalculator:Lme/panpf/sketch/decode/ImageSizeCalculator;

    return-object v0
.end method

.method public getUriModelManager()Lme/panpf/sketch/uri/UriModelManager;
    .locals 1

    .line 139
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->uriModelManager:Lme/panpf/sketch/uri/UriModelManager;

    return-object v0
.end method

.method public isInPreferQualityOverSpeedEnabled()Z
    .locals 1

    .line 710
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isInPreferQualityOverSpeedEnabled()Z

    move-result v0

    return v0
.end method

.method public isLowQualityImageEnabled()Z
    .locals 1

    .line 685
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isLowQualityImageEnabled()Z

    move-result v0

    return v0
.end method

.method public isMobileDataPauseDownloadEnabled()Z
    .locals 1

    .line 733
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isMobileDataPauseDownloadEnabled()Z

    move-result v0

    return v0
.end method

.method public isPauseDownloadEnabled()Z
    .locals 1

    .line 639
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseDownloadEnabled()Z

    move-result v0

    return v0
.end method

.method public isPauseLoadEnabled()Z
    .locals 1

    .line 662
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseLoadEnabled()Z

    move-result v0

    return v0
.end method

.method public setBitmapPool(Lme/panpf/sketch/cache/BitmapPool;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_1

    .line 204
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    .line 205
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    if-eqz v0, :cond_0

    .line 207
    invoke-interface {v0}, Lme/panpf/sketch/cache/BitmapPool;->close()V

    .line 209
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/Configuration;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "bitmapPool=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return-object p0
.end method

.method public setDecoder(Lme/panpf/sketch/decode/ImageDecoder;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 323
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->decoder:Lme/panpf/sketch/decode/ImageDecoder;

    .line 324
    invoke-virtual {p1}, Lme/panpf/sketch/decode/ImageDecoder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "decoder=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setDefaultDisplayer(Lme/panpf/sketch/display/ImageDisplayer;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 405
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->defaultDisplayer:Lme/panpf/sketch/display/ImageDisplayer;

    .line 406
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "defaultDisplayer=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setDiskCache(Lme/panpf/sketch/cache/DiskCache;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_1

    .line 172
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->diskCache:Lme/panpf/sketch/cache/DiskCache;

    .line 173
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->diskCache:Lme/panpf/sketch/cache/DiskCache;

    if-eqz v0, :cond_0

    .line 175
    invoke-interface {v0}, Lme/panpf/sketch/cache/DiskCache;->close()V

    .line 177
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/Configuration;->diskCache:Lme/panpf/sketch/cache/DiskCache;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "diskCache=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return-object p0
.end method

.method public setDownloader(Lme/panpf/sketch/http/ImageDownloader;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 350
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->downloader:Lme/panpf/sketch/http/ImageDownloader;

    .line 351
    invoke-virtual {p1}, Lme/panpf/sketch/http/ImageDownloader;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "downloader=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setErrorTracker(Lme/panpf/sketch/ErrorTracker;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 627
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    .line 628
    invoke-virtual {p1}, Lme/panpf/sketch/ErrorTracker;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "errorTracker=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setExecutor(Lme/panpf/sketch/request/RequestExecutor;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_1

    .line 541
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->executor:Lme/panpf/sketch/request/RequestExecutor;

    .line 542
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->executor:Lme/panpf/sketch/request/RequestExecutor;

    if-eqz v0, :cond_0

    .line 544
    invoke-virtual {v0}, Lme/panpf/sketch/request/RequestExecutor;->shutdown()V

    .line 546
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/Configuration;->executor:Lme/panpf/sketch/request/RequestExecutor;

    invoke-virtual {p1}, Lme/panpf/sketch/request/RequestExecutor;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "executor=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return-object p0
.end method

.method public setFreeRideManager(Lme/panpf/sketch/request/FreeRideManager;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 514
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->freeRideManager:Lme/panpf/sketch/request/FreeRideManager;

    .line 515
    invoke-virtual {p1}, Lme/panpf/sketch/request/FreeRideManager;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "freeRideManager=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setHelperFactory(Lme/panpf/sketch/request/HelperFactory;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 572
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->helperFactory:Lme/panpf/sketch/request/HelperFactory;

    .line 573
    invoke-virtual {p1}, Lme/panpf/sketch/request/HelperFactory;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "helperFactory=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setHttpStack(Lme/panpf/sketch/http/HttpStack;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 296
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->httpStack:Lme/panpf/sketch/http/HttpStack;

    .line 297
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "httpStack="

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setInPreferQualityOverSpeedEnabled(Z)Lme/panpf/sketch/Configuration;
    .locals 2

    .line 721
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isInPreferQualityOverSpeedEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 722
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->setInPreferQualityOverSpeedEnabled(Z)V

    .line 723
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "inPreferQualityOverSpeed=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setLowQualityImageEnabled(Z)Lme/panpf/sketch/Configuration;
    .locals 2

    .line 696
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isLowQualityImageEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 697
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->setLowQualityImageEnabled(Z)V

    .line 698
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "lowQualityImage=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setMemoryCache(Lme/panpf/sketch/cache/MemoryCache;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_1

    .line 235
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->memoryCache:Lme/panpf/sketch/cache/MemoryCache;

    .line 236
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->memoryCache:Lme/panpf/sketch/cache/MemoryCache;

    if-eqz v0, :cond_0

    .line 238
    invoke-interface {v0}, Lme/panpf/sketch/cache/MemoryCache;->close()V

    .line 240
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "memoryCache="

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return-object p0
.end method

.method public setMobileDataPauseDownloadEnabled(Z)Lme/panpf/sketch/Configuration;
    .locals 2

    .line 744
    invoke-virtual {p0}, Lme/panpf/sketch/Configuration;->isMobileDataPauseDownloadEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 745
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0, p0, p1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->setMobileDataPauseDownloadEnabled(Lme/panpf/sketch/Configuration;Z)V

    .line 746
    invoke-virtual {p0}, Lme/panpf/sketch/Configuration;->isMobileDataPauseDownloadEnabled()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "mobileDataPauseDownload=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setOrientationCorrector(Lme/panpf/sketch/decode/ImageOrientationCorrector;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 377
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    .line 378
    invoke-virtual {p1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "orientationCorrector=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setPauseDownloadEnabled(Z)Lme/panpf/sketch/Configuration;
    .locals 2

    .line 651
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseDownloadEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 652
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->setPauseDownloadEnabled(Z)V

    .line 653
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "pauseDownload=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setPauseLoadEnabled(Z)Lme/panpf/sketch/Configuration;
    .locals 2

    .line 674
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseLoadEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 675
    iget-object v0, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->setPauseLoadEnabled(Z)V

    .line 676
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "pauseLoad=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setProcessedImageCache(Lme/panpf/sketch/decode/ProcessedImageCache;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 267
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->processedImageCache:Lme/panpf/sketch/decode/ProcessedImageCache;

    .line 268
    invoke-virtual {p1}, Lme/panpf/sketch/decode/ProcessedImageCache;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "processedCache="

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setRequestFactory(Lme/panpf/sketch/request/RequestFactory;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 599
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->requestFactory:Lme/panpf/sketch/request/RequestFactory;

    .line 600
    invoke-virtual {p1}, Lme/panpf/sketch/request/RequestFactory;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "requestFactory=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setResizeCalculator(Lme/panpf/sketch/decode/ResizeCalculator;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 459
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

    .line 460
    invoke-virtual {p1}, Lme/panpf/sketch/decode/ResizeCalculator;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "resizeCalculator=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setResizeProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 432
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->resizeProcessor:Lme/panpf/sketch/process/ImageProcessor;

    .line 433
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "resizeProcessor=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public setSizeCalculator(Lme/panpf/sketch/decode/ImageSizeCalculator;)Lme/panpf/sketch/Configuration;
    .locals 2

    if-eqz p1, :cond_0

    .line 486
    iput-object p1, p0, Lme/panpf/sketch/Configuration;->sizeCalculator:Lme/panpf/sketch/decode/ImageSizeCalculator;

    .line 487
    invoke-virtual {p1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Configuration"

    const-string v1, "sizeCalculator=%s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 753
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Configuration: \nuriModelManager\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->uriModelManager:Lme/panpf/sketch/uri/UriModelManager;

    .line 754
    invoke-virtual {v1}, Lme/panpf/sketch/uri/UriModelManager;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\noptionsFilterManager\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    .line 755
    invoke-virtual {v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndiskCache\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->diskCache:Lme/panpf/sketch/cache/DiskCache;

    .line 757
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nbitmapPool\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    .line 758
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmemoryCache\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->memoryCache:Lme/panpf/sketch/cache/MemoryCache;

    .line 759
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nprocessedImageCache\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->processedImageCache:Lme/panpf/sketch/decode/ProcessedImageCache;

    .line 760
    invoke-virtual {v1}, Lme/panpf/sketch/decode/ProcessedImageCache;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nhttpStack\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->httpStack:Lme/panpf/sketch/http/HttpStack;

    .line 762
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndecoder\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->decoder:Lme/panpf/sketch/decode/ImageDecoder;

    .line 763
    invoke-virtual {v1}, Lme/panpf/sketch/decode/ImageDecoder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndownloader\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->downloader:Lme/panpf/sketch/http/ImageDownloader;

    .line 764
    invoke-virtual {v1}, Lme/panpf/sketch/http/ImageDownloader;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\norientationCorrector\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    .line 765
    invoke-virtual {v1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndefaultDisplayer\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->defaultDisplayer:Lme/panpf/sketch/display/ImageDisplayer;

    .line 767
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nresizeProcessor\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->resizeProcessor:Lme/panpf/sketch/process/ImageProcessor;

    .line 768
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nresizeCalculator\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

    .line 769
    invoke-virtual {v1}, Lme/panpf/sketch/decode/ResizeCalculator;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nsizeCalculator\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->sizeCalculator:Lme/panpf/sketch/decode/ImageSizeCalculator;

    .line 770
    invoke-virtual {v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nfreeRideManager\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->freeRideManager:Lme/panpf/sketch/request/FreeRideManager;

    .line 772
    invoke-virtual {v1}, Lme/panpf/sketch/request/FreeRideManager;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nexecutor\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->executor:Lme/panpf/sketch/request/RequestExecutor;

    .line 773
    invoke-virtual {v1}, Lme/panpf/sketch/request/RequestExecutor;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nhelperFactory\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->helperFactory:Lme/panpf/sketch/request/HelperFactory;

    .line 774
    invoke-virtual {v1}, Lme/panpf/sketch/request/HelperFactory;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nrequestFactory\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->requestFactory:Lme/panpf/sketch/request/RequestFactory;

    .line 775
    invoke-virtual {v1}, Lme/panpf/sketch/request/RequestFactory;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nerrorTracker\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    .line 776
    invoke-virtual {v1}, Lme/panpf/sketch/ErrorTracker;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\npauseDownload\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    .line 778
    invoke-virtual {v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseDownloadEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\npauseLoad\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    .line 779
    invoke-virtual {v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseLoadEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nlowQualityImage\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    .line 780
    invoke-virtual {v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isLowQualityImageEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ninPreferQualityOverSpeed\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/Configuration;->optionsFilterManager:Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    .line 781
    invoke-virtual {v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isInPreferQualityOverSpeedEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmobileDataPauseDownload\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 782
    invoke-virtual {p0}, Lme/panpf/sketch/Configuration;->isMobileDataPauseDownloadEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
