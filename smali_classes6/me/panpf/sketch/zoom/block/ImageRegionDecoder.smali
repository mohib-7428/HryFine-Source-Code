.class public Lme/panpf/sketch/zoom/block/ImageRegionDecoder;
.super Ljava/lang/Object;
.source "ImageRegionDecoder.java"


# instance fields
.field private final exifOrientation:I

.field private imageSize:Landroid/graphics/Point;

.field private imageType:Lme/panpf/sketch/decode/ImageType;

.field private imageUri:Ljava/lang/String;

.field private regionDecoder:Landroid/graphics/BitmapRegionDecoder;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/Point;Lme/panpf/sketch/decode/ImageType;ILandroid/graphics/BitmapRegionDecoder;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->imageUri:Ljava/lang/String;

    .line 56
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->imageSize:Landroid/graphics/Point;

    .line 57
    iput-object p3, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->imageType:Lme/panpf/sketch/decode/ImageType;

    .line 58
    iput p4, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->exifOrientation:I

    .line 59
    iput-object p5, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->regionDecoder:Landroid/graphics/BitmapRegionDecoder;

    return-void
.end method

.method public static build(Landroid/content/Context;Ljava/lang/String;Z)Lme/panpf/sketch/zoom/block/ImageRegionDecoder;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-static {p0, p1}, Lme/panpf/sketch/uri/UriModel;->match(Landroid/content/Context;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 71
    :try_start_0
    invoke-virtual {v0, p0, p1, v1}, Lme/panpf/sketch/uri/UriModel;->getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;

    move-result-object v0
    :try_end_0
    .catch Lme/panpf/sketch/uri/GetDataSourceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    .line 78
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 79
    invoke-static {v0, v2}, Lme/panpf/sketch/decode/ImageDecodeUtils;->decodeBitmap(Lme/panpf/sketch/datasource/DataSource;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 80
    new-instance v6, Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {v6, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    .line 83
    invoke-static {p0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p0

    invoke-virtual {p0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Lme/panpf/sketch/Configuration;->getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;

    move-result-object p0

    const/4 v3, 0x0

    if-nez p2, :cond_0

    .line 87
    iget-object p2, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-virtual {p0, p2, v0}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->readExifOrientation(Ljava/lang/String;Lme/panpf/sketch/datasource/DataSource;)I

    move-result p2

    move v8, p2

    goto :goto_0

    :cond_0
    move v8, v3

    .line 89
    :goto_0
    invoke-virtual {p0, v6, v8}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->rotateSize(Landroid/graphics/Point;I)V

    .line 94
    :try_start_1
    invoke-interface {v0}, Lme/panpf/sketch/datasource/DataSource;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 95
    invoke-static {v1, v3}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    invoke-static {v1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 100
    iget-object p0, v2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {p0}, Lme/panpf/sketch/decode/ImageType;->valueOfMimeType(Ljava/lang/String;)Lme/panpf/sketch/decode/ImageType;

    move-result-object v7

    .line 102
    new-instance p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v9}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;-><init>(Ljava/lang/String;Landroid/graphics/Point;Lme/panpf/sketch/decode/ImageType;ILandroid/graphics/BitmapRegionDecoder;)V

    return-object p0

    :catchall_0
    move-exception p0

    .line 97
    invoke-static {v1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw p0

    :catch_0
    move-exception p0

    .line 73
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not be generated DataSource.  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 66
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unknown scheme uri. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 1

    .line 138
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->regionDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getExifOrientation()I
    .locals 1

    .line 120
    iget v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->exifOrientation:I

    return v0
.end method

.method public getImageSize()Landroid/graphics/Point;
    .locals 1

    .line 107
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->imageSize:Landroid/graphics/Point;

    return-object v0
.end method

.method public getImageType()Lme/panpf/sketch/decode/ImageType;
    .locals 1

    .line 111
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->imageType:Lme/panpf/sketch/decode/ImageType;

    return-object v0
.end method

.method public getImageUri()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->imageUri:Ljava/lang/String;

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 125
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->regionDecoder:Landroid/graphics/BitmapRegionDecoder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public recycle()V
    .locals 1

    .line 130
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->regionDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->recycle()V

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->regionDecoder:Landroid/graphics/BitmapRegionDecoder;

    :cond_0
    return-void
.end method
