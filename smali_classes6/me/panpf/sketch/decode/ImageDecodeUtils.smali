.class public Lme/panpf/sketch/decode/ImageDecodeUtils;
.super Ljava/lang/Object;
.source "ImageDecodeUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 52
    :try_start_0
    invoke-interface {p0}, Lme/panpf/sketch/datasource/DataSource;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 53
    :try_start_1
    invoke-static {p0, v0, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return-object p1

    :catchall_0
    move-exception p1

    move-object v0, p0

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw p1
.end method

.method static decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-eqz p4, :cond_0

    .line 108
    invoke-static {p4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    :cond_0
    instance-of v0, p1, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    if-eqz v0, :cond_2

    .line 112
    check-cast p1, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    invoke-virtual {p1}, Lme/panpf/sketch/datasource/DiskCacheDataSource;->getDiskCacheEntry()Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p1

    .line 113
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Entry;->getFile()Ljava/io/File;

    move-result-object v0

    .line 114
    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Entry;->delete()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 115
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p3, p1, p0, p4}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Decode failed. %s. Disk cache deleted. fileLength=%d. %s"

    invoke-static {p2, p1, p0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 117
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p3, p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Decode failed. %s. Disk cache can not be deleted. fileLength=%d. %s"

    invoke-static {p2, p1, p0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 119
    :cond_2
    instance-of p4, p1, Lme/panpf/sketch/datasource/FileDataSource;

    if-eqz p4, :cond_4

    .line 120
    check-cast p1, Lme/panpf/sketch/datasource/FileDataSource;

    const/4 p4, 0x0

    invoke-virtual {p1, p4, p4}, Lme/panpf/sketch/datasource/FileDataSource;->getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    goto :goto_0

    :cond_3
    const-wide/16 v0, -0x1

    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p3, p4, p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 122
    const-string p1, "Decode failed. %s. filePath=%s, fileLength=%d. %s"

    invoke-static {p2, p1, p0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 125
    :cond_4
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadRequest;->getUri()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Decode failed. %s. %s"

    invoke-static {p2, p1, p0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :goto_1
    return-void
.end method

.method public static decodeRegionBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 2

    const/4 v0, 0x0

    .line 69
    :try_start_0
    invoke-interface {p0}, Lme/panpf/sketch/datasource/DataSource;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x0

    .line 77
    :try_start_1
    invoke-static {p0, v1}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 85
    invoke-virtual {v0, p1, p2}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 86
    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->recycle()V

    .line 87
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 79
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 82
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return-object v0

    :goto_0
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 71
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return-object v0
.end method

.method static decodeSuccess(Landroid/graphics/Bitmap;IIILme/panpf/sketch/request/LoadRequest;Ljava/lang/String;)V
    .locals 12

    move-object/from16 v0, p5

    const v1, 0x10002

    .line 92
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 93
    invoke-virtual/range {p4 .. p4}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/request/LoadOptions;->getMaxSize()Lme/panpf/sketch/request/MaxSize;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 94
    invoke-virtual/range {p4 .. p4}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/request/LoadOptions;->getMaxSize()Lme/panpf/sketch/request/MaxSize;

    move-result-object v1

    .line 95
    invoke-virtual/range {p4 .. p4}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v2

    .line 98
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1}, Lme/panpf/sketch/request/MaxSize;->getWidth()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1}, Lme/panpf/sketch/request/MaxSize;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getTargetSizeScale()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 99
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual/range {p4 .. p4}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v11

    filled-new-array/range {v3 .. v11}, [Ljava/lang/Object;

    move-result-object v1

    .line 96
    const-string v2, "Decode bitmap. originalSize=%dx%d, targetSize=%dx%d, targetSizeScale=%s, inSampleSize=%d, finalSize=%dx%d. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual/range {p4 .. p4}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Decode bitmap. bitmapSize=%dx%d. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public static isInBitmapDecodeError(Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 135
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmapForRegionDecoder()Z

    move-result p2

    if-nez p2, :cond_1

    return v0

    .line 139
    :cond_0
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result p2

    if-nez p2, :cond_1

    return v0

    .line 144
    :cond_1
    instance-of p2, p0, Ljava/lang/IllegalArgumentException;

    if-nez p2, :cond_2

    return v0

    .line 148
    :cond_2
    iget-object p1, p1, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    if-nez p1, :cond_3

    return v0

    .line 152
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 153
    const-string p1, "Problem decoding into existing bitmap"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "bitmap"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    const/4 v0, 0x1

    :cond_5
    return v0
.end method

.method public static isSrcRectDecodeError(Ljava/lang/Throwable;IILandroid/graphics/Rect;)Z
    .locals 3

    .line 183
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 187
    :cond_0
    instance-of v0, p0, Ljava/lang/IllegalArgumentException;

    if-nez v0, :cond_1

    return v1

    .line 191
    :cond_1
    iget v0, p3, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x1

    if-lt v0, p1, :cond_5

    iget v0, p3, Landroid/graphics/Rect;->top:I

    if-lt v0, p2, :cond_5

    iget v0, p3, Landroid/graphics/Rect;->right:I

    if-gt v0, p1, :cond_5

    iget p1, p3, Landroid/graphics/Rect;->bottom:I

    if-le p1, p2, :cond_2

    goto :goto_0

    .line 195
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 196
    const-string p1, "rectangle is outside the image srcRect"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "srcRect"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    move v1, v2

    :cond_4
    return v1

    :cond_5
    :goto_0
    return v2
.end method

.method public static recycleInBitmapOnDecodeError(Lme/panpf/sketch/ErrorTracker;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)V
    .locals 10

    move-object/from16 v0, p7

    if-eqz p8, :cond_0

    .line 164
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmapForRegionDecoder()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 168
    :cond_0
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 173
    :cond_1
    iget v8, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    iget-object v9, v0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    invoke-virtual/range {v2 .. v9}, Lme/panpf/sketch/ErrorTracker;->onInBitmapDecodeError(Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;ILandroid/graphics/Bitmap;)V

    .line 175
    iget-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    move-object v2, p1

    invoke-static {v1, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    const/4 v1, 0x0

    .line 176
    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    return-void
.end method
