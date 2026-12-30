.class public Lme/panpf/sketch/decode/ThumbnailModeDecodeHelper;
.super Lme/panpf/sketch/decode/DecodeHelper;
.source "ThumbnailModeDecodeHelper.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "ThumbnailModeDecodeHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lme/panpf/sketch/decode/DecodeHelper;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;Landroid/graphics/BitmapFactory$Options;I)Lme/panpf/sketch/decode/DecodeResult;
    .locals 23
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

    .line 76
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;

    move-result-object v15

    .line 77
    invoke-virtual {v15, v2, v4}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->rotateSize(Landroid/graphics/BitmapFactory$Options;I)V

    .line 80
    iget-boolean v0, v3, Landroid/graphics/BitmapFactory$Options;->inPreferQualityOverSpeed:Z

    const/4 v14, 0x1

    if-nez v0, :cond_0

    .line 82
    iput-boolean v14, v3, Landroid/graphics/BitmapFactory$Options;->inPreferQualityOverSpeed:Z

    .line 86
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v6

    .line 88
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v7

    invoke-virtual {v7}, Lme/panpf/sketch/Configuration;->getResizeCalculator()Lme/panpf/sketch/decode/ResizeCalculator;

    move-result-object v16

    .line 89
    iget v7, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 90
    invoke-virtual {v6}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v19

    invoke-virtual {v6}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v20

    invoke-virtual {v6}, Lme/panpf/sketch/request/Resize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v21

    const/16 v22, 0x0

    move/from16 v17, v7

    move/from16 v18, v8

    .line 89
    invoke-virtual/range {v16 .. v22}, Lme/panpf/sketch/decode/ResizeCalculator;->calculator(IIIILandroid/widget/ImageView$ScaleType;Z)Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    move-result-object v13

    .line 94
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v7

    invoke-virtual {v7}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v7

    move-object/from16 v8, p3

    .line 95
    invoke-virtual {v7, v5, v8}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseSmallerThumbnails(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/ImageType;)Z

    move-result v21

    .line 96
    iget-object v8, v13, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v17

    iget-object v8, v13, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v18

    .line 97
    invoke-virtual {v6}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v19

    invoke-virtual {v6}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v20

    move-object/from16 v16, v7

    .line 96
    invoke-virtual/range {v16 .. v21}, Lme/panpf/sketch/decode/ImageSizeCalculator;->calculateInSampleSize(IIIIZ)I

    move-result v6

    iput v6, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 99
    iget-object v6, v13, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    iget v7, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v15, v6, v7, v8, v4}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->reverseRotate(Landroid/graphics/Rect;III)V

    .line 101
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmapForRegionDecoder()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadOptions;->isBitmapPoolDisabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 102
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    .line 103
    iget-object v6, v13, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-static {v3, v6, v0}, Lme/panpf/sketch/cache/BitmapPoolUtils;->setInBitmapFromPoolForRegionDecoder(Landroid/graphics/BitmapFactory$Options;Landroid/graphics/Rect;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 108
    :cond_1
    :try_start_0
    iget-object v0, v13, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-static {v1, v0, v3}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeRegionBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v17, v15

    move v15, v14

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v12, v0

    .line 110
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v16

    .line 111
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v7

    .line 112
    invoke-static {v12, v3, v14}, Lme/panpf/sketch/decode/ImageDecodeUtils;->isInBitmapDecodeError(Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 113
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getUri()Ljava/lang/String;

    move-result-object v8

    iget v9, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v10, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v11, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    const/4 v0, 0x1

    move-object/from16 v6, v16

    move-object/from16 p3, v12

    move-object v5, v13

    move-object/from16 v13, p5

    move-object/from16 v17, v15

    move v15, v14

    move v14, v0

    invoke-static/range {v6 .. v14}, Lme/panpf/sketch/decode/ImageDecodeUtils;->recycleInBitmapOnDecodeError(Lme/panpf/sketch/ErrorTracker;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)V

    .line 117
    :try_start_1
    iget-object v0, v5, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-static {v1, v0, v3}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeRegionBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_0
    const/4 v5, 0x0

    .line 135
    const-string v6, "ThumbnailModeDecodeHelper"

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v7

    if-nez v7, :cond_3

    .line 141
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-le v7, v15, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-le v7, v15, :cond_2

    .line 149
    new-instance v1, Lme/panpf/sketch/decode/ImageAttrs;

    iget-object v5, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {v1, v5, v6, v7, v4}, Lme/panpf/sketch/decode/ImageAttrs;-><init>(Ljava/lang/String;III)V

    .line 150
    new-instance v5, Lme/panpf/sketch/decode/BitmapDecodeResult;

    invoke-direct {v5, v1, v0}, Lme/panpf/sketch/decode/BitmapDecodeResult;-><init>(Lme/panpf/sketch/decode/ImageAttrs;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v15}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setProcessed(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;

    move-result-object v7

    move-object/from16 v9, p0

    move-object/from16 v8, p1

    move-object/from16 v1, v17

    .line 153
    :try_start_2
    invoke-virtual {v9, v1, v7, v4, v8}, Lme/panpf/sketch/decode/ThumbnailModeDecodeHelper;->correctOrientation(Lme/panpf/sketch/decode/ImageOrientationCorrector;Lme/panpf/sketch/decode/DecodeResult;ILme/panpf/sketch/request/LoadRequest;)V
    :try_end_2
    .catch Lme/panpf/sketch/decode/CorrectOrientationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 158
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v6, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const-string v10, "ThumbnailModeDecodeHelper"

    move-object v1, v0

    move v2, v4

    move v3, v5

    move v4, v6

    move-object/from16 v5, p1

    move-object v6, v10

    invoke-static/range {v1 .. v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeSuccess(Landroid/graphics/Bitmap;IIILme/panpf/sketch/request/LoadRequest;Ljava/lang/String;)V

    return-object v7

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 155
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_CORRECT_ORIENTATION_FAIL:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_2
    move-object/from16 v9, p0

    move-object/from16 v8, p1

    .line 142
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 143
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v2, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v4, v2, v7, v10}, [Ljava/lang/Object;

    move-result-object v2

    .line 142
    const-string v4, "Bitmap width or height less than or equal to 1px. imageSize: %dx%d. bitmapSize: %dx%d"

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 144
    invoke-static {v8, v1, v6, v2, v5}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 145
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 146
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v2, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_3
    move-object/from16 v9, p0

    move-object/from16 v8, p1

    .line 136
    const-string v0, "Bitmap invalid"

    invoke-static {v8, v1, v6, v0, v5}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 137
    new-instance v1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw v1

    :catchall_1
    move-exception v0

    move-object/from16 v9, p0

    move-object/from16 v8, p1

    .line 119
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object/from16 v1, v16

    move-object v2, v0

    move-object/from16 v3, p1

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/ErrorTracker;->onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 121
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    const-string v1, "InBitmap retry"

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v10, p3

    invoke-direct {v0, v1, v10, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    :cond_4
    move-object/from16 v9, p0

    move-object v8, v5

    move-object v10, v12

    move-object v1, v13

    .line 123
    iget v0, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v5, v1, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-static {v10, v0, v4, v5}, Lme/panpf/sketch/decode/ImageDecodeUtils;->isSrcRectDecodeError(Ljava/lang/Throwable;IILandroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 124
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/request/LoadRequest;->getUri()Ljava/lang/String;

    move-result-object v0

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget-object v7, v1, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    iget v8, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    move-object/from16 v1, v16

    move-object v2, v0

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v8}, Lme/panpf/sketch/ErrorTracker;->onDecodeRegionError(Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/Rect;I)V

    .line 126
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    const-string v1, "Because srcRect"

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v1, v10, v2}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0

    .line 128
    :cond_5
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v6, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object/from16 v1, v16

    move-object v2, v10

    move-object/from16 v3, p1

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/ErrorTracker;->onDecodeNormalImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 130
    new-instance v0, Lme/panpf/sketch/decode/DecodeException;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v0, v10, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v0
.end method

.method public match(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;)Z
    .locals 2

    .line 52
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object p2

    .line 53
    invoke-virtual {p2}, Lme/panpf/sketch/request/LoadOptions;->isThumbnailMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 54
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 55
    invoke-static {p3}, Lme/panpf/sketch/util/SketchUtils;->formatSupportBitmapRegionDecoder(Lme/panpf/sketch/decode/ImageType;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {p2}, Lme/panpf/sketch/request/LoadOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object p2

    if-nez p2, :cond_1

    .line 61
    const-string p1, "ThumbnailModeDecodeHelper"

    const-string p2, "thumbnailMode need resize "

    invoke-static {p1, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 66
    :cond_1
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object p1

    .line 67
    iget p3, p4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget p4, p4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 68
    invoke-virtual {p2}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result p2

    .line 67
    invoke-virtual {p1, p3, p4, v0, p2}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseThumbnailMode(IIII)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v1
.end method
