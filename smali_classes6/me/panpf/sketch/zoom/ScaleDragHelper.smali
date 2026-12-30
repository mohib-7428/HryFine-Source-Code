.class Lme/panpf/sketch/zoom/ScaleDragHelper;
.super Ljava/lang/Object;
.source "ScaleDragHelper.java"

# interfaces
.implements Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;
.implements Lme/panpf/sketch/zoom/gestures/ActionListener;


# static fields
.field private static final EDGE_BOTH:I = 0x2

.field private static final EDGE_END:I = 0x1

.field private static final EDGE_NONE:I = -0x1

.field private static final EDGE_START:I


# instance fields
.field private baseMatrix:Landroid/graphics/Matrix;

.field private disallowParentInterceptTouchEvent:Z

.field private drawMatrix:Landroid/graphics/Matrix;

.field private flingRunner:Lme/panpf/sketch/zoom/FlingRunner;

.field private horScrollEdge:I

.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private locationRunner:Lme/panpf/sketch/zoom/LocationRunner;

.field private scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

.field private supportMatrix:Landroid/graphics/Matrix;

.field private tempDisplayRectF:Landroid/graphics/RectF;

.field private tempLastScaleFocusX:F

.field private tempLastScaleFocusY:F

.field private verScrollEdge:I

.field private zooming:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    .line 53
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    .line 54
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->drawMatrix:Landroid/graphics/Matrix;

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempDisplayRectF:Landroid/graphics/RectF;

    const/4 v0, -0x1

    .line 61
    iput v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    .line 62
    iput v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 69
    iput-object p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 70
    invoke-static {p1, p0}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetectorCompat;->newInstance(Landroid/content/Context;Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;)Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    .line 71
    invoke-interface {p1, p0}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->setActionListener(Lme/panpf/sketch/zoom/gestures/ActionListener;)V

    return-void
.end method

.method private checkAndApplyMatrix()V
    .locals 2

    .line 362
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->checkMatrixBounds()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 366
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    .line 367
    sget-object v1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView$ScaleType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 371
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChanged()V

    return-void

    .line 368
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ImageView scaleType must be is MATRIX"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private checkMatrixBounds()Z
    .locals 14

    .line 375
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempDisplayRectF:Landroid/graphics/RectF;

    .line 376
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawRect(Landroid/graphics/RectF;)V

    .line 377
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v1, :cond_0

    .line 378
    iput v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    .line 379
    iput v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    return v2

    .line 383
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    .line 386
    iget-object v5, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v5

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v5

    float-to-int v6, v1

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-gt v6, v5, :cond_3

    .line 388
    sget-object v11, Lme/panpf/sketch/zoom/ScaleDragHelper$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v12, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v12}, Lme/panpf/sketch/zoom/ImageZoomer;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v12

    invoke-virtual {v12}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v12

    aget v11, v11, v12

    if-eq v11, v10, :cond_2

    if-eq v11, v9, :cond_1

    int-to-float v11, v5

    sub-float/2addr v11, v1

    div-float/2addr v11, v7

    .line 396
    iget v1, v0, Landroid/graphics/RectF;->top:F

    goto :goto_0

    :cond_1
    int-to-float v11, v5

    sub-float/2addr v11, v1

    .line 393
    iget v1, v0, Landroid/graphics/RectF;->top:F

    :goto_0
    sub-float/2addr v11, v1

    goto :goto_2

    .line 390
    :cond_2
    iget v1, v0, Landroid/graphics/RectF;->top:F

    goto :goto_1

    .line 399
    :cond_3
    iget v1, v0, Landroid/graphics/RectF;->top:F

    float-to-int v1, v1

    if-lez v1, :cond_4

    .line 400
    iget v1, v0, Landroid/graphics/RectF;->top:F

    :goto_1
    neg-float v11, v1

    goto :goto_2

    .line 401
    :cond_4
    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v1, v1

    if-ge v1, v5, :cond_5

    int-to-float v1, v5

    .line 402
    iget v11, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v11, v1, v11

    goto :goto_2

    :cond_5
    move v11, v8

    .line 405
    :goto_2
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v1

    float-to-int v12, v4

    if-gt v12, v1, :cond_8

    .line 407
    sget-object v8, Lme/panpf/sketch/zoom/ScaleDragHelper$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v13, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v13}, Lme/panpf/sketch/zoom/ImageZoomer;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v13

    invoke-virtual {v13}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v13

    aget v8, v8, v13

    if-eq v8, v10, :cond_7

    if-eq v8, v9, :cond_6

    int-to-float v8, v1

    sub-float/2addr v8, v4

    div-float/2addr v8, v7

    .line 415
    iget v4, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v8, v4

    goto :goto_4

    :cond_6
    int-to-float v7, v1

    sub-float/2addr v7, v4

    .line 412
    iget v4, v0, Landroid/graphics/RectF;->left:F

    sub-float v8, v7, v4

    goto :goto_4

    .line 409
    :cond_7
    iget v4, v0, Landroid/graphics/RectF;->left:F

    goto :goto_3

    .line 418
    :cond_8
    iget v4, v0, Landroid/graphics/RectF;->left:F

    float-to-int v4, v4

    if-lez v4, :cond_9

    .line 419
    iget v4, v0, Landroid/graphics/RectF;->left:F

    :goto_3
    neg-float v8, v4

    goto :goto_4

    .line 420
    :cond_9
    iget v4, v0, Landroid/graphics/RectF;->right:F

    float-to-int v4, v4

    if-ge v4, v1, :cond_a

    int-to-float v4, v1

    .line 421
    iget v7, v0, Landroid/graphics/RectF;->right:F

    sub-float v8, v4, v7

    .line 425
    :cond_a
    :goto_4
    iget-object v4, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v8, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    if-gt v6, v5, :cond_b

    .line 428
    iput v9, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    goto :goto_5

    .line 429
    :cond_b
    iget v4, v0, Landroid/graphics/RectF;->top:F

    float-to-int v4, v4

    if-ltz v4, :cond_c

    .line 430
    iput v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    goto :goto_5

    .line 431
    :cond_c
    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v4, v4

    if-gt v4, v5, :cond_d

    .line 432
    iput v10, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    goto :goto_5

    .line 434
    :cond_d
    iput v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    :goto_5
    if-gt v12, v1, :cond_e

    .line 438
    iput v9, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    goto :goto_6

    .line 439
    :cond_e
    iget v4, v0, Landroid/graphics/RectF;->left:F

    float-to-int v4, v4

    if-ltz v4, :cond_f

    .line 440
    iput v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    goto :goto_6

    .line 441
    :cond_f
    iget v0, v0, Landroid/graphics/RectF;->right:F

    float-to-int v0, v0

    if-gt v0, v1, :cond_10

    .line 442
    iput v10, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    goto :goto_6

    .line 444
    :cond_10
    iput v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    :goto_6
    return v10
.end method

.method private static getScrollEdgeName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    .line 79
    const-string p0, "NONE"

    return-object p0

    :cond_0
    if-nez p0, :cond_1

    .line 81
    const-string p0, "START"

    return-object p0

    :cond_1
    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    .line 83
    const-string p0, "END"

    return-object p0

    :cond_2
    const/4 v0, 0x2

    if-ne p0, v0, :cond_3

    .line 85
    const-string p0, "BOTH"

    return-object p0

    .line 87
    :cond_3
    const-string p0, "UNKNOWN"

    return-object p0
.end method

.method private static requestDisallowInterceptTouchEvent(Landroid/widget/ImageView;Z)V
    .locals 0

    .line 92
    invoke-virtual {p0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 94
    invoke-interface {p0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private resetBaseMatrix()V
    .locals 14

    .line 299
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 301
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v0

    .line 302
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v1

    .line 303
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawableSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v2

    .line 304
    iget-object v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/ImageZoomer;->isReadMode()Z

    move-result v3

    .line 305
    iget-object v4, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v4}, Lme/panpf/sketch/zoom/ImageZoomer;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v4

    .line 307
    iget-object v5, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v5

    rem-int/lit16 v5, v5, 0xb4

    if-nez v5, :cond_0

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v5

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v5

    .line 308
    :goto_0
    iget-object v6, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v6}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v6

    rem-int/lit16 v6, v6, 0xb4

    if-nez v6, :cond_1

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v2

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v2

    .line 309
    :goto_1
    iget-object v6, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v6}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v6

    rem-int/lit16 v6, v6, 0xb4

    if-nez v6, :cond_2

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v6

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v6

    .line 310
    :goto_2
    iget-object v7, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v7}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v7

    rem-int/lit16 v7, v7, 0xb4

    if-nez v7, :cond_3

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v1

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v1

    .line 312
    :goto_3
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v7

    int-to-float v7, v7

    int-to-float v8, v5

    div-float/2addr v7, v8

    .line 313
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v9

    int-to-float v9, v9

    int-to-float v10, v2

    div-float/2addr v9, v10

    .line 314
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v11

    if-gt v5, v11, :cond_5

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v11

    if-le v2, v11, :cond_4

    goto :goto_4

    :cond_4
    const/4 v11, 0x0

    goto :goto_5

    :cond_5
    :goto_4
    const/4 v11, 0x1

    .line 316
    :goto_5
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    const/high16 v13, 0x40000000    # 2.0f

    if-eq v4, v12, :cond_e

    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    if-ne v4, v12, :cond_6

    if-nez v11, :cond_6

    goto/16 :goto_8

    .line 325
    :cond_6
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    if-ne v4, v2, :cond_7

    .line 326
    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 327
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 328
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v8, v1

    sub-float/2addr v3, v8

    div-float/2addr v3, v13

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v10, v1

    sub-float/2addr v0, v10

    div-float/2addr v0, v13

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_9

    .line 329
    :cond_7
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    const/4 v5, 0x0

    if-eq v4, v2, :cond_9

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    if-eq v4, v2, :cond_9

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    if-eq v4, v2, :cond_9

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    if-ne v4, v2, :cond_8

    if-eqz v11, :cond_8

    goto :goto_6

    .line 349
    :cond_8
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    if-ne v4, v1, :cond_11

    .line 350
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v5, v5, v8, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 351
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {v2, v5, v5, v3, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 352
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    sget-object v3, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto/16 :goto_9

    .line 331
    :cond_9
    :goto_6
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v2

    if-eqz v3, :cond_a

    .line 332
    invoke-virtual {v2, v6, v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseReadModeByHeight(II)Z

    move-result v11

    if-eqz v11, :cond_a

    .line 333
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v7, v7}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto/16 :goto_9

    :cond_a
    if-eqz v3, :cond_b

    .line 334
    invoke-virtual {v2, v6, v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseReadModeByWidth(II)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 335
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v9, v9}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto/16 :goto_9

    .line 337
    :cond_b
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v5, v5, v8, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 338
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {v2, v5, v5, v3, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 340
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    if-ne v4, v0, :cond_c

    .line 341
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    goto :goto_7

    .line 342
    :cond_c
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    if-ne v4, v0, :cond_d

    .line 343
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->END:Landroid/graphics/Matrix$ScaleToFit;

    goto :goto_7

    .line 345
    :cond_d
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    .line 347
    :goto_7
    iget-object v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v1, v2, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_9

    .line 317
    :cond_e
    :goto_8
    iget-object v4, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v4}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v4

    invoke-virtual {v4}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v4

    invoke-virtual {v4}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v4

    if-eqz v3, :cond_f

    .line 318
    invoke-virtual {v4, v6, v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseReadModeByHeight(II)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 319
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v7, v7}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_9

    :cond_f
    if-eqz v3, :cond_10

    .line 320
    invoke-virtual {v4, v6, v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseReadModeByWidth(II)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 321
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v9, v9}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_9

    .line 323
    :cond_10
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v3

    sub-int/2addr v3, v5

    int-to-float v3, v3

    div-float/2addr v3, v13

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    sub-int/2addr v0, v2

    int-to-float v0, v0

    div-float/2addr v0, v13

    invoke-virtual {v1, v3, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_11
    :goto_9
    return-void
.end method

.method private resetSupportMatrix()V
    .locals 2

    .line 357
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 358
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postRotate(F)Z

    return-void
.end method


# virtual methods
.method cancelFling()V
    .locals 1

    .line 451
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->flingRunner:Lme/panpf/sketch/zoom/FlingRunner;

    if-eqz v0, :cond_0

    .line 452
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/FlingRunner;->cancelFling()V

    const/4 v0, 0x0

    .line 453
    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->flingRunner:Lme/panpf/sketch/zoom/FlingRunner;

    :cond_0
    return-void
.end method

.method getDefaultZoomScale()F
    .locals 1

    .line 553
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    return v0
.end method

.method getDrawMatrix()Landroid/graphics/Matrix;
    .locals 2

    .line 547
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->drawMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 548
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->drawMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 549
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->drawMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method getDrawRect(Landroid/graphics/RectF;)V
    .locals 3

    .line 576
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x80001

    .line 577
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 578
    const-string v0, "ImageZoomer"

    const-string v1, "not working. getDrawRect"

    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    return-void

    .line 584
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawableSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v0

    .line 585
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 587
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-void
.end method

.method getSupportZoomScale()F
    .locals 1

    .line 557
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    return v0
.end method

.method getVisibleRect(Landroid/graphics/Rect;)V
    .locals 10

    .line 594
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x80001

    .line 595
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 596
    const-string v0, "ImageZoomer"

    const-string v1, "not working. getVisibleRect"

    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    return-void

    .line 602
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 603
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawRect(Landroid/graphics/RectF;)V

    .line 604
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 605
    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    return-void

    .line 609
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v1

    .line 610
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawableSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v2

    .line 611
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 612
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    .line 613
    iget-object v5, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v5

    rem-int/lit16 v5, v5, 0xb4

    if-nez v5, :cond_3

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v5

    goto :goto_0

    :cond_3
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v5

    .line 614
    :goto_0
    iget-object v6, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v6}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v6

    rem-int/lit16 v6, v6, 0xb4

    if-nez v6, :cond_4

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v6

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v6

    :goto_1
    int-to-float v5, v5

    div-float v5, v3, v5

    int-to-float v6, v6

    div-float v6, v4, v6

    .line 621
    iget v7, v0, Landroid/graphics/RectF;->left:F

    const/4 v8, 0x0

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_5

    move v7, v8

    goto :goto_2

    .line 624
    :cond_5
    iget v7, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    .line 626
    :goto_2
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v3, v3, v9

    if-ltz v3, :cond_6

    .line 627
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v7

    goto :goto_3

    .line 629
    :cond_6
    iget v3, v0, Landroid/graphics/RectF;->right:F

    iget v9, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v9

    .line 634
    :goto_3
    iget v9, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v9, v9, v8

    if-ltz v9, :cond_7

    goto :goto_4

    .line 637
    :cond_7
    iget v8, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    .line 639
    :goto_4
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v4, v4, v9

    if-ltz v4, :cond_8

    .line 640
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v8

    goto :goto_5

    .line 642
    :cond_8
    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float v0, v1, v0

    :goto_5
    div-float/2addr v7, v5

    div-float/2addr v3, v5

    div-float/2addr v8, v6

    div-float/2addr v0, v6

    .line 650
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, v1, v4, v3, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 653
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v0

    invoke-static {p1, v0, v2}, Lme/panpf/sketch/util/SketchUtils;->reverseRotateRect(Landroid/graphics/Rect;ILme/panpf/sketch/zoom/Size;)V

    return-void
.end method

.method getZoomScale()F
    .locals 1

    .line 561
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    return v0
.end method

.method isZooming()Z
    .locals 1

    .line 565
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->zooming:Z

    return v0
.end method

.method location(FFZ)V
    .locals 6

    .line 472
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v0

    .line 473
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawableSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v1

    .line 476
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 477
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result p1

    invoke-static {v2, p1, v1}, Lme/panpf/sketch/util/SketchUtils;->rotatePoint(Landroid/graphics/PointF;ILme/panpf/sketch/zoom/Size;)V

    .line 478
    iget p1, v2, Landroid/graphics/PointF;->x:F

    .line 479
    iget p2, v2, Landroid/graphics/PointF;->y:F

    .line 481
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->cancelFling()V

    .line 483
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->locationRunner:Lme/panpf/sketch/zoom/LocationRunner;

    if-eqz v1, :cond_0

    .line 484
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/LocationRunner;->cancel()V

    .line 487
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v1

    .line 488
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    .line 491
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result v2

    const/4 v3, 0x2

    invoke-static {v2, v3}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v2

    .line 492
    iget-object v4, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v4}, Lme/panpf/sketch/zoom/ImageZoomer;->getFullZoomScale()F

    move-result v4

    invoke-static {v4, v3}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v4

    cmpl-float v2, v2, v4

    const/4 v4, 0x0

    if-nez v2, :cond_1

    .line 494
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getDoubleClickZoomScales()[F

    move-result-object v2

    .line 495
    array-length v5, v2

    add-int/lit8 v5, v5, -0x1

    aget v2, v2, v5

    invoke-virtual {p0, v2, p1, p2, v4}, Lme/panpf/sketch/zoom/ScaleDragHelper;->zoom(FFFZ)V

    .line 498
    :cond_1
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    .line 499
    invoke-virtual {p0, v2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawRect(Landroid/graphics/RectF;)V

    .line 502
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result v5

    mul-float/2addr p1, v5

    float-to-int p1, p1

    mul-float/2addr p2, v5

    float-to-int p2, p2

    .line 505
    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v5

    float-to-int v5, v5

    invoke-static {p1, v5}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 506
    invoke-static {p2, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v5

    float-to-int v5, v5

    invoke-static {p2, v5}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 509
    div-int/2addr v1, v3

    sub-int/2addr p1, v1

    .line 510
    div-int/2addr v0, v3

    sub-int/2addr p2, v0

    .line 511
    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 512
    invoke-static {p2, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 515
    iget v0, v2, Landroid/graphics/RectF;->left:F

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 516
    iget v1, v2, Landroid/graphics/RectF;->top:F

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const v2, 0x80002

    .line 522
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 523
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "ImageZoomer"

    const-string v4, "location. start=%dx%d, end=%dx%d"

    invoke-static {v3, v4, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_2
    if-eqz p3, :cond_3

    .line 527
    new-instance p3, Lme/panpf/sketch/zoom/LocationRunner;

    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-direct {p3, v2, p0}, Lme/panpf/sketch/zoom/LocationRunner;-><init>(Lme/panpf/sketch/zoom/ImageZoomer;Lme/panpf/sketch/zoom/ScaleDragHelper;)V

    iput-object p3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->locationRunner:Lme/panpf/sketch/zoom/LocationRunner;

    .line 528
    invoke-virtual {p3, v0, v1, p1, p2}, Lme/panpf/sketch/zoom/LocationRunner;->location(IIII)V

    goto :goto_0

    :cond_3
    sub-int/2addr p1, v0

    neg-int p1, p1

    int-to-float p1, p1

    sub-int/2addr p2, v1

    neg-int p2, p2

    int-to-float p2, p2

    .line 530
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->translateBy(FF)V

    :goto_0
    return-void
.end method

.method public onActionCancel(Landroid/view/MotionEvent;)V
    .locals 0

    .line 294
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->onActionUp(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onActionDown(Landroid/view/MotionEvent;)V
    .locals 1

    const/4 p1, 0x0

    .line 136
    iput p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusX:F

    .line 137
    iput p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusY:F

    const p1, 0x80002

    .line 140
    invoke-static {p1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 141
    const-string p1, "ImageZoomer"

    const-string v0, "disallow parent intercept touch event. action down"

    invoke-static {p1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->requestDisallowInterceptTouchEvent(Landroid/widget/ImageView;Z)V

    .line 146
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->cancelFling()V

    return-void
.end method

.method public onActionUp(Landroid/view/MotionEvent;)V
    .locals 3

    .line 276
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result p1

    .line 277
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getMinZoomScale()F

    move-result v1

    invoke-static {v1, v0}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v1

    cmpg-float v1, p1, v1

    const/4 v2, 0x1

    if-gez v1, :cond_0

    .line 279
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 280
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawRect(Landroid/graphics/RectF;)V

    .line 281
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 282
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getMinZoomScale()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    invoke-virtual {p0, v0, v1, p1, v2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->zoom(FFFZ)V

    goto :goto_0

    .line 284
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getMaxZoomScale()F

    move-result v1

    invoke-static {v1, v0}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 286
    iget p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusX:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_1

    iget p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusY:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_1

    .line 287
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getMaxZoomScale()F

    move-result p1

    iget v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusX:F

    iget v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusY:F

    invoke-virtual {p0, p1, v0, v1, v2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->zoom(FFFZ)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDrag(FF)V
    .locals 4

    .line 151
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 157
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {v0}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isScaling()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const v0, 0x80002

    .line 161
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    const-string v2, "ImageZoomer"

    if-eqz v1, :cond_2

    .line 162
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "drag. dx: %s, dy: %s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 165
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 166
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->checkAndApplyMatrix()V

    .line 168
    iget-object p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p2}, Lme/panpf/sketch/zoom/ImageZoomer;->isAllowParentInterceptOnEdge()Z

    move-result p2

    const/4 v1, 0x1

    if-eqz p2, :cond_9

    iget-object p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {p2}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isScaling()Z

    move-result p2

    if-nez p2, :cond_9

    iget-boolean p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->disallowParentInterceptTouchEvent:Z

    if-eqz p2, :cond_3

    goto :goto_2

    .line 180
    :cond_3
    iget p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    const/4 v3, 0x2

    if-eq p2, v3, :cond_7

    if-nez p2, :cond_4

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, p1, v3

    if-gez v3, :cond_7

    :cond_4
    if-ne p2, v1, :cond_5

    const/high16 p2, -0x40800000    # -1.0f

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_5

    goto :goto_0

    .line 187
    :cond_5
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 188
    iget p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    .line 189
    invoke-static {p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getScrollEdgeName(I)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    invoke-static {p2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getScrollEdgeName(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 188
    const-string p2, "disallow parent intercept touch event. onDrag. scrollEdge=%s-%s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 191
    :cond_6
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {p1, v1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->requestDisallowInterceptTouchEvent(Landroid/widget/ImageView;Z)V

    goto :goto_1

    .line 181
    :cond_7
    :goto_0
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 182
    iget p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->horScrollEdge:I

    .line 183
    invoke-static {p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getScrollEdgeName(I)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->verScrollEdge:I

    invoke-static {p2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getScrollEdgeName(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 182
    const-string p2, "allow parent intercept touch event. onDrag. scrollEdge=%s-%s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 185
    :cond_8
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lme/panpf/sketch/zoom/ScaleDragHelper;->requestDisallowInterceptTouchEvent(Landroid/widget/ImageView;Z)V

    :goto_1
    return-void

    .line 169
    :cond_9
    :goto_2
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 170
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 171
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->isAllowParentInterceptOnEdge()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {p2}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isScaling()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iget-boolean v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->disallowParentInterceptTouchEvent:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {p1, p2, v0}, [Ljava/lang/Object;

    move-result-object p1

    .line 170
    const-string p2, "disallow parent intercept touch event. onDrag. allowParentInterceptOnEdge=%s, scaling=%s, tempDisallowParentInterceptTouchEvent=%s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 173
    :cond_a
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {p1, v1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->requestDisallowInterceptTouchEvent(Landroid/widget/ImageView;Z)V

    return-void
.end method

.method public onFling(FFFF)V
    .locals 3

    .line 197
    new-instance v0, Lme/panpf/sketch/zoom/FlingRunner;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-direct {v0, v1, p0}, Lme/panpf/sketch/zoom/FlingRunner;-><init>(Lme/panpf/sketch/zoom/ImageZoomer;Lme/panpf/sketch/zoom/ScaleDragHelper;)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->flingRunner:Lme/panpf/sketch/zoom/FlingRunner;

    float-to-int v1, p3

    float-to-int v2, p4

    .line 198
    invoke-virtual {v0, v1, v2}, Lme/panpf/sketch/zoom/FlingRunner;->fling(II)V

    .line 200
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getOnDragFlingListener()Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 202
    invoke-interface {v0, p1, p2, p3, p4}, Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;->onFling(FFFF)V

    :cond_0
    return-void
.end method

.method public onScale(FFF)V
    .locals 6

    const v0, 0x80002

    .line 208
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ImageZoomer"

    const-string v2, "scale. scaleFactor: %s, dx: %s, dy: %s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 212
    :cond_0
    iput p2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusX:F

    .line 213
    iput p3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->tempLastScaleFocusY:F

    .line 215
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getSupportZoomScale()F

    move-result v0

    mul-float v1, v0, p1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, p1, v2

    const-wide v4, 0x3fd999999999999aL    # 0.4

    if-lez v3, :cond_1

    .line 221
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getMaxZoomScale()F

    move-result v2

    iget-object v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-static {v3}, Lme/panpf/sketch/util/SketchUtils;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v3

    div-float/2addr v2, v3

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_2

    goto :goto_0

    :cond_1
    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    .line 231
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getMinZoomScale()F

    move-result v2

    iget-object v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->baseMatrix:Landroid/graphics/Matrix;

    invoke-static {v3}, Lme/panpf/sketch/util/SketchUtils;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v3

    div-float/2addr v2, v3

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_2

    :goto_0
    sub-float/2addr v1, v0

    float-to-double v1, v1

    mul-double/2addr v1, v4

    double-to-float p1, v1

    add-float/2addr p1, v0

    div-float/2addr p1, v0

    .line 240
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p1, p2, p3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 241
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->checkAndApplyMatrix()V

    .line 243
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getOnScaleChangeListener()Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 245
    invoke-interface {v0, p1, p2, p3}, Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;->onScaleChanged(FFF)V

    :cond_3
    return-void
.end method

.method public onScaleBegin()Z
    .locals 2

    const v0, 0x80002

    .line 251
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 252
    const-string v0, "ImageZoomer"

    const-string v1, "scale begin"

    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    .line 255
    iput-boolean v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->zooming:Z

    return v0
.end method

.method public onScaleEnd()V
    .locals 6

    const v0, 0x80002

    .line 261
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 262
    const-string v0, "ImageZoomer"

    const-string v1, "scale end"

    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v0

    .line 266
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getMinZoomScale()F

    move-result v2

    invoke-static {v2, v1}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v2

    cmpg-float v2, v0, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gez v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v4

    .line 267
    :goto_0
    iget-object v5, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/ImageZoomer;->getMaxZoomScale()F

    move-result v5

    invoke-static {v5, v1}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    if-nez v2, :cond_3

    if-nez v3, :cond_3

    .line 269
    iput-boolean v4, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->zooming:Z

    .line 270
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChanged()V

    :cond_3
    return-void
.end method

.method onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 109
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->locationRunner:Lme/panpf/sketch/zoom/LocationRunner;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 110
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/LocationRunner;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x80002

    .line 111
    invoke-static {p1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 112
    const-string p1, "ImageZoomer"

    const-string v0, "disallow parent intercept touch event. location running"

    invoke-static {p1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {p1, v1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->requestDisallowInterceptTouchEvent(Landroid/widget/ImageView;Z)V

    return v1

    :cond_1
    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->locationRunner:Lme/panpf/sketch/zoom/LocationRunner;

    .line 121
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {v0}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isScaling()Z

    move-result v0

    .line 122
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {v2}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isDragging()Z

    move-result v2

    .line 124
    iget-object v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {v3, p1}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 126
    iget-object v3, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {v3}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isScaling()Z

    move-result v3

    .line 127
    iget-object v4, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleDragGestureDetector:Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;

    invoke-interface {v4}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->isDragging()Z

    move-result v4

    if-nez v0, :cond_3

    if-nez v3, :cond_3

    if-eqz v2, :cond_3

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 129
    :goto_0
    iput-boolean v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->disallowParentInterceptTouchEvent:Z

    return p1
.end method

.method recycle()V
    .locals 0

    .line 105
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->cancelFling()V

    return-void
.end method

.method reset()V
    .locals 0

    .line 99
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->resetBaseMatrix()V

    .line 100
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->resetSupportMatrix()V

    .line 101
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->checkAndApplyMatrix()V

    return-void
.end method

.method scaleBy(FFF)V
    .locals 1

    .line 463
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p1, p2, p3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 464
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->checkAndApplyMatrix()V

    return-void
.end method

.method setZooming(Z)V
    .locals 0

    .line 569
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->zooming:Z

    return-void
.end method

.method translateBy(FF)V
    .locals 1

    .line 458
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->supportMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 459
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->checkAndApplyMatrix()V

    return-void
.end method

.method zoom(FFFZ)V
    .locals 7

    if-eqz p4, :cond_0

    .line 536
    new-instance p4, Lme/panpf/sketch/zoom/ZoomRunner;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScaleDragHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result v3

    move-object v0, p4

    move-object v2, p0

    move v4, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/zoom/ZoomRunner;-><init>(Lme/panpf/sketch/zoom/ImageZoomer;Lme/panpf/sketch/zoom/ScaleDragHelper;FFFF)V

    invoke-virtual {p4}, Lme/panpf/sketch/zoom/ZoomRunner;->zoom()V

    goto :goto_0

    .line 538
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDefaultZoomScale()F

    move-result p4

    .line 539
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getSupportZoomScale()F

    move-result v0

    div-float/2addr p1, p4

    div-float/2addr p1, v0

    .line 542
    invoke-virtual {p0, p1, p2, p3}, Lme/panpf/sketch/zoom/ScaleDragHelper;->scaleBy(FFF)V

    :goto_0
    return-void
.end method
