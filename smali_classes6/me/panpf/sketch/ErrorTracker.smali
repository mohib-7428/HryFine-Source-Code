.class public Lme/panpf/sketch/ErrorTracker;
.super Ljava/lang/Object;
.source "ErrorTracker.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "ErrorTracker"


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 33
    iput-object p1, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onBitmapRecycledOnDisplay(Lme/panpf/sketch/request/DisplayRequest;Lme/panpf/sketch/drawable/SketchDrawable;)V
    .locals 1

    .line 159
    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayRequest;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Lme/panpf/sketch/drawable/SketchDrawable;->getInfo()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 158
    const-string p2, "ErrorTracker"

    const-string v0, "onBitmapRecycledOnDisplay. imageUri=%s, drawable=%s"

    invoke-static {p2, v0, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onBlockSortError(Ljava/lang/IllegalArgumentException;Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/IllegalArgumentException;",
            "Ljava/util/List<",
            "Lme/panpf/sketch/zoom/block/Block;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p3, :cond_0

    .line 150
    const-string p1, "useLegacyMergeSort. "

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 151
    :goto_0
    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->blockListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "ErrorTracker"

    const-string p3, "onBlockSortError. %s%s"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onDecodeGifImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V
    .locals 0

    .line 79
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p3, p5, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 78
    const-string p2, "ErrorTracker"

    const-string p3, "onDecodeGifImageError. outWidth=%d, outHeight=%d + outMimeType=%s. %s"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V
    .locals 7

    .line 93
    instance-of p1, p1, Ljava/lang/OutOfMemoryError;

    const-string v0, "ErrorTracker"

    if-eqz p1, :cond_0

    .line 94
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v1

    .line 95
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v3

    .line 96
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v5

    .line 97
    iget-object p1, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    invoke-static {p1, v1, v2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p1

    .line 98
    iget-object v1, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    .line 99
    iget-object v2, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    invoke-static {v2, v5, v6}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    .line 100
    const-string v3, "OutOfMemoryError. appMemoryInfo: maxMemory=%s, freeMemory=%s, totalMemory=%s"

    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 105
    :cond_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p3, p5, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 104
    const-string p2, "onDecodeNormalImageError. outWidth=%d, outHeight=%d, outMimeType=%s. %s"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onDecodeRegionError(Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/Rect;I)V
    .locals 6

    .line 194
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p6}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v0, p1

    move-object v3, p4

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    .line 193
    const-string p2, "ErrorTracker"

    const-string p3, "onDecodeRegionError. imageUri=%s, imageSize=%dx%d, imageMimeType= %s, srcRect=%s, inSampleSize=%d"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onDownloadError(Lme/panpf/sketch/request/DownloadRequest;Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onInBitmapDecodeError(Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;ILandroid/graphics/Bitmap;)V
    .locals 8

    .line 177
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 178
    invoke-virtual {p7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p7}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v0, p1

    move-object v3, p4

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p1

    .line 175
    const-string p2, "ErrorTracker"

    const-string p3, "onInBitmapException. imageUri=%s, imageSize=%dx%d, imageMimeType= %s, inSampleSize=%d, inBitmapSize=%dx%d, inBitmapByteCount=%d"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onInstallDiskCacheError(Ljava/lang/Exception;Ljava/io/File;)V
    .locals 2

    .line 46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    filled-new-array {v0, p1, v1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 45
    const-string p2, "ErrorTracker"

    const-string v0, "onInstallDiskCacheError. %s: %s. SDCardState: %s. cacheDir: %s"

    invoke-static {p2, v0, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onNotFoundGifSoError(Ljava/lang/Throwable;)V
    .locals 2

    .line 55
    const-string p1, "Didn\'t find \u201clibpl_droidsonroids_gif.so\u201d file, unable decode the GIF images. Please go to \u201chttps://github.com/panpf/sketch\u201d find how to import the sketch-gif library"

    const-string v0, "ErrorTracker"

    invoke-static {v0, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    sget-object p1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 64
    const-string v1, "abis=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public onProcessImageError(Ljava/lang/Throwable;Ljava/lang/String;Lme/panpf/sketch/process/ImageProcessor;)V
    .locals 7

    .line 116
    instance-of p1, p1, Ljava/lang/OutOfMemoryError;

    const-string v0, "ErrorTracker"

    if-eqz p1, :cond_0

    .line 117
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v1

    .line 118
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v3

    .line 119
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v5

    .line 120
    iget-object p1, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    invoke-static {p1, v1, v2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p1

    .line 121
    iget-object v1, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    .line 122
    iget-object v2, p0, Lme/panpf/sketch/ErrorTracker;->context:Landroid/content/Context;

    invoke-static {v2, v5, v6}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    .line 123
    const-string v3, "OutOfMemoryError. appMemoryInfo: maxMemory=%s, freeMemory=%s, totalMemory=%s"

    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 128
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 127
    const-string p2, "onProcessImageError. imageUri: %s. processor: %s"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 200
    const-string v0, "ErrorTracker"

    return-object v0
.end method
