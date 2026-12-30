.class public Lme/panpf/sketch/request/FreeRideDisplayRequest;
.super Lme/panpf/sketch/request/DisplayRequest;
.source "FreeRideDisplayRequest.java"

# interfaces
.implements Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;


# instance fields
.field private displayFreeRideSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;Lme/panpf/sketch/request/ViewInfo;Lme/panpf/sketch/request/RequestAndViewBinder;Lme/panpf/sketch/request/DisplayListener;Lme/panpf/sketch/request/DownloadProgressListener;)V
    .locals 0

    .line 41
    invoke-direct/range {p0 .. p9}, Lme/panpf/sketch/request/DisplayRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;Lme/panpf/sketch/request/ViewInfo;Lme/panpf/sketch/request/RequestAndViewBinder;Lme/panpf/sketch/request/DisplayListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized byDisplayFreeRide(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)V
    .locals 1

    monitor-enter p0

    .line 94
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayFreeRideSet:Ljava/util/Set;

    if-nez v0, :cond_1

    .line 95
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 96
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayFreeRideSet:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 97
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayFreeRideSet:Ljava/util/Set;

    .line 99
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 102
    :cond_1
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayFreeRideSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 103
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public canByDisplayFreeRide()Z
    .locals 2

    .line 59
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v0

    .line 60
    invoke-interface {v0}, Lme/panpf/sketch/cache/MemoryCache;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/cache/MemoryCache;->isDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->isCacheInMemoryDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->isDecodeGifImage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 63
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->isSync()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getExecutor()Lme/panpf/sketch/request/RequestExecutor;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/RequestExecutor;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getDisplayFreeRideKey()Ljava/lang/String;
    .locals 1

    .line 51
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayFreeRideLog()Ljava/lang/String;
    .locals 2

    .line 46
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s@%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayFreeRideSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;",
            ">;"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayFreeRideSet:Ljava/util/Set;

    return-object v0
.end method

.method public declared-synchronized processDisplayFreeRide()Z
    .locals 5

    monitor-enter p0

    .line 112
    :try_start_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->isCacheInDiskDisabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 113
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v0

    .line 114
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getMemoryCacheKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/MemoryCache;->get(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 115
    invoke-virtual {v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 116
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getMemoryCacheKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lme/panpf/sketch/cache/MemoryCache;->remove(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    .line 117
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "memory cache drawable recycled. processFreeRideRequests. bitmap=%s. %s. %s"

    .line 118
    invoke-virtual {v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 117
    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v1, 0x0

    :cond_0
    if-eqz v1, :cond_1

    .line 124
    const-string v0, "%s:waitingUse:fromMemory"

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsWaitingUse(Ljava/lang/String;Z)V

    .line 126
    new-instance v0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    sget-object v3, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v0, v1, v3}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    .line 127
    new-instance v3, Lme/panpf/sketch/request/DisplayResult;

    sget-object v4, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v1

    invoke-direct {v3, v0, v4, v1}, Lme/panpf/sketch/request/DisplayResult;-><init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    iput-object v3, p0, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    .line 128
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->displayCompleted()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    monitor-exit p0

    return v2

    .line 133
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->submitRunLoad()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method protected runLoad()V
    .locals 1

    .line 83
    invoke-super {p0}, Lme/panpf/sketch/request/DisplayRequest;->runLoad()V

    .line 86
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->canByDisplayFreeRide()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getFreeRideManager()Lme/panpf/sketch/request/FreeRideManager;

    move-result-object v0

    .line 88
    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/FreeRideManager;->unregisterDisplayFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)V

    :cond_0
    return-void
.end method

.method protected submitRunLoad()V
    .locals 2

    .line 69
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->canByDisplayFreeRide()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getFreeRideManager()Lme/panpf/sketch/request/FreeRideManager;

    move-result-object v0

    .line 71
    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/FreeRideManager;->byDisplayFreeRide(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/FreeRideManager;->registerDisplayFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)V

    .line 78
    :cond_1
    invoke-super {p0}, Lme/panpf/sketch/request/DisplayRequest;->submitRunLoad()V

    return-void
.end method
