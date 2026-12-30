.class public Lcom/ailiwean/core/helper/ScanHelper;
.super Ljava/lang/Object;
.source "ScanHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adapter270(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 3

    .line 54
    invoke-static {p0}, Lcom/ailiwean/core/helper/ScanHelper;->adapterRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    .line 55
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 56
    iget v1, p0, Landroid/graphics/RectF;->left:F

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 57
    iget v1, p0, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 58
    iget v1, p0, Landroid/graphics/RectF;->right:F

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 59
    iget p0, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, p0

    iput v2, v0, Landroid/graphics/RectF;->bottom:F

    return-object v0
.end method

.method public static adapter90(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 3

    .line 44
    invoke-static {p0}, Lcom/ailiwean/core/helper/ScanHelper;->adapterRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    .line 45
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 46
    iget v1, p0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 47
    iget v1, p0, Landroid/graphics/RectF;->top:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 48
    iget v1, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 49
    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    iput p0, v0, Landroid/graphics/RectF;->bottom:F

    return-object v0
.end method

.method private static adapterRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 2

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 36
    iget v1, p0, Landroid/graphics/RectF;->left:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 37
    iget v1, p0, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 38
    iget v1, p0, Landroid/graphics/RectF;->right:F

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 39
    iget p0, p0, Landroid/graphics/RectF;->top:F

    iput p0, v0, Landroid/graphics/RectF;->left:F

    return-object v0
.end method

.method public static buildLuminanceSource([BIILandroid/graphics/Rect;)Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;
    .locals 9

    .line 314
    iget v0, p3, Landroid/graphics/Rect;->left:I

    if-nez v0, :cond_0

    iget v0, p3, Landroid/graphics/Rect;->right:I

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p3, Landroid/graphics/Rect;->top:I

    if-nez v0, :cond_2

    iget v0, p3, Landroid/graphics/Rect;->bottom:I

    if-eqz v0, :cond_1

    goto :goto_0

    .line 316
    :cond_1
    :try_start_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u626b\u7801\u89e3\u6790\u533a\u57df\u5f02\u5e38"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 318
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0

    .line 322
    :cond_2
    :goto_0
    new-instance v8, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    iget v4, p3, Landroid/graphics/Rect;->left:I

    iget v5, p3, Landroid/graphics/Rect;->top:I

    .line 323
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v7

    move-object v0, v8

    move-object v1, p0

    move v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v7}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;-><init>([BIIIIII)V

    return-object v8
.end method

.method public static calCenterPointF([Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 6

    if-eqz p0, :cond_2

    .line 275
    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_1

    .line 278
    :cond_0
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 279
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 280
    iget v4, v0, Landroid/graphics/PointF;->x:F

    iget v5, v3, Landroid/graphics/PointF;->x:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    iput v4, v0, Landroid/graphics/PointF;->x:F

    .line 281
    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v4, v3

    iput v4, v0, Landroid/graphics/PointF;->y:F

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 283
    :cond_1
    iget v1, v0, Landroid/graphics/PointF;->x:F

    array-length v2, p0

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 284
    iget v1, v0, Landroid/graphics/PointF;->y:F

    array-length p0, p0

    int-to-float p0, p0

    div-float/2addr v1, p0

    iput v1, v0, Landroid/graphics/PointF;->y:F

    return-object v0

    .line 276
    :cond_2
    :goto_1
    new-instance p0, Landroid/graphics/PointF;

    invoke-direct {p0}, Landroid/graphics/PointF;-><init>()V

    return-object p0
.end method

.method public static calQrLenghtShow([Lcom/ailiwean/core/zxing/core/ResultPoint;)I
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 247
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 250
    :cond_0
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    .line 251
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    .line 252
    iget v5, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v5, v6

    iput v5, v1, Landroid/graphics/PointF;->x:F

    .line 253
    iget v5, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    add-float/2addr v5, v4

    iput v5, v1, Landroid/graphics/PointF;->y:F

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 255
    :cond_1
    iget v2, v1, Landroid/graphics/PointF;->x:F

    array-length v3, p0

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/PointF;->x:F

    .line 256
    iget v2, v1, Landroid/graphics/PointF;->y:F

    array-length v3, p0

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/PointF;->y:F

    .line 258
    iget v2, v1, Landroid/graphics/PointF;->x:F

    aget-object v3, p0, v0

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-int v2, v2

    .line 259
    iget v1, v1, Landroid/graphics/PointF;->y:F

    aget-object p0, p0, v0

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p0

    sub-float/2addr v1, p0

    float-to-double v0, v1

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int p0, v0

    .line 261
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getPreX()I

    move-result v0

    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getPreY()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    .line 262
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getDataX()I

    move-result v1

    sget-object v3, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/ScanRect;->getDataY()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    add-int/2addr v2, p0

    int-to-double v1, v2

    .line 264
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    div-double/2addr v1, v6

    mul-double/2addr v1, v4

    float-to-double v3, v0

    mul-double/2addr v1, v3

    double-to-int p0, v1

    return p0

    :cond_2
    :goto_1
    return v0
.end method

.method public static calQrRotate([Landroid/graphics/PointF;)F
    .locals 4

    .line 295
    invoke-static {p0}, Lcom/ailiwean/core/helper/ScanHelper;->calCenterPointF([Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v0

    .line 297
    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x0

    aget-object v3, p0, v2

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    .line 298
    iget v0, v0, Landroid/graphics/PointF;->y:F

    aget-object p0, p0, v2

    iget p0, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-int p0, p0

    int-to-double v0, v1

    int-to-double v2, p0

    .line 300
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float p0, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    float-to-double v0, p0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    const-wide v2, 0x4076800000000000L    # 360.0

    mul-double/2addr v0, v2

    double-to-float p0, v0

    const/high16 v0, 0x42340000    # 45.0f

    sub-float/2addr p0, v0

    return p0
.end method

.method public static copyRect(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 2

    .line 64
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 65
    iget v1, p0, Landroid/graphics/Rect;->left:I

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 66
    iget v1, p0, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 67
    iget v1, p0, Landroid/graphics/Rect;->right:I

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 68
    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    iput p0, v0, Landroid/graphics/Rect;->bottom:I

    return-object v0
.end method

.method public static copyRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 2

    .line 73
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 74
    iget v1, p0, Landroid/graphics/RectF;->left:F

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 75
    iget v1, p0, Landroid/graphics/RectF;->top:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 76
    iget v1, p0, Landroid/graphics/RectF;->right:F

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 77
    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    iput p0, v0, Landroid/graphics/RectF;->bottom:F

    return-object v0
.end method

.method public static getQrLenght([Lcom/ailiwean/core/zxing/core/ResultPoint;)I
    .locals 7

    .line 365
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 368
    :cond_0
    array-length v0, p0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    return v1

    .line 372
    :cond_1
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 373
    array-length v2, p0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 374
    iget v5, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v6

    add-float/2addr v5, v6

    iput v5, v0, Landroid/graphics/PointF;->x:F

    .line 375
    iget v5, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v4

    add-float/2addr v5, v4

    iput v5, v0, Landroid/graphics/PointF;->y:F

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 377
    :cond_2
    iget v2, v0, Landroid/graphics/PointF;->x:F

    array-length v3, p0

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/PointF;->x:F

    .line 378
    iget v2, v0, Landroid/graphics/PointF;->y:F

    array-length v3, p0

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/PointF;->y:F

    .line 380
    iget v2, v0, Landroid/graphics/PointF;->x:F

    aget-object v3, p0, v1

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    .line 381
    iget v0, v0, Landroid/graphics/PointF;->y:F

    aget-object p0, p0, v1

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p0

    sub-float/2addr v0, p0

    float-to-int p0, v0

    .line 384
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getPreX()I

    move-result v0

    int-to-float v0, v0

    .line 385
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    mul-int/2addr v2, v2

    mul-int/2addr p0, p0

    add-int/2addr v2, p0

    int-to-double v1, v2

    .line 387
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    div-double/2addr v1, v5

    mul-double/2addr v1, v3

    float-to-double v3, v0

    mul-double/2addr v1, v3

    double-to-int p0, v1

    return p0
.end method

.method public static getScanByteRect(II)Landroid/graphics/Rect;
    .locals 5

    const/4 v0, 0x0

    .line 333
    :try_start_0
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getRect()Landroid/graphics/RectF;

    move-result-object v1

    if-nez v1, :cond_0

    .line 334
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v0, v0, v0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 336
    :cond_0
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getRect()Landroid/graphics/RectF;

    move-result-object v1

    if-lt p0, p1, :cond_2

    .line 339
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v2

    if-nez v2, :cond_1

    .line 340
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2, v3}, Lcom/ailiwean/core/zxing/ScanRect;->setScanR(Landroid/graphics/Rect;)Lcom/ailiwean/core/zxing/ScanRect;

    .line 341
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v2

    iget v3, v1, Landroid/graphics/RectF;->top:F

    int-to-float p0, p0

    mul-float/2addr v3, p0

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 342
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v2

    iget v3, v1, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v3, v4, v3

    int-to-float p1, p1

    mul-float/2addr v3, p1

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 343
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v2

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v3, p0

    float-to-int p0, v3

    iput p0, v2, Landroid/graphics/Rect;->right:I

    .line 344
    sget-object p0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object p0

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v1

    mul-float/2addr v4, p1

    float-to-int p1, v4

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    .line 353
    :cond_1
    sget-object p0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 357
    :catch_0
    :cond_2
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v0, v0, v0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public static rotatePoint([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 145
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 148
    :cond_0
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 151
    :cond_1
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getPreX()I

    move-result v0

    int-to-float v0, v0

    .line 152
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getPreY()I

    move-result v1

    int-to-float v1, v1

    .line 153
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getExtraX()I

    move-result v2

    int-to-float v2, v2

    .line 154
    sget-object v3, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/ScanRect;->getExtraY()I

    move-result v3

    int-to-float v3, v3

    .line 158
    invoke-static {}, Lcom/ailiwean/core/Config;->is90()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {}, Lcom/ailiwean/core/Config;->is270()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    add-float v4, v0, v2

    .line 162
    sget-object v5, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/ScanRect;->getDataY()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float v5, v1, v3

    .line 163
    sget-object v6, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/ScanRect;->getDataX()I

    move-result v6

    goto :goto_1

    :cond_3
    :goto_0
    add-float v4, v0, v2

    .line 159
    sget-object v5, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/ScanRect;->getDataX()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float v5, v1, v3

    .line 160
    sget-object v6, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/ScanRect;->getDataY()I

    move-result v6

    :goto_1
    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 166
    array-length v6, p0

    new-array v6, v6, [Landroid/graphics/PointF;

    const/4 v7, 0x0

    .line 168
    :goto_2
    array-length v8, p0

    if-ge v7, v8, :cond_6

    .line 172
    invoke-static {}, Lcom/ailiwean/core/Config;->is90()Z

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v8, :cond_4

    .line 173
    sget-object v8, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    aget-object v10, p0, v7

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v10

    add-float/2addr v8, v10

    mul-float/2addr v8, v4

    div-float v10, v2, v9

    sub-float/2addr v8, v10

    .line 174
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v11

    :goto_3
    add-float/2addr v10, v11

    mul-float/2addr v10, v5

    div-float v9, v3, v9

    sub-float/2addr v10, v9

    goto :goto_4

    .line 175
    :cond_4
    invoke-static {}, Lcom/ailiwean/core/Config;->is270()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 176
    sget-object v8, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    aget-object v10, p0, v7

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v10

    add-float/2addr v8, v10

    mul-float/2addr v8, v4

    sub-float v8, v0, v8

    div-float v10, v2, v9

    add-float/2addr v8, v10

    .line 177
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v11

    add-float/2addr v10, v11

    mul-float/2addr v10, v5

    sub-float v10, v1, v10

    div-float v9, v3, v9

    add-float/2addr v10, v9

    goto :goto_4

    :cond_5
    div-float v8, v2, v9

    add-float/2addr v8, v0

    .line 179
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v11

    add-float/2addr v10, v11

    mul-float/2addr v10, v4

    sub-float/2addr v8, v10

    .line 180
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->left:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v11

    goto :goto_3

    .line 183
    :goto_4
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9, v8, v10}, Landroid/graphics/PointF;-><init>(FF)V

    aput-object v9, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :cond_6
    return-object v6

    :cond_7
    :goto_5
    return-object v0
.end method

.method public static rotatePointR([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 196
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 199
    :cond_0
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 202
    :cond_1
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getPreX()I

    move-result v0

    int-to-float v0, v0

    .line 203
    sget-object v1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/ScanRect;->getPreY()I

    move-result v1

    int-to-float v1, v1

    .line 204
    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getExtraX()I

    move-result v2

    int-to-float v2, v2

    .line 205
    sget-object v3, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/ScanRect;->getExtraY()I

    move-result v3

    int-to-float v3, v3

    .line 211
    invoke-static {}, Lcom/ailiwean/core/Config;->is90()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {}, Lcom/ailiwean/core/Config;->is270()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    add-float v4, v0, v2

    .line 215
    sget-object v5, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/ScanRect;->getDataY()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float v5, v1, v3

    .line 216
    sget-object v6, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/ScanRect;->getDataX()I

    move-result v6

    goto :goto_1

    :cond_3
    :goto_0
    add-float v4, v0, v2

    .line 212
    sget-object v5, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/ScanRect;->getDataX()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float v5, v1, v3

    .line 213
    sget-object v6, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/ScanRect;->getDataY()I

    move-result v6

    :goto_1
    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 219
    array-length v6, p0

    new-array v6, v6, [Landroid/graphics/PointF;

    const/4 v7, 0x0

    .line 221
    :goto_2
    array-length v8, p0

    if-ge v7, v8, :cond_6

    .line 225
    invoke-static {}, Lcom/ailiwean/core/Config;->is90()Z

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v8, :cond_4

    .line 226
    sget-object v8, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    aget-object v10, p0, v7

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v10

    add-float/2addr v8, v10

    mul-float/2addr v8, v4

    div-float v10, v2, v9

    sub-float/2addr v8, v10

    .line 227
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v11

    :goto_3
    add-float/2addr v10, v11

    mul-float/2addr v10, v5

    div-float v9, v3, v9

    sub-float/2addr v10, v9

    goto :goto_4

    .line 228
    :cond_4
    invoke-static {}, Lcom/ailiwean/core/Config;->is270()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 229
    sget-object v8, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    aget-object v10, p0, v7

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v10

    add-float/2addr v8, v10

    mul-float/2addr v8, v4

    sub-float v8, v0, v8

    div-float v10, v2, v9

    add-float/2addr v8, v10

    .line 230
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v11

    add-float/2addr v10, v11

    mul-float/2addr v10, v5

    sub-float v10, v1, v10

    div-float v9, v3, v9

    add-float/2addr v10, v9

    goto :goto_4

    :cond_5
    div-float v8, v2, v9

    add-float/2addr v8, v0

    .line 232
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v11

    add-float/2addr v10, v11

    mul-float/2addr v10, v4

    sub-float/2addr v8, v10

    .line 233
    sget-object v10, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v10}, Lcom/ailiwean/core/zxing/ScanRect;->getScanR()Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->left:I

    int-to-float v10, v10

    aget-object v11, p0, v7

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v11

    goto :goto_3

    .line 236
    :goto_4
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9, v8, v10}, Landroid/graphics/PointF;-><init>(FF)V

    aput-object v9, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :cond_6
    return-object v6

    :cond_7
    :goto_5
    return-object v0
.end method

.method public static rotateUnCloseWise(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 2

    .line 26
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 27
    iget v1, p0, Landroid/graphics/RectF;->top:F

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 28
    iget v1, p0, Landroid/graphics/RectF;->left:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 29
    iget v1, p0, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 30
    iget p0, p0, Landroid/graphics/RectF;->right:F

    iput p0, v0, Landroid/graphics/RectF;->bottom:F

    return-object v0
.end method

.method public static scaleRect(Landroid/graphics/Rect;FII)Landroid/graphics/Rect;
    .locals 3

    .line 115
    invoke-static {p0}, Lcom/ailiwean/core/helper/ScanHelper;->copyRect(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    .line 117
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr p1, v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/graphics/Rect;->left:I

    .line 118
    iget v0, p0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/graphics/Rect;->top:I

    .line 119
    iget v0, p0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/graphics/Rect;->right:I

    .line 120
    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    div-float/2addr p1, v2

    add-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    .line 122
    iget p1, p0, Landroid/graphics/Rect;->left:I

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    iget p1, p0, Landroid/graphics/Rect;->left:I

    if-le p1, p2, :cond_2

    .line 123
    :cond_0
    iget p1, p0, Landroid/graphics/Rect;->left:I

    if-gez p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    move p1, p2

    :goto_0
    iput p1, p0, Landroid/graphics/Rect;->left:I

    .line 125
    :cond_2
    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-ltz p1, :cond_3

    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-le p1, p3, :cond_5

    .line 126
    :cond_3
    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-gez p1, :cond_4

    move p1, v0

    goto :goto_1

    :cond_4
    move p1, p3

    :goto_1
    iput p1, p0, Landroid/graphics/Rect;->top:I

    .line 128
    :cond_5
    iget p1, p0, Landroid/graphics/Rect;->right:I

    if-ltz p1, :cond_6

    iget p1, p0, Landroid/graphics/Rect;->right:I

    if-le p1, p2, :cond_8

    .line 129
    :cond_6
    iget p1, p0, Landroid/graphics/Rect;->right:I

    if-gez p1, :cond_7

    move p2, v0

    :cond_7
    iput p2, p0, Landroid/graphics/Rect;->right:I

    .line 131
    :cond_8
    iget p1, p0, Landroid/graphics/Rect;->bottom:I

    if-ltz p1, :cond_9

    iget p1, p0, Landroid/graphics/Rect;->bottom:I

    if-le p1, p3, :cond_b

    .line 132
    :cond_9
    iget p1, p0, Landroid/graphics/Rect;->bottom:I

    if-gez p1, :cond_a

    move p3, v0

    :cond_a
    iput p3, p0, Landroid/graphics/Rect;->bottom:I

    :cond_b
    return-object p0
.end method

.method public static scaleRectF(Landroid/graphics/RectF;F)Landroid/graphics/RectF;
    .locals 4

    .line 87
    invoke-static {p0}, Lcom/ailiwean/core/helper/ScanHelper;->copyRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    .line 89
    iget v0, p0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr p1, v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, p1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iput v0, p0, Landroid/graphics/RectF;->left:F

    .line 90
    iget v0, p0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, p1

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iput v0, p0, Landroid/graphics/RectF;->top:F

    .line 91
    iget v0, p0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, p1

    div-float/2addr v2, v3

    add-float/2addr v0, v2

    iput v0, p0, Landroid/graphics/RectF;->right:F

    .line 92
    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr p1, v2

    div-float/2addr p1, v3

    add-float/2addr v0, p1

    iput v0, p0, Landroid/graphics/RectF;->bottom:F

    .line 94
    iget p1, p0, Landroid/graphics/RectF;->left:F

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_0

    iget p1, p0, Landroid/graphics/RectF;->left:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 95
    :cond_0
    iget p1, p0, Landroid/graphics/RectF;->left:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    iput p1, p0, Landroid/graphics/RectF;->left:F

    .line 97
    :cond_2
    iget p1, p0, Landroid/graphics/RectF;->top:F

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_3

    iget p1, p0, Landroid/graphics/RectF;->top:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_5

    .line 98
    :cond_3
    iget p1, p0, Landroid/graphics/RectF;->top:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_4

    move p1, v0

    goto :goto_1

    :cond_4
    move p1, v1

    :goto_1
    iput p1, p0, Landroid/graphics/RectF;->top:F

    .line 100
    :cond_5
    iget p1, p0, Landroid/graphics/RectF;->right:F

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_6

    iget p1, p0, Landroid/graphics/RectF;->right:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_8

    .line 101
    :cond_6
    iget p1, p0, Landroid/graphics/RectF;->right:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_7

    move p1, v0

    goto :goto_2

    :cond_7
    move p1, v1

    :goto_2
    iput p1, p0, Landroid/graphics/RectF;->right:F

    .line 103
    :cond_8
    iget p1, p0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_9

    iget p1, p0, Landroid/graphics/RectF;->bottom:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_b

    .line 104
    :cond_9
    iget p1, p0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_a

    move v1, v0

    :cond_a
    iput v1, p0, Landroid/graphics/RectF;->bottom:F

    :cond_b
    return-object p0
.end method
