.class public Lme/panpf/sketch/decode/NormalDecodeHelper;
.super Lme/panpf/sketch/decode/DecodeHelper;
.source "NormalDecodeHelper.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "NormalDecodeHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lme/panpf/sketch/decode/DecodeHelper;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;Landroid/graphics/BitmapFactory$Options;I)Lme/panpf/sketch/decode/DecodeResult;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/DecodeException;
        }
    .end annotation

    move-object/from16 v5, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move/from16 v4, p6

    .line 48
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;

    move-result-object v15

    .line 49
    invoke-virtual {v15, v2, v4}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->rotateSize(Landroid/graphics/BitmapFactory$Options;I)V

    .line 52
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadOptions;->getMaxSize()Lme/panpf/sketch/request/MaxSize;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v6

    invoke-virtual {v6}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v7

    move-object/from16 v6, p3

    .line 55
    invoke-virtual {v7, v5, v6}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseSmallerThumbnails(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/ImageType;)Z

    move-result v12

    .line 56
    iget v8, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v9, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 57
    invoke-virtual {v0}, Lme/panpf/sketch/request/MaxSize;->getWidth()I

    move-result v10

    invoke-virtual {v0}, Lme/panpf/sketch/request/MaxSize;->getHeight()I

    move-result v11

    .line 56
    invoke-virtual/range {v7 .. v12}, Lme/panpf/sketch/decode/ImageSizeCalculator;->calculateInSampleSize(IIIIZ)I

    move-result v0

    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 61
    :cond_0
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadOptions;->isBitmapPoolDisabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 62
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    .line 63
    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v8, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {v3, v6, v7, v8, v0}, Lme/panpf/sketch/cache/BitmapPoolUtils;->setInBitmapFromPool(Landroid/graphics/BitmapFactory$Options;IILjava/lang/String;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 69
    :cond_1
    :try_start_0
    invoke-static {v1, v3}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v14, v0

    .line 71
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v16

    .line 72
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v7

    const/4 v0, 0x0

    .line 73
    invoke-static {v14, v3, v0}, Lme/panpf/sketch/decode/ImageDecodeUtils;->isInBitmapDecodeError(Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 74
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getUri()Ljava/lang/String;

    move-result-object v8

    iget v9, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v10, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v11, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    const/4 v0, 0x0

    move-object/from16 v6, v16

    move-object v12, v14

    move-object/from16 v13, p5

    move-object/from16 v17, v14

    move v14, v0

    invoke-static/range {v6 .. v14}, Lme/panpf/sketch/decode/ImageDecodeUtils;->recycleInBitmapOnDecodeError(Lme/panpf/sketch/ErrorTracker;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)V

    .line 78
    :try_start_1
    invoke-static {v1, v3}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_0
    const/4 v6, 0x0

    .line 92
    const-string v7, "NormalDecodeHelper"

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v8

    if-nez v8, :cond_3

    .line 98
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v9, 0x1

    if-le v8, v9, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-le v8, v9, :cond_2

    .line 106
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getProcessedImageCache()Lme/panpf/sketch/decode/ProcessedImageCache;

    move-result-object v1

    .line 107
    iget v6, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {v1, v6}, Lme/panpf/sketch/decode/ProcessedImageCache;->canUseCacheProcessedImageInDisk(I)Z

    move-result v1

    .line 109
    new-instance v6, Lme/panpf/sketch/decode/ImageAttrs;

    iget-object v7, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget v8, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v9, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {v6, v7, v8, v9, v4}, Lme/panpf/sketch/decode/ImageAttrs;-><init>(Ljava/lang/String;III)V

    .line 110
    new-instance v7, Lme/panpf/sketch/decode/BitmapDecodeResult;

    invoke-direct {v7, v6, v0}, Lme/panpf/sketch/decode/BitmapDecodeResult;-><init>(Lme/panpf/sketch/decode/ImageAttrs;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v1}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setProcessed(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;

    move-result-object v7

    move-object/from16 v8, p0

    .line 113
    :try_start_2
    invoke-virtual {v8, v15, v7, v4, v5}, Lme/panpf/sketch/decode/NormalDecodeHelper;->correctOrientation(Lme/panpf/sketch/decode/ImageOrientationCorrector;Lme/panpf/sketch/decode/DecodeResult;ILme/panpf/sketch/request/LoadRequest;)V
    :try_end_2
    .catch Lme/panpf/sketch/decode/CorrectOrientationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 118
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v9, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const-string v10, "NormalDecodeHelper"

    move-object v1, v0

    move v2, v4

    move v3, v6

    move v4, v9

    move-object/from16 v5, p1

    move-object v6, v10

    invoke-static/range {v1 .. v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeSuccess(Landroid/graphics/Bitmap;IIILme/panpf/sketch/request/LoadRequest;Ljava/lang/String;)V

    return-object v7

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 115
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_CORRECT_ORIENTATION_FAIL:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_2
    move-object/from16 v8, p0

    .line 99
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 100
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v2, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v4, v2, v9, v10}, [Ljava/lang/Object;

    move-result-object v2

    .line 99
    const-string v4, "Bitmap width or height less than or equal to 1px. imageSize: %dx%d. bitmapSize: %dx%d"

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 101
    invoke-static {v5, v1, v7, v2, v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 103
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v2, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_3
    move-object/from16 v8, p0

    .line 93
    const-string v0, "Bitmap invalid"

    invoke-static {v5, v1, v7, v0, v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    new-instance v1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw v1

    :catchall_1
    move-exception v0

    move-object/from16 v8, p0

    move-object v3, v0

    .line 80
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object/from16 v1, v16

    move-object v2, v3

    move-object/from16 v3, p1

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/ErrorTracker;->onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 82
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    const-string v1, "InBitmap retry"

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v7, v17

    invoke-direct {v0, v1, v7, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_4
    move-object/from16 v8, p0

    move-object v7, v14

    .line 85
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object/from16 v1, v16

    move-object v2, v7

    move-object/from16 v3, p1

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/ErrorTracker;->onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 87
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v7, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0
.end method

.method public match(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
