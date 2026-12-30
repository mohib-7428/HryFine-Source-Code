.class public abstract Lme/panpf/sketch/uri/AbsDiskCacheUriModel;
.super Lme/panpf/sketch/uri/UriModel;
.source "AbsDiskCacheUriModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Content:",
        "Ljava/lang/Object;",
        ">",
        "Lme/panpf/sketch/uri/UriModel;"
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "AbsDiskCacheUriModel"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lme/panpf/sketch/uri/UriModel;-><init>()V

    return-void
.end method

.method private readContent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lme/panpf/sketch/datasource/DataSource;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 74
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->getContent(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 76
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v1

    .line 77
    invoke-interface {v1, p3}, Lme/panpf/sketch/cache/DiskCache;->edit(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Editor;

    move-result-object v2

    .line 79
    const-string v3, "AbsDiskCacheUriModel"

    if-eqz v2, :cond_0

    .line 81
    :try_start_0
    new-instance v4, Ljava/io/BufferedOutputStream;

    invoke-interface {v2}, Lme/panpf/sketch/cache/DiskCache$Editor;->newOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    const/16 v6, 0x2000

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 83
    invoke-interface {v2}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 84
    invoke-virtual {p0, v0, p1}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->closeContent(Ljava/lang/Object;Landroid/content/Context;)V

    .line 86
    const-string p1, "Open output stream exception. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 87
    invoke-static {v3, p3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 88
    new-instance p2, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 91
    :cond_0
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 95
    :goto_0
    :try_start_1
    invoke-virtual {p0, v0, v4}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->outContent(Ljava/lang/Object;Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 104
    invoke-static {v4}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 105
    invoke-virtual {p0, v0, p1}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->closeContent(Ljava/lang/Object;Landroid/content/Context;)V

    if-eqz v2, :cond_1

    .line 110
    :try_start_2
    invoke-interface {v2}, Lme/panpf/sketch/cache/DiskCache$Editor;->commit()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Lme/panpf/sketch/util/DiskLruCache$EditorChangedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lme/panpf/sketch/util/DiskLruCache$FileNotExistException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    goto :goto_1

    :catch_3
    move-exception p1

    goto :goto_1

    :catch_4
    move-exception p1

    .line 112
    :goto_1
    invoke-interface {v2}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 113
    const-string p3, "Commit disk cache exception. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 114
    invoke-static {v3, p1, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 115
    new-instance p3, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p3, p2, p1}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :cond_1
    :goto_2
    if-nez v2, :cond_2

    .line 120
    new-instance p1, Lme/panpf/sketch/datasource/ByteArrayDataSource;

    check-cast v4, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    sget-object p3, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, p2, p3}, Lme/panpf/sketch/datasource/ByteArrayDataSource;-><init>([BLme/panpf/sketch/request/ImageFrom;)V

    return-object p1

    .line 122
    :cond_2
    invoke-interface {v1, p3}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 124
    new-instance p2, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    sget-object p3, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/datasource/DiskCacheDataSource;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p2

    .line 126
    :cond_3
    const-string p1, "Not found disk cache after save. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 127
    invoke-static {v3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    new-instance p2, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p2, p1}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_0
    move-exception p3

    if-eqz v2, :cond_4

    .line 98
    :try_start_3
    invoke-interface {v2}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 100
    :cond_4
    const-string v1, "Output data exception. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 101
    invoke-static {v3, p3, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 102
    new-instance v1, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {v1, p2, p3}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p2

    .line 104
    invoke-static {v4}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 105
    invoke-virtual {p0, v0, p1}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->closeContent(Ljava/lang/Object;Landroid/content/Context;)V

    throw p2
.end method


# virtual methods
.method protected abstract closeContent(Ljava/lang/Object;Landroid/content/Context;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TContent;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation
.end method

.method protected abstract getContent(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")TContent;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation
.end method

.method public final getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 50
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p3

    invoke-virtual {p3}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object p3

    .line 51
    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-interface {p3, v0}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 55
    new-instance p1, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    sget-object p2, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, v1, p2}, Lme/panpf/sketch/datasource/DiskCacheDataSource;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p1

    .line 58
    :cond_0
    invoke-interface {p3, v0}, Lme/panpf/sketch/cache/DiskCache;->getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    .line 59
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 61
    :try_start_0
    invoke-interface {p3, v0}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 63
    new-instance p1, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    sget-object p2, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, p3, p2}, Lme/panpf/sketch/datasource/DiskCacheDataSource;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    .line 65
    :cond_1
    :try_start_1
    invoke-direct {p0, p1, p2, v0}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;->readContent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lme/panpf/sketch/datasource/DataSource;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method protected abstract outContent(Ljava/lang/Object;Ljava/io/OutputStream;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TContent;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
