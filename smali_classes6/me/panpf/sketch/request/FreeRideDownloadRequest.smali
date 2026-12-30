.class public Lme/panpf/sketch/request/FreeRideDownloadRequest;
.super Lme/panpf/sketch/request/DownloadRequest;
.source "FreeRideDownloadRequest.java"

# interfaces
.implements Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;


# instance fields
.field private downloadFreeRideSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V
    .locals 0

    .line 36
    invoke-direct/range {p0 .. p7}, Lme/panpf/sketch/request/DownloadRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized byDownloadFreeRide(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)V
    .locals 1

    monitor-enter p0

    .line 85
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    if-nez v0, :cond_1

    .line 86
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 87
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    .line 90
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

    .line 93
    :cond_1
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 94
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

.method public canByDownloadFreeRide()Z
    .locals 2

    .line 51
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 52
    invoke-interface {v0}, Lme/panpf/sketch/cache/DiskCache;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/cache/DiskCache;->isDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 53
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getOptions()Lme/panpf/sketch/request/DownloadOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadOptions;->isCacheInDiskDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->isSync()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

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

.method public getDownloadFreeRideKey()Ljava/lang/String;
    .locals 1

    .line 41
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadFreeRideLog()Ljava/lang/String;
    .locals 2

    .line 46
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s@%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadFreeRideSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;",
            ">;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    return-object v0
.end method

.method public declared-synchronized processDownloadFreeRide()Z
    .locals 5

    monitor-enter p0

    .line 103
    :try_start_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 104
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getDiskCacheKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object v0

    if-eqz v0, :cond_1

    const v1, 0x10002

    .line 107
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 108
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getLogName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "from diskCache. processDownloadFreeRide. %s. %s"

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 110
    :cond_0
    new-instance v1, Lme/panpf/sketch/request/DownloadResult;

    sget-object v2, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/request/DownloadResult;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    iput-object v1, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadResult:Lme/panpf/sketch/request/DownloadResult;

    .line 111
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadCompleted()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 114
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->submitRunDownload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 115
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

.method protected runDownload()V
    .locals 1

    .line 74
    invoke-super {p0}, Lme/panpf/sketch/request/DownloadRequest;->runDownload()V

    .line 77
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->canByDownloadFreeRide()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getFreeRideManager()Lme/panpf/sketch/request/FreeRideManager;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/FreeRideManager;->unregisterDownloadFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)V

    :cond_0
    return-void
.end method

.method protected submitRunDownload()V
    .locals 2

    .line 60
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->canByDownloadFreeRide()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    invoke-virtual {p0}, Lme/panpf/sketch/request/FreeRideDownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getFreeRideManager()Lme/panpf/sketch/request/FreeRideManager;

    move-result-object v0

    .line 62
    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/FreeRideManager;->byDownloadFreeRide(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 65
    :cond_0
    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/FreeRideManager;->registerDownloadFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)V

    .line 69
    :cond_1
    invoke-super {p0}, Lme/panpf/sketch/request/DownloadRequest;->submitRunDownload()V

    return-void
.end method

.method public updateProgress(II)V
    .locals 3

    .line 121
    invoke-super {p0, p1, p2}, Lme/panpf/sketch/request/DownloadRequest;->updateProgress(II)V

    .line 123
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 124
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideDownloadRequest;->downloadFreeRideSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;

    if-eqz v1, :cond_0

    .line 125
    instance-of v2, v1, Lme/panpf/sketch/request/DownloadRequest;

    if-eqz v2, :cond_0

    .line 126
    check-cast v1, Lme/panpf/sketch/request/DownloadRequest;

    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/request/DownloadRequest;->updateProgress(II)V

    goto :goto_0

    :cond_1
    return-void
.end method
