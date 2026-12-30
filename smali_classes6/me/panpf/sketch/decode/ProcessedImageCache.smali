.class public Lme/panpf/sketch/decode/ProcessedImageCache;
.super Ljava/lang/Object;
.source "ProcessedImageCache.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canUse(Lme/panpf/sketch/request/LoadOptions;)Z
    .locals 3

    .line 44
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->isCacheProcessedImageInDisk()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 48
    :cond_0
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->getMaxSize()Lme/panpf/sketch/request/MaxSize;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_5

    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 52
    :cond_1
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->getProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v0

    if-eqz v0, :cond_2

    return v2

    .line 56
    :cond_2
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->isThumbnailMode()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v0

    if-eqz v0, :cond_3

    return v2

    .line 61
    :cond_3
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->isCorrectImageOrientationDisabled()Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v1

    :cond_5
    :goto_0
    return v2
.end method

.method public canUseCacheProcessedImageInDisk(I)Z
    .locals 1

    const/16 v0, 0x8

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public checkDiskCache(Lme/panpf/sketch/request/LoadRequest;)Z
    .locals 2

    .line 76
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 77
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getProcessedDiskCacheKey()Ljava/lang/String;

    move-result-object p1

    .line 79
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 83
    :try_start_0
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->exist(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public getDiskCache(Lme/panpf/sketch/request/LoadRequest;)Lme/panpf/sketch/datasource/DiskCacheDataSource;
    .locals 2

    .line 94
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 95
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getProcessedDiskCacheKey()Ljava/lang/String;

    move-result-object p1

    .line 97
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    .line 98
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 102
    :try_start_0
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 111
    :cond_0
    new-instance v0, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v0, p1, v1}, Lme/panpf/sketch/datasource/DiskCacheDataSource;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lme/panpf/sketch/datasource/DiskCacheDataSource;->setFromProcessedCache(Z)Lme/panpf/sketch/datasource/DiskCacheDataSource;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 104
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public saveToDiskCache(Lme/panpf/sketch/request/LoadRequest;Landroid/graphics/Bitmap;)V
    .locals 5

    .line 118
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 119
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getProcessedDiskCacheKey()Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    .line 122
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 125
    :try_start_0
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 128
    invoke-interface {v2}, Lme/panpf/sketch/cache/DiskCache$Entry;->delete()Z

    .line 131
    :cond_0
    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/DiskCache;->edit(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Editor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 136
    :try_start_1
    new-instance v2, Ljava/io/BufferedOutputStream;

    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Editor;->newOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    const/16 v4, 0x2000

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_1
    .catch Lme/panpf/sketch/util/DiskLruCache$EditorChangedException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Lme/panpf/sketch/util/DiskLruCache$FileNotExistException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 137
    :try_start_2
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->bitmapConfigToCompressFormat(Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v0

    const/16 v3, 0x64

    invoke-virtual {p2, v0, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 138
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Editor;->commit()V
    :try_end_2
    .catch Lme/panpf/sketch/util/DiskLruCache$EditorChangedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lme/panpf/sketch/util/DiskLruCache$FileNotExistException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 152
    :try_start_3
    invoke-static {v2}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_6

    :catchall_0
    move-exception p1

    move-object v0, v2

    goto :goto_5

    :catch_0
    move-exception p2

    move-object v0, v2

    goto :goto_0

    :catch_1
    move-exception p2

    move-object v0, v2

    goto :goto_2

    :catch_2
    move-exception p2

    move-object v0, v2

    goto :goto_3

    :catch_3
    move-exception p2

    move-object v0, v2

    goto :goto_4

    :catchall_1
    move-exception p1

    goto :goto_5

    :catch_4
    move-exception p2

    .line 149
    :goto_0
    :try_start_4
    invoke-virtual {p2}, Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;->printStackTrace()V

    .line 150
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 152
    :goto_1
    :try_start_5
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_6

    :catch_5
    move-exception p2

    .line 146
    :goto_2
    :try_start_6
    invoke-virtual {p2}, Lme/panpf/sketch/util/DiskLruCache$ClosedException;->printStackTrace()V

    .line 147
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    goto :goto_1

    :catch_6
    move-exception p2

    .line 143
    :goto_3
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 144
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    goto :goto_1

    :catch_7
    move-exception p2

    .line 140
    :goto_4
    invoke-virtual {p2}, Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;->printStackTrace()V

    .line 141
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    .line 152
    :goto_5
    :try_start_7
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 156
    :cond_1
    :goto_6
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_2
    move-exception p1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 163
    const-string v0, "ProcessedImageCache"

    return-object v0
.end method
