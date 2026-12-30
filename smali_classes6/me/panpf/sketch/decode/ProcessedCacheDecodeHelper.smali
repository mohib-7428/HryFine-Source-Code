.class public Lme/panpf/sketch/decode/ProcessedCacheDecodeHelper;
.super Lme/panpf/sketch/decode/DecodeHelper;
.source "ProcessedCacheDecodeHelper.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "ProcessedCacheDecodeHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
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

    const/4 v15, 0x1

    .line 52
    iput v15, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 55
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadOptions;->isBitmapPoolDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    .line 57
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v7, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {v3, v4, v6, v7, v0}, Lme/panpf/sketch/cache/BitmapPoolUtils;->setInBitmapFromPool(Landroid/graphics/BitmapFactory$Options;IILjava/lang/String;Lme/panpf/sketch/cache/BitmapPool;)Z

    :cond_0
    const/4 v4, 0x0

    .line 63
    :try_start_0
    invoke-static {v1, v3}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    move-object v7, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v14, v0

    .line 65
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v16

    .line 66
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v7

    .line 67
    invoke-static {v14, v3, v4}, Lme/panpf/sketch/decode/ImageDecodeUtils;->isInBitmapDecodeError(Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 68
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

    .line 72
    :try_start_1
    invoke-static {v1, v3}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    goto :goto_0

    :goto_1
    const/4 v6, 0x0

    .line 84
    const-string v8, "ProcessedCacheDecodeHelper"

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 90
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-le v0, v15, :cond_3

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-le v0, v15, :cond_3

    .line 101
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getDataSource()Lme/panpf/sketch/datasource/DataSource;

    move-result-object v1
    :try_end_2
    .catch Lme/panpf/sketch/uri/GetDataSourceException; {:try_start_2 .. :try_end_2} :catch_0

    .line 107
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 108
    iput-boolean v15, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 110
    :try_start_3
    invoke-static {v1, v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v8, v0

    .line 112
    invoke-virtual {v8}, Ljava/lang/Throwable;->printStackTrace()V

    .line 115
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;

    move-result-object v0

    .line 118
    iget-object v8, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 121
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v8

    invoke-virtual {v8}, Lme/panpf/sketch/request/LoadOptions;->isCorrectImageOrientationDisabled()Z

    move-result v8

    if-nez v8, :cond_1

    .line 122
    iget-object v4, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-virtual {v0, v4, v1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->readExifOrientation(Ljava/lang/String;Lme/panpf/sketch/datasource/DataSource;)I

    move-result v4

    .line 125
    :cond_1
    new-instance v1, Lme/panpf/sketch/decode/ImageAttrs;

    iget-object v8, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget v9, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {v1, v8, v9, v6, v4}, Lme/panpf/sketch/decode/ImageAttrs;-><init>(Ljava/lang/String;III)V

    goto :goto_3

    .line 127
    :cond_2
    new-instance v1, Lme/panpf/sketch/decode/ImageAttrs;

    iget-object v4, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    move/from16 v9, p6

    invoke-direct {v1, v4, v6, v8, v9}, Lme/panpf/sketch/decode/ImageAttrs;-><init>(Ljava/lang/String;III)V

    :goto_3
    move-object v8, v1

    .line 130
    invoke-virtual {v8}, Lme/panpf/sketch/decode/ImageAttrs;->getExifOrientation()I

    move-result v1

    invoke-virtual {v0, v8, v1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->rotateSize(Lme/panpf/sketch/decode/ImageAttrs;I)V

    .line 132
    iget v0, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v6, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const-string v9, "ProcessedCacheDecodeHelper"

    move-object v1, v7

    move v2, v0

    move v3, v4

    move v4, v6

    move-object/from16 v5, p1

    move-object v6, v9

    invoke-static/range {v1 .. v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeSuccess(Landroid/graphics/Bitmap;IIILme/panpf/sketch/request/LoadRequest;Ljava/lang/String;)V

    .line 133
    new-instance v0, Lme/panpf/sketch/decode/BitmapDecodeResult;

    invoke-direct {v0, v8, v7}, Lme/panpf/sketch/decode/BitmapDecodeResult;-><init>(Lme/panpf/sketch/decode/ImageAttrs;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v15}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setBanProcess(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 103
    const-string v0, "Unable create DataSource"

    invoke-static {v5, v6, v8, v0, v1}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 104
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_CREATE_DATA_SOURCE:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    .line 91
    :cond_3
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v3, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 92
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v2, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v2, v4, v9}, [Ljava/lang/Object;

    move-result-object v2

    .line 91
    const-string v3, "Bitmap width or height less than or equal to 1px. imageSize: %dx%d. bitmapSize: %dx%d"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v5, v1, v8, v0, v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 95
    new-instance v1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw v1

    .line 85
    :cond_4
    const-string v0, "Bitmap invalid"

    invoke-static {v5, v1, v8, v0, v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    new-instance v1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw v1

    :catchall_2
    move-exception v0

    move-object v3, v0

    .line 74
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object/from16 v1, v16

    move-object v2, v3

    move-object/from16 v3, p1

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/ErrorTracker;->onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 75
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    const-string v1, "InBitmap retry"

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v7, v17

    invoke-direct {v0, v1, v7, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_5
    move-object v7, v14

    .line 78
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object/from16 v1, v16

    move-object v2, v7

    move-object/from16 v3, p1

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/ErrorTracker;->onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 79
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v7, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0
.end method

.method public match(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;)Z
    .locals 0

    .line 45
    instance-of p1, p2, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    if-eqz p1, :cond_0

    check-cast p2, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    invoke-virtual {p2}, Lme/panpf/sketch/datasource/DiskCacheDataSource;->isFromProcessedCache()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
