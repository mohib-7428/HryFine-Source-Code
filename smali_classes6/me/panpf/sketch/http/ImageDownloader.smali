.class public Lme/panpf/sketch/http/ImageDownloader;
.super Ljava/lang/Object;
.source "ImageDownloader.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "ImageDownloader"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private doDownload(Lme/panpf/sketch/request/DownloadRequest;Ljava/lang/String;Lme/panpf/sketch/http/HttpStack;Lme/panpf/sketch/cache/DiskCache;Ljava/lang/String;)Lme/panpf/sketch/request/DownloadResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/request/CanceledException;,
            Lme/panpf/sketch/http/DownloadException;,
            Lme/panpf/sketch/http/RedirectsException;
        }
    .end annotation

    .line 160
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->CONNECTING:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p1, v0}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 164
    invoke-interface {p3, p2}, Lme/panpf/sketch/http/HttpStack;->getResponse(Ljava/lang/String;)Lme/panpf/sketch/http/HttpStack$Response;

    move-result-object p3

    .line 170
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v0

    const v1, 0x10002

    const-string v2, "ImageDownloader"

    if-eqz v0, :cond_1

    .line 171
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->releaseConnection()V

    .line 172
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 173
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Download canceled after opening the connection. %s. %s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 175
    :cond_0
    new-instance p1, Lme/panpf/sketch/request/CanceledException;

    invoke-direct {p1}, Lme/panpf/sketch/request/CanceledException;-><init>()V

    throw p1

    .line 181
    :cond_1
    :try_start_0
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->getCode()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_8

    const/16 v3, 0xc8

    if-eq v0, v3, :cond_7

    .line 190
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->releaseConnection()V

    const/16 p4, 0x12d

    if-eq v0, p4, :cond_2

    const/16 p4, 0x12e

    if-ne v0, p4, :cond_6

    .line 194
    :cond_2
    const-string p4, "Location"

    invoke-interface {p3, p4}, Lme/panpf/sketch/http/HttpStack$Response;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 195
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-nez p5, :cond_5

    .line 197
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getUri()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_4

    .line 198
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 199
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getUri()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p4, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Uri redirects. originUri: %s, newUri: %s. %s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 201
    :cond_3
    new-instance p1, Lme/panpf/sketch/http/RedirectsException;

    invoke-direct {p1, p4}, Lme/panpf/sketch/http/RedirectsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 203
    :cond_4
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getUri()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p5, p2, p4, v0}, [Ljava/lang/Object;

    move-result-object p2

    const-string p4, "Disable unlimited redirects, originUri: %s, redirectsUri=%s, newUri=%s. %s"

    invoke-static {v2, p4, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 206
    :cond_5
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getUri()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p4

    filled-new-array {p2, p4}, [Ljava/lang/Object;

    move-result-object p2

    const-string p4, "Uri redirects failed. newUri is empty, originUri: %s. %s"

    invoke-static {v2, p4, p2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 211
    :cond_6
    :goto_0
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->getHeadersString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 210
    const-string p2, "Response code exception. responseHeaders: %s. %s. %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 212
    invoke-static {v2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    new-instance p2, Lme/panpf/sketch/http/DownloadException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_RESPONSE_CODE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    .line 217
    :cond_7
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->getContentLength()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p2, v3, v5

    if-gtz p2, :cond_9

    .line 218
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->isContentChunked()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_1

    .line 219
    :cond_8
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->releaseConnection()V

    .line 221
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->getHeadersString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p3, p4, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 220
    const-string p2, "Content length exception. contentLength: %d, responseHeaders: %s. %s. %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 222
    invoke-static {v2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    new-instance p2, Lme/panpf/sketch/http/DownloadException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_CONTENT_LENGTH_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    .line 229
    :cond_9
    :goto_1
    :try_start_1
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->getContent()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_7

    .line 236
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 237
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 238
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 239
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Download canceled after get content. %s. %s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 241
    :cond_a
    new-instance p1, Lme/panpf/sketch/request/CanceledException;

    invoke-direct {p1}, Lme/panpf/sketch/request/CanceledException;-><init>()V

    throw p1

    .line 246
    :cond_b
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getOptions()Lme/panpf/sketch/request/DownloadOptions;

    move-result-object v5

    invoke-virtual {v5}, Lme/panpf/sketch/request/DownloadOptions;->isCacheInDiskDisabled()Z

    move-result v5

    if-nez v5, :cond_c

    .line 247
    invoke-interface {p4, p5}, Lme/panpf/sketch/cache/DiskCache;->edit(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Editor;

    move-result-object v5

    goto :goto_2

    :cond_c
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_d

    .line 252
    :try_start_2
    new-instance v6, Ljava/io/BufferedOutputStream;

    invoke-interface {v5}, Lme/panpf/sketch/cache/DiskCache$Editor;->newOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    const/16 v8, 0x2000

    invoke-direct {v6, v7, v8}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception p2

    .line 254
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 255
    invoke-interface {v5}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 256
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "Open disk cache exception. %s. %s"

    invoke-static {p3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 258
    new-instance p3, Lme/panpf/sketch/http/DownloadException;

    sget-object p4, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_OPEN_DISK_CACHE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p3

    .line 261
    :cond_d
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 265
    :goto_3
    sget-object v7, Lme/panpf/sketch/request/BaseRequest$Status;->READ_DATA:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p1, v7}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    long-to-int v7, v3

    .line 268
    :try_start_3
    invoke-direct {p0, p1, v0, v6, v7}, Lme/panpf/sketch/http/ImageDownloader;->readData(Lme/panpf/sketch/request/DownloadRequest;Ljava/io/InputStream;Ljava/io/OutputStream;I)I

    move-result v7
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Lme/panpf/sketch/request/CanceledException; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 282
    invoke-static {v6}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 283
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    if-gtz p2, :cond_e

    .line 287
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->isContentChunked()Z

    move-result p2

    if-nez p2, :cond_f

    :cond_e
    int-to-long v8, v7

    cmp-long p2, v8, v3

    if-nez p2, :cond_15

    :cond_f
    if-eqz v5, :cond_10

    .line 291
    :try_start_4
    invoke-interface {v5}, Lme/panpf/sketch/cache/DiskCache$Editor;->commit()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Lme/panpf/sketch/util/DiskLruCache$EditorChangedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lme/panpf/sketch/util/DiskLruCache$FileNotExistException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_5

    :catch_1
    move-exception p2

    goto :goto_4

    :catch_2
    move-exception p2

    goto :goto_4

    :catch_3
    move-exception p2

    goto :goto_4

    :catch_4
    move-exception p2

    .line 293
    :goto_4
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "Disk cache commit exception. %s. %s"

    invoke-static {p3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 294
    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 295
    new-instance p3, Lme/panpf/sketch/http/DownloadException;

    sget-object p4, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_DISK_CACHE_COMMIT_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p3

    :cond_10
    :goto_5
    if-nez v5, :cond_12

    .line 310
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_11

    .line 312
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p3, p4, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 311
    const-string p2, "Download success. Data is saved to disk cache. fileLength: %d/%d. %s. %s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 314
    :cond_11
    new-instance p1, Lme/panpf/sketch/request/DownloadResult;

    check-cast v6, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    sget-object p3, Lme/panpf/sketch/request/ImageFrom;->NETWORK:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, p2, p3}, Lme/panpf/sketch/request/DownloadResult;-><init>([BLme/panpf/sketch/request/ImageFrom;)V

    return-object p1

    .line 316
    :cond_12
    invoke-interface {p4, p5}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p2

    if-eqz p2, :cond_14

    .line 318
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p3

    if-eqz p3, :cond_13

    .line 320
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p3, p4, p5, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 319
    const-string p3, "Download success. data is saved to memory. fileLength: %d/%d. %s. %s"

    invoke-static {v2, p3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 322
    :cond_13
    new-instance p1, Lme/panpf/sketch/request/DownloadResult;

    sget-object p3, Lme/panpf/sketch/request/ImageFrom;->NETWORK:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, p2, p3}, Lme/panpf/sketch/request/DownloadResult;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p1

    .line 324
    :cond_14
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Not found disk cache after download success. %s. %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 325
    invoke-static {v2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    new-instance p2, Lme/panpf/sketch/http/DownloadException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_NOT_FOUND_DISK_CACHE_AFTER_SUCCESS:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    :cond_15
    if-eqz v5, :cond_16

    .line 300
    invoke-interface {v5}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 303
    :cond_16
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->isContentChunked()Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p4, p3, p5, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 302
    const-string p2, "The data is not fully read. contentLength:%d, completedLength:%d, ContentChunked:%s. %s. %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 304
    invoke-static {v2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    new-instance p2, Lme/panpf/sketch/http/DownloadException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_DATA_NOT_FULLY_READ:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    :catchall_0
    move-exception p1

    goto :goto_6

    :catch_5
    move-exception p1

    if-eqz v5, :cond_17

    .line 278
    :try_start_5
    invoke-interface {v5}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 280
    :cond_17
    throw p1

    :catch_6
    move-exception p2

    if-eqz v5, :cond_18

    .line 271
    invoke-interface {v5}, Lme/panpf/sketch/cache/DiskCache$Editor;->abort()V

    .line 273
    :cond_18
    const-string p3, "Read data exception. %s. %s"

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p4, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 274
    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 275
    new-instance p3, Lme/panpf/sketch/http/DownloadException;

    sget-object p4, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_READ_DATA_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 282
    :goto_6
    invoke-static {v6}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 283
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw p1

    :catch_7
    move-exception p1

    .line 231
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->releaseConnection()V

    .line 232
    throw p1

    :catch_8
    move-exception p2

    .line 183
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->releaseConnection()V

    .line 185
    invoke-interface {p3}, Lme/panpf/sketch/http/HttpStack$Response;->getHeadersString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p3, p4, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 184
    const-string p3, "Get response code exception. responseHeaders: %s. %s. %s"

    invoke-static {p3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 186
    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 187
    new-instance p3, Lme/panpf/sketch/http/DownloadException;

    sget-object p4, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_GET_RESPONSE_CODE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p3
.end method

.method private loopRetryDownload(Lme/panpf/sketch/request/DownloadRequest;Lme/panpf/sketch/cache/DiskCache;Ljava/lang/String;)Lme/panpf/sketch/request/DownloadResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/request/CanceledException;,
            Lme/panpf/sketch/http/DownloadException;
        }
    .end annotation

    .line 105
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHttpStack()Lme/panpf/sketch/http/HttpStack;

    move-result-object v0

    .line 107
    invoke-interface {v0}, Lme/panpf/sketch/http/HttpStack;->getMaxRetryCount()I

    move-result v7

    .line 108
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getUri()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move-object v8, v1

    move v9, v2

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, v8

    move-object v4, v0

    move-object v5, p2

    move-object v6, p3

    .line 111
    :try_start_0
    invoke-direct/range {v1 .. v6}, Lme/panpf/sketch/http/ImageDownloader;->doDownload(Lme/panpf/sketch/request/DownloadRequest;Ljava/lang/String;Lme/panpf/sketch/http/HttpStack;Lme/panpf/sketch/cache/DiskCache;Ljava/lang/String;)Lme/panpf/sketch/request/DownloadResult;

    move-result-object p1
    :try_end_0
    .catch Lme/panpf/sketch/http/RedirectsException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v1

    .line 115
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lme/panpf/sketch/ErrorTracker;->onDownloadError(Lme/panpf/sketch/request/DownloadRequest;Ljava/lang/Throwable;)V

    .line 117
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v2

    const-string v3, "ImageDownloader"

    if-eqz v2, :cond_1

    .line 118
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Download exception, but canceled. %s. %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const p2, 0x10002

    .line 119
    invoke-static {p2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 120
    invoke-static {v3, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 122
    :cond_0
    new-instance p2, Lme/panpf/sketch/http/DownloadException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_EXCEPTION_AND_CANCELED:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, v1, p3}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    .line 123
    :cond_1
    invoke-interface {v0, v1}, Lme/panpf/sketch/http/HttpStack;->canRetry(Ljava/lang/Throwable;)Z

    move-result v2

    if-eqz v2, :cond_2

    if-ge v9, v7, :cond_2

    .line 124
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    add-int/lit8 v9, v9, 0x1

    .line 126
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "Download exception but can retry. %s. %s"

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 127
    invoke-static {v3, v1, v2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    goto :goto_0

    .line 128
    :cond_2
    instance-of p2, v1, Lme/panpf/sketch/request/CanceledException;

    if-nez p2, :cond_4

    .line 130
    instance-of p2, v1, Lme/panpf/sketch/http/DownloadException;

    if-eqz p2, :cond_3

    .line 131
    check-cast v1, Lme/panpf/sketch/http/DownloadException;

    throw v1

    .line 133
    :cond_3
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Download failed. %s. %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-static {v3, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 135
    new-instance p2, Lme/panpf/sketch/http/DownloadException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, v1, p3}, Lme/panpf/sketch/http/DownloadException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    .line 129
    :cond_4
    check-cast v1, Lme/panpf/sketch/request/CanceledException;

    throw v1

    :catch_0
    move-exception v1

    .line 113
    invoke-virtual {v1}, Lme/panpf/sketch/http/RedirectsException;->getNewUrl()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_0
.end method

.method private readData(Lme/panpf/sketch/request/DownloadRequest;Ljava/io/InputStream;Ljava/io/OutputStream;I)I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/request/CanceledException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 347
    new-array v0, v0, [B

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move v4, v1

    .line 349
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v5

    if-eqz v5, :cond_4

    const p2, 0x10002

    .line 350
    invoke-static {p2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_3

    if-lez p4, :cond_2

    if-ne v4, p4, :cond_1

    goto :goto_1

    .line 352
    :cond_1
    const-string p2, "not read fully"

    goto :goto_2

    :cond_2
    :goto_1
    const-string p2, "read fully"

    .line 353
    :goto_2
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "ImageDownloader"

    const-string p3, "Download canceled in read data. %s. %s. %s"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 355
    :cond_3
    new-instance p1, Lme/panpf/sketch/request/CanceledException;

    invoke-direct {p1}, Lme/panpf/sketch/request/CanceledException;-><init>()V

    throw p1

    .line 358
    :cond_4
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_5

    .line 360
    invoke-virtual {p3, v0, v1, v5}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr v4, v5

    .line 364
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long v7, v5, v2

    const-wide/16 v9, 0x64

    cmp-long v7, v7, v9

    if-ltz v7, :cond_0

    .line 367
    invoke-virtual {p1, p4, v4}, Lme/panpf/sketch/request/DownloadRequest;->updateProgress(II)V

    move-wide v2, v5

    goto :goto_0

    .line 371
    :cond_5
    invoke-virtual {p1, p4, v4}, Lme/panpf/sketch/request/DownloadRequest;->updateProgress(II)V

    .line 375
    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V

    return v4
.end method


# virtual methods
.method public download(Lme/panpf/sketch/request/DownloadRequest;)Lme/panpf/sketch/request/DownloadResult;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/request/CanceledException;,
            Lme/panpf/sketch/http/DownloadException;
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 57
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getDiskCacheKey()Ljava/lang/String;

    move-result-object v1

    .line 61
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getOptions()Lme/panpf/sketch/request/DownloadOptions;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/request/DownloadOptions;->isCacheInDiskDisabled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 62
    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/DiskCache;->getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 65
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 69
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->isCanceled()Z

    move-result v3

    if-eqz v3, :cond_3

    const v0, 0x10002

    .line 70
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 71
    const-string v0, "ImageDownloader"

    const-string v1, "Download canceled after get disk cache edit lock. %s. %s"

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getThreadName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadRequest;->getKey()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 73
    :cond_2
    new-instance p1, Lme/panpf/sketch/request/CanceledException;

    invoke-direct {p1}, Lme/panpf/sketch/request/CanceledException;-><init>()V

    throw p1

    :cond_3
    if-eqz v2, :cond_5

    .line 77
    sget-object v3, Lme/panpf/sketch/request/BaseRequest$Status;->CHECK_DISK_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p1, v3}, Lme/panpf/sketch/request/DownloadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 78
    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 80
    new-instance p1, Lme/panpf/sketch/request/DownloadResult;

    sget-object v0, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, v3, v0}, Lme/panpf/sketch/request/DownloadResult;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_4

    .line 87
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_4
    return-object p1

    .line 84
    :cond_5
    :try_start_1
    invoke-direct {p0, p1, v0, v1}, Lme/panpf/sketch/http/ImageDownloader;->loopRetryDownload(Lme/panpf/sketch/request/DownloadRequest;Lme/panpf/sketch/cache/DiskCache;Ljava/lang/String;)Lme/panpf/sketch/request/DownloadResult;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_6

    .line 87
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_6
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_7
    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 382
    const-string v0, "ImageDownloader"

    return-object v0
.end method
