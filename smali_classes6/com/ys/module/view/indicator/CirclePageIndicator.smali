.class public Lcom/ys/module/view/indicator/CirclePageIndicator;
.super Landroid/view/View;
.source "CirclePageIndicator.java"

# interfaces
.implements Lcom/ys/module/view/indicator/PageIndicator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;
    }
.end annotation


# static fields
.field private static final INVALID_POINTER:I = -0x1


# instance fields
.field private mActivePointerId:I

.field private mCentered:Z

.field private mCurrentPage:I

.field private mIsDragging:Z

.field private mLastMotionX:F

.field private mListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private mOrientation:I

.field private mPageOffset:F

.field private final mPaintFill:Landroid/graphics/Paint;

.field private final mPaintPageFill:Landroid/graphics/Paint;

.field private final mPaintStroke:Landroid/graphics/Paint;

.field private mRadius:F

.field private mScrollState:I

.field private mSnap:Z

.field private mSnapPage:I

.field private mTouchSlop:I

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, v0}, Lcom/ys/module/view/indicator/CirclePageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 78
    sget v0, Lcom/ys/module/R$attr;->vpiCirclePageIndicatorStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/ys/module/view/indicator/CirclePageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 17

    move-object/from16 v0, p0

    .line 82
    invoke-direct/range {p0 .. p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 54
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintPageFill:Landroid/graphics/Paint;

    .line 55
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    .line 56
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintFill:Landroid/graphics/Paint;

    const/high16 v2, -0x40800000    # -1.0f

    .line 68
    iput v2, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mLastMotionX:F

    const/4 v2, -0x1

    .line 69
    iput v2, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    .line 83
    invoke-virtual/range {p0 .. p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->isInEditMode()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 87
    sget v5, Lcom/ys/module/R$color;->white_bg_color:I

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    .line 88
    sget v6, Lcom/ys/module/R$color;->title_bg_color:I

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    .line 89
    sget v7, Lcom/ys/module/R$integer;->default_circle_indicator_orientation:I

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v7

    .line 90
    sget v8, Lcom/ys/module/R$color;->title_bg_color:I

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    .line 91
    sget v9, Lcom/ys/module/R$dimen;->DIMEN_1PX:I

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v9

    .line 92
    sget v10, Lcom/ys/module/R$dimen;->DIMEN_6PX:I

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v10

    .line 93
    sget v11, Lcom/ys/module/R$bool;->default_circle_indicator_centered:I

    invoke-virtual {v2, v11}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v11

    .line 94
    sget v12, Lcom/ys/module/R$bool;->default_circle_indicator_snap:I

    invoke-virtual {v2, v12}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    .line 97
    sget-object v12, Lcom/ys/module/R$styleable;->CirclePageIndicator:[I

    const/4 v13, 0x0

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    move/from16 v16, v2

    move/from16 v2, p3

    invoke-virtual {v14, v15, v12, v2, v13}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    .line 99
    sget v12, Lcom/ys/module/R$styleable;->CirclePageIndicator_centered:I

    invoke-virtual {v2, v12, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v11

    iput-boolean v11, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCentered:Z

    .line 100
    sget v11, Lcom/ys/module/R$styleable;->CirclePageIndicator_android_orientation:I

    invoke-virtual {v2, v11, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    iput v7, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    .line 101
    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 102
    sget v7, Lcom/ys/module/R$styleable;->CirclePageIndicator_pageColor:I

    invoke-virtual {v2, v7, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 104
    sget v1, Lcom/ys/module/R$styleable;->CirclePageIndicator_strokeColors:I

    invoke-virtual {v2, v1, v8}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    sget v1, Lcom/ys/module/R$styleable;->CirclePageIndicator_strokeWidth:I

    invoke-virtual {v2, v1, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 106
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 107
    sget v1, Lcom/ys/module/R$styleable;->CirclePageIndicator_fillColor:I

    invoke-virtual {v2, v1, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    sget v1, Lcom/ys/module/R$styleable;->CirclePageIndicator_radius:I

    invoke-virtual {v2, v1, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    .line 109
    sget v1, Lcom/ys/module/R$styleable;->CirclePageIndicator_snap:I

    move/from16 v3, v16

    invoke-virtual {v2, v1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnap:Z

    .line 111
    sget v1, Lcom/ys/module/R$styleable;->CirclePageIndicator_android_background:I

    invoke-virtual {v2, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 113
    invoke-virtual {v0, v1}, Lcom/ys/module/view/indicator/CirclePageIndicator;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 116
    :cond_1
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    .line 118
    invoke-static/range {p1 .. p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    .line 119
    invoke-static {v1}, Landroidx/core/view/ViewConfigurationCompat;->getScaledPagingTouchSlop(Landroid/view/ViewConfiguration;)I

    move-result v1

    iput v1, v0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mTouchSlop:I

    return-void
.end method

.method private measureLong(I)I
    .locals 5

    .line 467
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 468
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_2

    .line 470
    iget-object v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-nez v1, :cond_0

    goto :goto_0

    .line 475
    :cond_0
    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v1

    .line 476
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    mul-int/lit8 v3, v1, 0x2

    int-to-float v3, v3

    iget v4, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    add-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v2, v1

    float-to-int v1, v2

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_1

    .line 480
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_1
    move p1, v1

    :cond_2
    :goto_0
    return p1
.end method

.method private measureShort(I)I
    .locals 3

    .line 494
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 495
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v1, 0x40000000    # 2.0f

    .line 502
    iget v2, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    mul-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingBottom()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v2, v1

    float-to-int v1, v2

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_1

    .line 505
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    return p1
.end method


# virtual methods
.method public getFillColor()I
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintFill:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getOrientation()I
    .locals 1

    .line 164
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    return v0
.end method

.method public getPageColor()I
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintPageFill:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getRadius()F
    .locals 1

    .line 191
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    return v0
.end method

.method public getStrokeColor()I
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getStrokeWidth()F
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    return v0
.end method

.method public isCentered()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCentered:Z

    return v0
.end method

.method public isSnap()Z
    .locals 1

    .line 200
    iget-boolean v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnap:Z

    return v0
.end method

.method public notifyDataSetChanged()V
    .locals 0

    .line 404
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 205
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 207
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_0

    return-void

    .line 210
    :cond_0
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 215
    :cond_1
    iget v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    if-lt v1, v0, :cond_2

    add-int/lit8 v0, v0, -0x1

    .line 216
    invoke-virtual {p0, v0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->setCurrentItem(I)V

    return-void

    .line 224
    :cond_2
    iget v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    if-nez v1, :cond_3

    .line 225
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getWidth()I

    move-result v1

    .line 226
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingLeft()I

    move-result v2

    .line 227
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingRight()I

    move-result v3

    .line 228
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingTop()I

    move-result v4

    goto :goto_0

    .line 230
    :cond_3
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getHeight()I

    move-result v1

    .line 231
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingTop()I

    move-result v2

    .line 232
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingBottom()I

    move-result v3

    .line 233
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getPaddingLeft()I

    move-result v4

    .line 236
    :goto_0
    iget v5, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v5

    int-to-float v4, v4

    add-float/2addr v4, v5

    int-to-float v7, v2

    add-float/2addr v7, v5

    .line 239
    iget-boolean v8, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCentered:Z

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v8, :cond_4

    sub-int/2addr v1, v2

    sub-int/2addr v1, v3

    int-to-float v1, v1

    div-float/2addr v1, v9

    int-to-float v2, v0

    mul-float/2addr v2, v6

    div-float/2addr v2, v9

    sub-float/2addr v1, v2

    add-float/2addr v7, v1

    .line 247
    :cond_4
    iget-object v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5

    .line 248
    iget-object v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    div-float/2addr v1, v9

    sub-float/2addr v5, v1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_9

    int-to-float v2, v1

    mul-float/2addr v2, v6

    add-float/2addr v2, v7

    .line 254
    iget v3, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    if-nez v3, :cond_6

    move v3, v4

    goto :goto_2

    :cond_6
    move v3, v2

    move v2, v4

    .line 262
    :goto_2
    iget-object v8, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintPageFill:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getAlpha()I

    move-result v8

    if-lez v8, :cond_7

    .line 263
    iget-object v8, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintPageFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v5, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 267
    :cond_7
    iget v8, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    cmpl-float v9, v5, v8

    if-eqz v9, :cond_8

    .line 268
    iget-object v9, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 273
    :cond_9
    iget-boolean v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnap:Z

    if-eqz v0, :cond_a

    iget v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnapPage:I

    goto :goto_3

    :cond_a
    iget v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    :goto_3
    int-to-float v1, v1

    mul-float/2addr v1, v6

    if-nez v0, :cond_b

    .line 275
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPageOffset:F

    mul-float/2addr v0, v6

    add-float/2addr v1, v0

    .line 277
    :cond_b
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    if-nez v0, :cond_c

    add-float/2addr v7, v1

    move v10, v7

    move v7, v4

    move v4, v10

    goto :goto_4

    :cond_c
    add-float/2addr v7, v1

    .line 284
    :goto_4
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    iget-object v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 452
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    if-nez v0, :cond_0

    .line 453
    invoke-direct {p0, p1}, Lcom/ys/module/view/indicator/CirclePageIndicator;->measureLong(I)I

    move-result p1

    invoke-direct {p0, p2}, Lcom/ys/module/view/indicator/CirclePageIndicator;->measureShort(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/ys/module/view/indicator/CirclePageIndicator;->setMeasuredDimension(II)V

    goto :goto_0

    .line 455
    :cond_0
    invoke-direct {p0, p1}, Lcom/ys/module/view/indicator/CirclePageIndicator;->measureShort(I)I

    move-result p1

    invoke-direct {p0, p2}, Lcom/ys/module/view/indicator/CirclePageIndicator;->measureLong(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/ys/module/view/indicator/CirclePageIndicator;->setMeasuredDimension(II)V

    :goto_0
    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 409
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mScrollState:I

    .line 411
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    if-eqz v0, :cond_0

    .line 412
    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    .line 418
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    .line 419
    iput p2, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPageOffset:F

    .line 420
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    .line 422
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    if-eqz v0, :cond_0

    .line 423
    invoke-interface {v0, p1, p2, p3}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_0
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 429
    iget-boolean v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnap:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mScrollState:I

    if-nez v0, :cond_1

    .line 430
    :cond_0
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    .line 431
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnapPage:I

    .line 432
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    .line 435
    :cond_1
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    if-eqz v0, :cond_2

    .line 436
    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_2
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 513
    check-cast p1, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;

    .line 514
    invoke-virtual {p1}, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 515
    iget v0, p1, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;->currentPage:I

    iput v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    .line 516
    iget p1, p1, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;->currentPage:I

    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnapPage:I

    .line 517
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->requestLayout()V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 522
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 523
    new-instance v1, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;

    invoke-direct {v1, v0}, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 524
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    iput v0, v1, Lcom/ys/module/view/indicator/CirclePageIndicator$SavedState;->currentPage:I

    return-object v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 288
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 295
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_e

    const/4 v3, 0x3

    if-eq v0, v1, :cond_9

    const/4 v4, 0x2

    if-eq v0, v4, :cond_6

    if-eq v0, v3, :cond_9

    const/4 v3, 0x5

    if-eq v0, v3, :cond_5

    const/4 v3, 0x6

    if-eq v0, v3, :cond_2

    goto/16 :goto_0

    .line 357
    :cond_2
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v0

    .line 358
    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v3

    .line 359
    iget v4, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    if-ne v3, v4, :cond_4

    if-nez v0, :cond_3

    move v2, v1

    .line 361
    :cond_3
    invoke-static {p1, v2}, Landroidx/core/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    iput v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    .line 363
    :cond_4
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->findPointerIndex(Landroid/view/MotionEvent;I)I

    move-result v0

    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result p1

    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mLastMotionX:F

    goto/16 :goto_0

    .line 350
    :cond_5
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v0

    .line 351
    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v2

    iput v2, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mLastMotionX:F

    .line 352
    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result p1

    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    goto/16 :goto_0

    .line 303
    :cond_6
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->findPointerIndex(Landroid/view/MotionEvent;I)I

    move-result v0

    .line 304
    invoke-static {p1, v0}, Landroidx/core/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result p1

    .line 305
    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mLastMotionX:F

    sub-float v0, p1, v0

    .line 307
    iget-boolean v2, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mIsDragging:Z

    if-nez v2, :cond_7

    .line 308
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mTouchSlop:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    .line 309
    iput-boolean v1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mIsDragging:Z

    .line 313
    :cond_7
    iget-boolean v2, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mIsDragging:Z

    if-eqz v2, :cond_f

    .line 314
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mLastMotionX:F

    .line 315
    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->isFakeDragging()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->beginFakeDrag()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 316
    :cond_8
    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->fakeDragBy(F)V

    goto :goto_0

    .line 325
    :cond_9
    iget-boolean v4, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mIsDragging:Z

    if-nez v4, :cond_d

    .line 326
    iget-object v4, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v4

    .line 327
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v5, v6

    const/high16 v7, 0x40c00000    # 6.0f

    div-float/2addr v5, v7

    .line 331
    iget v7, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    if-lez v7, :cond_b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    sub-float v8, v6, v5

    cmpg-float v7, v7, v8

    if-gez v7, :cond_b

    if-eq v0, v3, :cond_a

    .line 333
    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_a
    return v1

    .line 336
    :cond_b
    iget v7, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    sub-int/2addr v4, v1

    if-ge v7, v4, :cond_d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    add-float/2addr v6, v5

    cmpl-float p1, p1, v6

    if-lez p1, :cond_d

    if-eq v0, v3, :cond_c

    .line 338
    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_c
    return v1

    .line 344
    :cond_d
    iput-boolean v2, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mIsDragging:Z

    const/4 p1, -0x1

    .line 345
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    .line 346
    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->isFakeDragging()Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->endFakeDrag()V

    goto :goto_0

    .line 298
    :cond_e
    invoke-static {p1, v2}, Landroidx/core/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    iput v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mActivePointerId:I

    .line 299
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mLastMotionX:F

    :cond_f
    :goto_0
    return v1

    :cond_10
    :goto_1
    return v2
.end method

.method public setCentered(Z)V
    .locals 0

    .line 124
    iput-boolean p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCentered:Z

    .line 125
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setCurrentItem(I)V
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_0

    .line 397
    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 398
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mCurrentPage:I

    .line 399
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void

    .line 395
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager has not been bound."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFillColor(I)V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintFill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-void
.end method

.method public setOrientation(I)V
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 159
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Orientation must be either HORIZONTAL or VERTICAL."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 154
    :cond_1
    :goto_0
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mOrientation:I

    .line 155
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->requestLayout()V

    return-void
.end method

.method public setPageColor(I)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintPageFill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 134
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setRadius(F)V
    .locals 0

    .line 186
    iput p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mRadius:F

    .line 187
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setSnap(Z)V
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mSnap:Z

    .line 196
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setStrokeColor(I)V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 169
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setStrokeWidth(F)V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mPaintStroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 178
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 2

    .line 372
    iget-object v0, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 376
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 378
    :cond_1
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 381
    iput-object p1, p0, Lcom/ys/module/view/indicator/CirclePageIndicator;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 382
    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 383
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/CirclePageIndicator;->invalidate()V

    return-void

    .line 379
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager does not have adapter instance."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;I)V
    .locals 0

    .line 388
    invoke-virtual {p0, p1}, Lcom/ys/module/view/indicator/CirclePageIndicator;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 389
    invoke-virtual {p0, p2}, Lcom/ys/module/view/indicator/CirclePageIndicator;->setCurrentItem(I)V

    return-void
.end method
