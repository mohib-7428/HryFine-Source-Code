.class public Lme/panpf/sketch/decode/ImageOrientationCorrector;
.super Ljava/lang/Object;
.source "ImageOrientationCorrector.java"


# static fields
.field public static final PAINT_FLAGS:I = 0x6


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getExifOrientationDegrees(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    const/16 p0, 0x10e

    goto :goto_0

    :pswitch_1
    const/16 p0, 0x5a

    goto :goto_0

    :pswitch_2
    const/16 p0, 0xb4

    :goto_0
    return p0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getExifOrientationTranslation(I)I
    .locals 1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 v0, 0x7

    if-eq p0, v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static initializeMatrixForExifRotation(ILandroid/graphics/Matrix;)V
    .locals 5

    const/high16 v0, 0x43870000    # 270.0f

    const/high16 v1, 0x42b40000    # 90.0f

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, -0x40800000    # -1.0f

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 116
    :pswitch_0
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    goto :goto_0

    .line 130
    :pswitch_1
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 131
    invoke-virtual {p1, v4, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_0

    .line 110
    :pswitch_2
    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    goto :goto_0

    .line 122
    :pswitch_3
    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 123
    invoke-virtual {p1, v4, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_0

    .line 126
    :pswitch_4
    invoke-virtual {p1, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 127
    invoke-virtual {p1, v4, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_0

    .line 113
    :pswitch_5
    invoke-virtual {p1, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    goto :goto_0

    .line 119
    :pswitch_6
    invoke-virtual {p1, v4, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static toName(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 65
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :pswitch_0
    const-string p0, "ROTATE_270"

    return-object p0

    .line 57
    :pswitch_1
    const-string p0, "TRANSVERSE"

    return-object p0

    .line 47
    :pswitch_2
    const-string p0, "ROTATE_90"

    return-object p0

    .line 49
    :pswitch_3
    const-string p0, "TRANSPOSE"

    return-object p0

    .line 53
    :pswitch_4
    const-string p0, "FLIP_VERTICAL"

    return-object p0

    .line 51
    :pswitch_5
    const-string p0, "ROTATE_180"

    return-object p0

    .line 59
    :pswitch_6
    const-string p0, "FLIP_HORIZONTAL"

    return-object p0

    .line 63
    :pswitch_7
    const-string p0, "NORMAL"

    return-object p0

    .line 61
    :pswitch_8
    const-string p0, "UNDEFINED"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public hasRotate(I)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public readExifOrientation(Ljava/io/InputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    new-instance v0, Lme/panpf/sketch/util/ExifInterface;

    invoke-direct {v0, p1}, Lme/panpf/sketch/util/ExifInterface;-><init>(Ljava/io/InputStream;)V

    .line 165
    const-string p1, "Orientation"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lme/panpf/sketch/util/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public readExifOrientation(Ljava/lang/String;Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->support(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 181
    :cond_0
    invoke-virtual {p0, p2}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->readExifOrientation(Ljava/io/InputStream;)I

    move-result p1

    return p1
.end method

.method public readExifOrientation(Ljava/lang/String;Lme/panpf/sketch/datasource/DataSource;)I
    .locals 1

    .line 192
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->support(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    .line 198
    :try_start_0
    invoke-interface {p2}, Lme/panpf/sketch/datasource/DataSource;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 199
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->readExifOrientation(Ljava/io/InputStream;)I

    move-result p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return p2

    :catchall_0
    move-exception p2

    goto :goto_0

    :catch_0
    move-exception p2

    .line 201
    :try_start_1
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return v0

    :goto_0
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw p2
.end method

.method public reverseRotate(Landroid/graphics/Rect;III)V
    .locals 2

    .line 308
    invoke-virtual {p0, p4}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->hasRotate(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 312
    :cond_0
    invoke-static {p4}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->getExifOrientationDegrees(I)I

    move-result p4

    rsub-int p4, p4, 0x168

    const/16 v0, 0x5a

    if-ne p4, v0, :cond_1

    .line 314
    iget p2, p1, Landroid/graphics/Rect;->top:I

    .line 315
    iget p4, p1, Landroid/graphics/Rect;->left:I

    iput p4, p1, Landroid/graphics/Rect;->top:I

    .line 316
    iget p4, p1, Landroid/graphics/Rect;->bottom:I

    sub-int p4, p3, p4

    iput p4, p1, Landroid/graphics/Rect;->left:I

    .line 317
    iget p4, p1, Landroid/graphics/Rect;->right:I

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p3, p2

    .line 318
    iput p3, p1, Landroid/graphics/Rect;->right:I

    goto :goto_0

    :cond_1
    const/16 v0, 0xb4

    if-ne p4, v0, :cond_2

    .line 320
    iget p4, p1, Landroid/graphics/Rect;->left:I

    iget v0, p1, Landroid/graphics/Rect;->top:I

    .line 321
    iget v1, p1, Landroid/graphics/Rect;->right:I

    sub-int v1, p2, v1

    iput v1, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p2, p4

    .line 322
    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 323
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    sub-int p2, p3, p2

    iput p2, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p3, v0

    .line 324
    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    :cond_2
    const/16 p3, 0x10e

    if-ne p4, p3, :cond_3

    .line 326
    iget p3, p1, Landroid/graphics/Rect;->left:I

    .line 327
    iget p4, p1, Landroid/graphics/Rect;->top:I

    iput p4, p1, Landroid/graphics/Rect;->left:I

    .line 328
    iget p4, p1, Landroid/graphics/Rect;->right:I

    sub-int p4, p2, p4

    iput p4, p1, Landroid/graphics/Rect;->top:I

    .line 329
    iget p4, p1, Landroid/graphics/Rect;->bottom:I

    iput p4, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p2, p3

    .line 330
    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    :cond_3
    :goto_0
    return-void
.end method

.method public rotate(Landroid/graphics/Bitmap;ILme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;
    .locals 6

    .line 214
    invoke-virtual {p0, p2}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->hasRotate(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 218
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 219
    invoke-static {p2, v0}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->initializeMatrixForExifRotation(ILandroid/graphics/Matrix;)V

    .line 222
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 223
    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 224
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    float-to-int v3, v3

    .line 225
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v4

    float-to-int v4, v4

    .line 228
    invoke-static {p2}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->getExifOrientationDegrees(I)I

    move-result p2

    .line 229
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    .line 230
    :cond_1
    rem-int/lit8 p2, p2, 0x5a

    if-eqz p2, :cond_2

    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq v1, p2, :cond_2

    .line 231
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 234
    :cond_2
    invoke-interface {p3, v3, v4, v1}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 236
    iget p3, v2, Landroid/graphics/RectF;->left:F

    neg-float p3, p3

    iget v1, v2, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {v0, p3, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 238
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 239
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 240
    invoke-virtual {p3, p1, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-object p2
.end method

.method public rotateSize(Landroid/graphics/BitmapFactory$Options;I)V
    .locals 4

    .line 269
    invoke-virtual {p0, p2}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->hasRotate(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 273
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 274
    invoke-static {p2, v0}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->initializeMatrixForExifRotation(ILandroid/graphics/Matrix;)V

    .line 275
    new-instance p2, Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v1, v1

    iget v2, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p2, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 276
    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 278
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 279
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    return-void
.end method

.method public rotateSize(Landroid/graphics/Point;I)V
    .locals 4

    .line 288
    invoke-virtual {p0, p2}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->hasRotate(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 292
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 293
    invoke-static {p2, v0}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->initializeMatrixForExifRotation(ILandroid/graphics/Matrix;)V

    .line 294
    new-instance p2, Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget v2, p1, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p2, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 295
    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 297
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 298
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Landroid/graphics/Point;->y:I

    return-void
.end method

.method public rotateSize(Lme/panpf/sketch/decode/ImageAttrs;I)V
    .locals 4

    .line 251
    invoke-virtual {p0, p2}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->hasRotate(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 255
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 256
    invoke-static {p2, v0}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->initializeMatrixForExifRotation(ILandroid/graphics/Matrix;)V

    .line 257
    new-instance p2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Lme/panpf/sketch/decode/ImageAttrs;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Lme/panpf/sketch/decode/ImageAttrs;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p2, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 258
    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 260
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, v0, p2}, Lme/panpf/sketch/decode/ImageAttrs;->resetSize(II)V

    return-void
.end method

.method public support(Ljava/lang/String;)Z
    .locals 1

    .line 144
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->JPEG:Lme/panpf/sketch/decode/ImageType;

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageType;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 337
    const-string v0, "ImageOrientationCorrector"

    return-object v0
.end method
