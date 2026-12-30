.class public Lme/panpf/sketch/zoom/Scales;
.super Ljava/lang/Object;
.source "Scales.java"


# static fields
.field private static final DEFAULT_DOUBLE_CLICK_ZOOM_SCALES:[F

.field private static final DEFAULT_MAXIMIZE_SCALE:F = 1.75f

.field private static final DEFAULT_MINIMUM_SCALE:F = 1.0f


# instance fields
.field public doubleClickZoomScales:[F

.field public fillZoomScale:F

.field public fullZoomScale:F

.field public maxZoomScale:F

.field public minZoomScale:F

.field public originZoomScale:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    .line 29
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lme/panpf/sketch/zoom/Scales;->DEFAULT_DOUBLE_CLICK_ZOOM_SCALES:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3fe00000    # 1.75f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 31
    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    const/high16 v0, 0x3fe00000    # 1.75f

    .line 32
    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    .line 33
    sget-object v0, Lme/panpf/sketch/zoom/Scales;->DEFAULT_DOUBLE_CLICK_ZOOM_SCALES:[F

    iput-object v0, p0, Lme/panpf/sketch/zoom/Scales;->doubleClickZoomScales:[F

    return-void
.end method


# virtual methods
.method public clean()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 106
    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->fullZoomScale:F

    .line 107
    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    const/high16 v0, 0x3fe00000    # 1.75f

    .line 108
    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    .line 109
    sget-object v0, Lme/panpf/sketch/zoom/Scales;->DEFAULT_DOUBLE_CLICK_ZOOM_SCALES:[F

    iput-object v0, p0, Lme/panpf/sketch/zoom/Scales;->doubleClickZoomScales:[F

    return-void
.end method

.method public reset(Landroid/content/Context;Lme/panpf/sketch/zoom/Sizes;Landroid/widget/ImageView$ScaleType;FZ)V
    .locals 10

    const/high16 v0, 0x43340000    # 180.0f

    rem-float/2addr p4, v0

    const/4 v0, 0x0

    cmpl-float p4, p4, v0

    .line 40
    iget-object v0, p2, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    if-nez p4, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    .line 41
    :goto_0
    iget-object v1, p2, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    if-nez p4, :cond_1

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v1

    .line 42
    :goto_1
    iget-object v2, p2, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    if-nez p4, :cond_2

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v2

    :goto_2
    if-nez p4, :cond_3

    .line 43
    iget-object p4, p2, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {p4}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result p4

    goto :goto_3

    :cond_3
    iget-object p4, p2, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {p4}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result p4

    .line 45
    :goto_3
    iget-object v3, p2, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    int-to-float v4, v0

    div-float/2addr v3, v4

    .line 46
    iget-object v5, p2, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v5

    int-to-float v5, v5

    int-to-float v6, v1

    div-float/2addr v5, v6

    .line 47
    iget-object v7, p2, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v7}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-gt v0, v7, :cond_5

    iget-object p2, p2, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {p2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result p2

    if-le v1, p2, :cond_4

    goto :goto_4

    :cond_4
    move p2, v8

    goto :goto_5

    :cond_5
    :goto_4
    move p2, v9

    .line 50
    :goto_5
    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->fullZoomScale:F

    .line 51
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    int-to-float v0, v2

    div-float/2addr v0, v4

    int-to-float v1, p4

    div-float/2addr v1, v6

    .line 52
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    .line 54
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    if-ne p3, v0, :cond_6

    .line 55
    sget-object p3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    .line 58
    :cond_6
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    if-eq p3, v0, :cond_f

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    if-ne p3, v0, :cond_7

    if-nez p2, :cond_7

    goto/16 :goto_8

    .line 61
    :cond_7
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    const/high16 v1, 0x3fc00000    # 1.5f

    if-ne p3, v0, :cond_8

    .line 62
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 64
    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    mul-float/2addr p1, v1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    goto/16 :goto_9

    .line 65
    :cond_8
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    if-eq p3, v0, :cond_b

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    if-eq p3, v0, :cond_b

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    if-eq p3, v0, :cond_b

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    if-ne p3, v0, :cond_9

    if-eqz p2, :cond_9

    goto :goto_6

    .line 85
    :cond_9
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    if-ne p3, p1, :cond_a

    .line 86
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->fullZoomScale:F

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 87
    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    goto :goto_9

    .line 90
    :cond_a
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->fullZoomScale:F

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 91
    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    goto :goto_9

    .line 67
    :cond_b
    :goto_6
    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->fullZoomScale:F

    iput p2, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 69
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object p1

    if-eqz p5, :cond_d

    .line 70
    invoke-virtual {p1, v2, p4}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseReadModeByHeight(II)Z

    move-result p2

    if-nez p2, :cond_c

    .line 71
    invoke-virtual {p1, v2, p4}, Lme/panpf/sketch/decode/ImageSizeCalculator;->canUseReadModeByWidth(II)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 73
    :cond_c
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    goto :goto_9

    .line 76
    :cond_d
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    cmpl-float p3, p1, p2

    if-lez p3, :cond_e

    const p3, 0x3f99999a    # 1.2f

    mul-float/2addr p3, p2

    cmpl-float p3, p3, p1

    if-ltz p3, :cond_e

    .line 77
    iput p2, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    goto :goto_7

    .line 79
    :cond_e
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    .line 83
    :goto_7
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    mul-float/2addr p2, v1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    goto :goto_9

    :cond_f
    :goto_8
    const/high16 p1, 0x3f800000    # 1.0f

    .line 59
    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 60
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    .line 95
    :goto_9
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    cmpl-float p3, p1, p2

    if-lez p3, :cond_10

    add-float/2addr p1, p2

    sub-float p2, p1, p2

    .line 97
    iput p2, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    sub-float/2addr p1, p2

    .line 98
    iput p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 102
    :cond_10
    iget p1, p0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    iget p2, p0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    const/4 p3, 0x2

    new-array p3, p3, [F

    aput p1, p3, v8

    aput p2, p3, v9

    iput-object p3, p0, Lme/panpf/sketch/zoom/Scales;->doubleClickZoomScales:[F

    return-void
.end method
