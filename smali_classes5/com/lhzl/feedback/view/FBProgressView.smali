.class public Lcom/lhzl/feedback/view/FBProgressView;
.super Landroid/view/View;
.source "FBProgressView.java"


# instance fields
.field private mArcLineRect:Landroid/graphics/RectF;

.field private mArcPaint:Landroid/graphics/Paint;

.field private mArcRect:Landroid/graphics/RectF;

.field private mBgColor:I

.field private mProgress:F

.field private mShadowColor:I

.field private mStartAngle:F

.field private mStrokePaint:Landroid/graphics/Paint;

.field private mStrokeWidth:I

.field private mSweepTotal:F

.field private progresColor:I

.field private progressPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1e

    .line 13
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokeWidth:I

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mProgress:F

    const/high16 p1, 0x42b40000    # 90.0f

    .line 18
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStartAngle:F

    const/high16 p1, 0x43b40000    # 360.0f

    .line 19
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mSweepTotal:F

    .line 29
    invoke-direct {p0}, Lcom/lhzl/feedback/view/FBProgressView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x1e

    .line 13
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokeWidth:I

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mProgress:F

    const/high16 p1, 0x42b40000    # 90.0f

    .line 18
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStartAngle:F

    const/high16 p1, 0x43b40000    # 360.0f

    .line 19
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mSweepTotal:F

    .line 34
    invoke-direct {p0}, Lcom/lhzl/feedback/view/FBProgressView;->init()V

    return-void
.end method

.method private init()V
    .locals 5

    .line 38
    const-string v0, "#3346D8B9"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mBgColor:I

    .line 39
    const-string v0, "#46D8B9"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->progresColor:I

    const/4 v0, -0x1

    .line 40
    iput v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mShadowColor:I

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    .line 43
    iget v2, p0, Lcom/lhzl/feedback/view/FBProgressView;->mBgColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokeWidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 45
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokePaint:Landroid/graphics/Paint;

    .line 48
    iget v2, p0, Lcom/lhzl/feedback/view/FBProgressView;->mBgColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 50
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 56
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40800000    # 4.0f

    iget v3, p0, Lcom/lhzl/feedback/view/FBProgressView;->mShadowColor:I

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v0, v4, v2, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, v1, v0}, Lcom/lhzl/feedback/view/FBProgressView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 60
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->progressPaint:Landroid/graphics/Paint;

    .line 61
    iget v1, p0, Lcom/lhzl/feedback/view/FBProgressView;->progresColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->progressPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokeWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 63
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->progressPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 64
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->progressPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 65
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    .line 66
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcLineRect:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 81
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 83
    iget-object v1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    iget v2, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStartAngle:F

    iget v3, p0, Lcom/lhzl/feedback/view/FBProgressView;->mSweepTotal:F

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 85
    iget-object v7, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcLineRect:Landroid/graphics/RectF;

    iget v8, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStartAngle:F

    iget v9, p0, Lcom/lhzl/feedback/view/FBProgressView;->mSweepTotal:F

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokePaint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 87
    iget v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mSweepTotal:F

    neg-float v0, v0

    iget v1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mProgress:F

    mul-float v5, v0, v1

    .line 88
    iget-object v3, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/lhzl/feedback/view/FBProgressView;->progressPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x42b40000    # 90.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 71
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 73
    iget p3, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokeWidth:I

    div-int/lit8 p3, p3, 0x2

    add-int/lit8 p4, p3, 0xf

    .line 74
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    int-to-float v1, p4

    add-int/lit8 p3, p3, 0x19

    int-to-float p3, p3

    sub-int/2addr p1, p4

    int-to-float p1, p1

    sub-int/2addr p2, p4

    int-to-float p2, p2

    invoke-virtual {v0, v1, p3, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 76
    iget-object p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcLineRect:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    const/16 p3, 0x28

    int-to-float p3, p3

    add-float/2addr p2, p3

    iget-object p4, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->top:F

    add-float/2addr p4, p3

    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, p3

    iget-object v1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, p3

    invoke-virtual {p1, p2, p4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public setAngleRange(FF)V
    .locals 0

    .line 110
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStartAngle:F

    .line 111
    iput p2, p0, Lcom/lhzl/feedback/view/FBProgressView;->mSweepTotal:F

    .line 112
    invoke-virtual {p0}, Lcom/lhzl/feedback/view/FBProgressView;->invalidate()V

    return-void
.end method

.method public setArcColor(I)V
    .locals 1

    .line 104
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mBgColor:I

    .line 105
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    invoke-virtual {p0}, Lcom/lhzl/feedback/view/FBProgressView;->invalidate()V

    return-void
.end method

.method public setProgress(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 93
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mProgress:F

    .line 94
    invoke-virtual {p0}, Lcom/lhzl/feedback/view/FBProgressView;->invalidate()V

    return-void
.end method

.method public setStrokeWidth(I)V
    .locals 1

    .line 98
    iput p1, p0, Lcom/lhzl/feedback/view/FBProgressView;->mStrokeWidth:I

    .line 99
    iget-object v0, p0, Lcom/lhzl/feedback/view/FBProgressView;->mArcPaint:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 100
    invoke-virtual {p0}, Lcom/lhzl/feedback/view/FBProgressView;->requestLayout()V

    return-void
.end method
