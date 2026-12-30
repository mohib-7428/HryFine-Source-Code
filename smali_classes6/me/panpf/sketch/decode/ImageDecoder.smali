.class public Lme/panpf/sketch/decode/ImageDecoder;
.super Ljava/lang/Object;
.source "ImageDecoder.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "ImageDecoder"


# instance fields
.field private decodeHelperList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lme/panpf/sketch/decode/DecodeHelper;",
            ">;"
        }
    .end annotation
.end field

.field private resultProcessorList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lme/panpf/sketch/decode/ResultProcessor;",
            ">;"
        }
    .end annotation
.end field

.field private timeAnalyze:Lme/panpf/sketch/decode/DecodeTimeAnalyze;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lme/panpf/sketch/decode/DecodeTimeAnalyze;

    invoke-direct {v0}, Lme/panpf/sketch/decode/DecodeTimeAnalyze;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->timeAnalyze:Lme/panpf/sketch/decode/DecodeTimeAnalyze;

    .line 56
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->decodeHelperList:Ljava/util/List;

    .line 57
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->resultProcessorList:Ljava/util/List;

    .line 59
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->decodeHelperList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/decode/ProcessedCacheDecodeHelper;

    invoke-direct {v1}, Lme/panpf/sketch/decode/ProcessedCacheDecodeHelper;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->decodeHelperList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/decode/GifDecodeHelper;

    invoke-direct {v1}, Lme/panpf/sketch/decode/GifDecodeHelper;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->decodeHelperList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/decode/ThumbnailModeDecodeHelper;

    invoke-direct {v1}, Lme/panpf/sketch/decode/ThumbnailModeDecodeHelper;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->decodeHelperList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/decode/NormalDecodeHelper;

    invoke-direct {v1}, Lme/panpf/sketch/decode/NormalDecodeHelper;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->resultProcessorList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/decode/ProcessImageResultProcessor;

    invoke-direct {v1}, Lme/panpf/sketch/decode/ProcessImageResultProcessor;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->resultProcessorList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/decode/ProcessedResultCacheProcessor;

    invoke-direct {v1}, Lme/panpf/sketch/decode/ProcessedResultCacheProcessor;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private doDecode(Lme/panpf/sketch/request/LoadRequest;)Lme/panpf/sketch/decode/DecodeResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/DecodeException;
        }
    .end annotation

    .line 120
    const-string v0, "ImageDecoder"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getDataSourceWithPressedCache()Lme/panpf/sketch/datasource/DataSource;

    move-result-object v9
    :try_end_0
    .catch Lme/panpf/sketch/uri/GetDataSourceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 128
    iput-boolean v2, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 130
    :try_start_1
    invoke-static {v9, v6}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    iget v3, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-le v3, v2, :cond_7

    iget v3, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v3, v2, :cond_7

    .line 145
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/request/LoadOptions;->isCorrectImageOrientationDisabled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 146
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/Configuration;->getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;

    move-result-object v3

    .line 147
    iget-object v4, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-virtual {v3, v4, v9}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->readExifOrientation(Ljava/lang/String;Lme/panpf/sketch/datasource/DataSource;)I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move v8, v3

    .line 150
    iget-object v3, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {v3}, Lme/panpf/sketch/decode/ImageType;->valueOfMimeType(Ljava/lang/String;)Lme/panpf/sketch/decode/ImageType;

    move-result-object v5

    .line 153
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 155
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/request/LoadOptions;->isInPreferQualityOverSpeed()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 156
    iput-boolean v2, v7, Landroid/graphics/BitmapFactory$Options;->inPreferQualityOverSpeed:Z

    .line 160
    :cond_1
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->getBitmapConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    if-nez v2, :cond_2

    if-eqz v5, :cond_2

    .line 162
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->isLowQualityImage()Z

    move-result v2

    invoke-virtual {v5, v2}, Lme/panpf/sketch/decode/ImageType;->getConfig(Z)Landroid/graphics/Bitmap$Config;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_3

    .line 165
    iput-object v2, v7, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 169
    :cond_3
    iget-object v2, p0, Lme/panpf/sketch/decode/ImageDecoder;->decodeHelperList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lme/panpf/sketch/decode/DecodeHelper;

    .line 170
    invoke-virtual {v3, p1, v9, v5, v6}, Lme/panpf/sketch/decode/DecodeHelper;->match(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v2, v3

    move-object v3, p1

    move-object v4, v9

    .line 171
    invoke-virtual/range {v2 .. v8}, Lme/panpf/sketch/decode/DecodeHelper;->decode(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;Landroid/graphics/BitmapFactory$Options;I)Lme/panpf/sketch/decode/DecodeResult;

    move-result-object v2

    goto :goto_1

    :cond_5
    move-object v2, v1

    :goto_1
    if-eqz v2, :cond_6

    .line 177
    invoke-interface {v9}, Lme/panpf/sketch/datasource/DataSource;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object p1

    invoke-interface {v2, p1}, Lme/panpf/sketch/decode/DecodeResult;->setImageFrom(Lme/panpf/sketch/request/ImageFrom;)V

    return-object v2

    .line 180
    :cond_6
    const-string v2, "No matching DecodeHelper"

    invoke-static {p1, v1, v0, v2, v1}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 181
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    const-string v0, "No matched DecodeHelper"

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_NO_MATCHING_DECODE_HELPER:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, v0, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1

    .line 138
    :cond_7
    iget v2, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Image width or height less than or equal to 1px. imageSize: %dx%d"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 139
    invoke-static {p1, v9, v0, v2, v1}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 140
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_BOUND_RESULT_IMAGE_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, v2, v0}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1

    :catchall_0
    move-exception v1

    .line 132
    const-string v2, "Unable read bound information"

    invoke-static {p1, v9, v0, v2, v1}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 133
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_READ_BOUND_INFORMATION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, v2, v1, v0}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1

    :catch_0
    move-exception v2

    .line 122
    const-string v3, "Unable create DataSource"

    invoke-static {p1, v1, v0, v3, v2}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeError(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 123
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_CREATE_DATA_SOURCE:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, v3, v2, v0}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1
.end method

.method private doProcess(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/DecodeResult;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/ProcessException;
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 193
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->isBanProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->resultProcessorList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/decode/ResultProcessor;

    .line 198
    invoke-interface {v1, p1, p2}, Lme/panpf/sketch/decode/ResultProcessor;->process(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/DecodeResult;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public decode(Lme/panpf/sketch/request/LoadRequest;)Lme/panpf/sketch/decode/DecodeResult;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/DecodeException;
        }
    .end annotation

    const v0, 0x40002

    const/4 v1, 0x0

    .line 80
    :try_start_0
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 81
    iget-object v2, p0, Lme/panpf/sketch/decode/ImageDecoder;->timeAnalyze:Lme/panpf/sketch/decode/DecodeTimeAnalyze;

    invoke-virtual {v2}, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeStart()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x0

    .line 83
    :goto_0
    invoke-direct {p0, p1}, Lme/panpf/sketch/decode/ImageDecoder;->doDecode(Lme/panpf/sketch/request/LoadRequest;)Lme/panpf/sketch/decode/DecodeResult;

    move-result-object v1

    .line 84
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageDecoder;->timeAnalyze:Lme/panpf/sketch/decode/DecodeTimeAnalyze;

    const-string v4, "ImageDecoder"

    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v3, v4, v5}, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeEnd(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lme/panpf/sketch/decode/DecodeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    :cond_1
    :try_start_1
    invoke-direct {p0, p1, v1}, Lme/panpf/sketch/decode/ImageDecoder;->doProcess(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/DecodeResult;)V
    :try_end_1
    .catch Lme/panpf/sketch/decode/ProcessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lme/panpf/sketch/decode/DecodeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v1

    :catch_0
    move-exception v0

    .line 91
    :try_start_2
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v2

    invoke-interface {v1, v2}, Lme/panpf/sketch/decode/DecodeResult;->recycle(Lme/panpf/sketch/cache/BitmapPool;)V

    .line 92
    new-instance v2, Lme/panpf/sketch/decode/DecodeException;

    sget-object v3, Lme/panpf/sketch/request/ErrorCause;->DECODE_PROCESS_IMAGE_FAIL:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {v2, v0, v3}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw v2
    :try_end_2
    .catch Lme/panpf/sketch/decode/DecodeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_2

    .line 103
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    invoke-interface {v1, p1}, Lme/panpf/sketch/decode/DecodeResult;->recycle(Lme/panpf/sketch/cache/BitmapPool;)V

    .line 105
    :cond_2
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, v0, v1}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1

    :catch_1
    move-exception v0

    if-eqz v1, :cond_3

    .line 98
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    invoke-interface {v1, p1}, Lme/panpf/sketch/decode/DecodeResult;->recycle(Lme/panpf/sketch/cache/BitmapPool;)V

    .line 100
    :cond_3
    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 205
    const-string v0, "ImageDecoder"

    return-object v0
.end method
