.class public Lcom/ailiwean/core/view/style1/MaskView;
.super Landroid/view/View;
.source "MaskView.java"


# instance fields
.field private bgColor:I

.field private clearRect:Landroid/graphics/Rect;

.field private drawRects:[Landroid/graphics/Rect;

.field private id:I

.field private margin_bottom:F

.field private margin_left:F

.field private margin_right:F

.field private margin_top:F

.field private paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lcom/ailiwean/core/view/style1/MaskView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, p2, v0}, Lcom/ailiwean/core/view/style1/MaskView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    .line 48
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->initPaint()V

    .line 49
    sget-object p3, Lcom/google/android/cameraview/R$styleable;->MaskView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 50
    sget p2, Lcom/google/android/cameraview/R$styleable;->MaskView_camera_clearById:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/MaskView;->id:I

    .line 51
    sget p2, Lcom/google/android/cameraview/R$styleable;->MaskView_camera_clear_margin_left:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_left:F

    .line 52
    sget p2, Lcom/google/android/cameraview/R$styleable;->MaskView_camera_clear_margin_top:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_top:F

    .line 53
    sget p2, Lcom/google/android/cameraview/R$styleable;->MaskView_camera_clear_margin_right:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_right:F

    .line 54
    sget p2, Lcom/google/android/cameraview/R$styleable;->MaskView_camera_clear_margin_bottom:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_bottom:F

    .line 55
    sget p2, Lcom/google/android/cameraview/R$styleable;->MaskView_camera_maskBgColor:I

    const-string p3, "#1f000000"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/MaskView;->bgColor:I

    .line 56
    iget-object p3, p0, Lcom/ailiwean/core/view/style1/MaskView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private clearRect2Rect()[Landroid/graphics/Rect;
    .locals 7

    const/4 v0, 0x4

    .line 61
    new-array v0, v0, [Landroid/graphics/Rect;

    .line 62
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getMeasuredWidth()I

    move-result v2

    iget-object v3, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v1, v0, v4

    .line 63
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget-object v5, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v1, v4, v2, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 64
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getMeasuredWidth()I

    move-result v5

    iget-object v6, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v1, v2, v3, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 65
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getMeasuredHeight()I

    move-result v5

    invoke-direct {v1, v4, v2, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method


# virtual methods
.method public initPaint()V
    .locals 2

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->paint:Landroid/graphics/Paint;

    .line 71
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method synthetic lambda$onMeasure$0$com-ailiwean-core-view-style1-MaskView()V
    .locals 8

    .line 80
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 81
    iget v1, p0, Lcom/ailiwean/core/view/style1/MaskView;->id:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x2

    .line 83
    new-array v3, v2, [I

    .line 84
    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 86
    new-array v2, v2, [I

    .line 87
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 89
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    const/4 v4, 0x0

    aget v5, v3, v4

    aget v6, v2, v4

    sub-int/2addr v5, v6

    iput v5, v0, Landroid/graphics/Rect;->left:I

    .line 90
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    const/4 v5, 0x1

    aget v6, v3, v5

    aget v7, v2, v5

    sub-int/2addr v6, v7

    iput v6, v0, Landroid/graphics/Rect;->top:I

    .line 91
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    aget v6, v3, v4

    aget v4, v2, v4

    sub-int/2addr v6, v4

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    add-int/2addr v6, v4

    iput v6, v0, Landroid/graphics/Rect;->right:I

    .line 92
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    aget v3, v3, v5

    aget v2, v2, v5

    sub-int/2addr v3, v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v3, v1

    iput v3, v0, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v1, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_left:F

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 97
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    iget v1, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_top:F

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 98
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_right:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 99
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/ailiwean/core/view/style1/MaskView;->margin_bottom:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 102
    :goto_0
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/MaskView;->clearRect2Rect()[Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->drawRects:[Landroid/graphics/Rect;

    .line 103
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 109
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 110
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->drawRects:[Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 113
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 114
    iget-object v4, p0, Lcom/ailiwean/core/view/style1/MaskView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 78
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 79
    new-instance p1, Lcom/ailiwean/core/view/style1/MaskView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/ailiwean/core/view/style1/MaskView$$ExternalSyntheticLambda0;-><init>(Lcom/ailiwean/core/view/style1/MaskView;)V

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/style1/MaskView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setClearRect(Landroid/graphics/Rect;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/ailiwean/core/view/style1/MaskView;->clearRect:Landroid/graphics/Rect;

    .line 119
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->invalidate()V

    return-void
.end method

.method public setMaskingColor(I)V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/MaskView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/MaskView;->invalidate()V

    return-void
.end method
