.class public Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "QMUIRadiusImageView2.java"

# interfaces
.implements Lcom/qmuiteam/qmui/layout/IQMUILayout;


# static fields
.field private static final DEFAULT_BORDER_COLOR:I = -0x777778


# instance fields
.field private mAlphaViewHelper:Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

.field private mBorderColor:I

.field private mBorderWidth:I

.field private mColorFilter:Landroid/graphics/ColorFilter;

.field private mIsCircle:Z

.field private mIsInOnTouchEvent:Z

.field private mIsSelected:Z

.field private mIsTouchSelectModeEnabled:Z

.field private mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

.field private mSelectedBorderColor:I

.field private mSelectedBorderWidth:I

.field private mSelectedColorFilter:Landroid/graphics/ColorFilter;

.field private mSelectedMaskColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 61
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    .line 47
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    .line 58
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsInOnTouchEvent:Z

    const/4 v1, 0x0

    .line 62
    invoke-direct {p0, p1, v1, v0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 66
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    .line 47
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    .line 58
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsInOnTouchEvent:Z

    .line 67
    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 71
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    .line 47
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    .line 58
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsInOnTouchEvent:Z

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getAlphaViewHelper()Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mAlphaViewHelper:Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    if-nez v0, :cond_0

    .line 111
    new-instance v0, Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mAlphaViewHelper:Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mAlphaViewHelper:Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    return-object v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 76
    new-instance v0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-direct {v0, p1, p2, p3, p0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILandroid/view/View;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setChangeAlphaWhenPress(Z)V

    .line 78
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setChangeAlphaWhenDisable(Z)V

    .line 80
    sget-object v1, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 83
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_border_width:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    .line 84
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_border_color:I

    const p3, -0x777778

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    .line 85
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_selected_border_width:I

    iget p3, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderWidth:I

    .line 87
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_selected_border_color:I

    iget p3, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderColor:I

    .line 89
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_selected_mask_color:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    if-eqz p2, :cond_0

    .line 92
    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    iget p3, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DARKEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedColorFilter:Landroid/graphics/ColorFilter;

    .line 95
    :cond_0
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_is_touch_select_mode_enabled:I

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    .line 97
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_is_circle:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    if-nez p2, :cond_1

    .line 99
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRadiusImageView2_qmui_corner_radius:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setRadius(I)V

    .line 102
    :cond_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 104
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    iget p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderWidth(I)V

    .line 105
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    iget p2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderColor(I)V

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 490
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 491
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getHeight()I

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->drawDividers(Landroid/graphics/Canvas;II)V

    .line 492
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->dispatchRoundBorderDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getBorderColor()I
    .locals 1

    .line 164
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    return v0
.end method

.method public getBorderWidth()I
    .locals 1

    .line 168
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    return v0
.end method

.method public getCornerRadius()I
    .locals 1

    .line 172
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getRadius()I

    move-result v0

    return v0
.end method

.method public getHideRadiusSide()I
    .locals 1

    .line 422
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getHideRadiusSide()I

    move-result v0

    return v0
.end method

.method public getRadius()I
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getRadius()I

    move-result v0

    return v0
.end method

.method public getSelectedBorderColor()I
    .locals 1

    .line 176
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderColor:I

    return v0
.end method

.method public getSelectedBorderWidth()I
    .locals 1

    .line 180
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderWidth:I

    return v0
.end method

.method public getSelectedMaskColor()I
    .locals 1

    .line 184
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    return v0
.end method

.method public getShadowAlpha()F
    .locals 1

    .line 485
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getShadowAlpha()F

    move-result v0

    return v0
.end method

.method public getShadowColor()I
    .locals 1

    .line 475
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getShadowColor()I

    move-result v0

    return v0
.end method

.method public getShadowElevation()I
    .locals 1

    .line 460
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getShadowElevation()I

    move-result v0

    return v0
.end method

.method public hasBorder()Z
    .locals 1

    .line 569
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->hasBorder()Z

    move-result v0

    return v0
.end method

.method public hasBottomSeparator()Z
    .locals 1

    .line 589
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->hasBottomSeparator()Z

    move-result v0

    return v0
.end method

.method public hasLeftSeparator()Z
    .locals 1

    .line 574
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->hasLeftSeparator()Z

    move-result v0

    return v0
.end method

.method public hasRightSeparator()Z
    .locals 1

    .line 584
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->hasRightSeparator()Z

    move-result v0

    return v0
.end method

.method public hasTopSeparator()Z
    .locals 1

    .line 579
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->hasTopSeparator()Z

    move-result v0

    return v0
.end method

.method public isCircle()Z
    .locals 1

    .line 189
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .line 193
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    return v0
.end method

.method public isTouchSelectModeEnabled()Z
    .locals 1

    .line 520
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    return v0
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 198
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getMeasuredWidthSpec(I)I

    move-result p1

    .line 199
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->getMeasuredHeightSpec(I)I

    move-result p2

    .line 200
    invoke-super {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;->onMeasure(II)V

    .line 201
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->handleMiniWidth(II)I

    move-result v0

    .line 202
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getMeasuredHeight()I

    move-result v2

    invoke-virtual {v1, p2, v2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->handleMiniHeight(II)I

    move-result v1

    if-ne p1, v0, :cond_0

    if-eq p2, v1, :cond_1

    .line 204
    :cond_0
    invoke-super {p0, v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->onMeasure(II)V

    .line 206
    :cond_1
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    if-eqz p1, :cond_3

    .line 207
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getMeasuredHeight()I

    move-result p1

    .line 208
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getMeasuredWidth()I

    move-result p2

    .line 209
    div-int/lit8 v0, p2, 0x2

    if-eq p1, p2, :cond_2

    .line 211
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 212
    div-int/lit8 v0, p1, 0x2

    const/high16 p2, 0x40000000    # 2.0f

    .line 213
    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 214
    invoke-super {p0, p1, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onMeasure(II)V

    .line 216
    :cond_2
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setRadius(I)V

    :cond_3
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 546
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->isClickable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 547
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 548
    :cond_0
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    .line 549
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsInOnTouchEvent:Z

    .line 550
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v0, :cond_1

    const/4 v0, 0x3

    if-eq v1, v0, :cond_1

    const/4 v0, 0x4

    if-eq v1, v0, :cond_1

    const/16 v0, 0x8

    if-eq v1, v0, :cond_1

    goto :goto_0

    .line 558
    :cond_1
    invoke-virtual {p0, v2}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setSelected(Z)V

    goto :goto_0

    .line 552
    :cond_2
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setSelected(Z)V

    .line 561
    :goto_0
    iput-boolean v2, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsInOnTouchEvent:Z

    .line 564
    :cond_3
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onlyShowBottomDivider(IIII)V
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->onlyShowBottomDivider(IIII)V

    .line 256
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public onlyShowLeftDivider(IIII)V
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->onlyShowLeftDivider(IIII)V

    .line 262
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public onlyShowRightDivider(IIII)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->onlyShowRightDivider(IIII)V

    .line 268
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public onlyShowTopDivider(IIII)V
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->onlyShowTopDivider(IIII)V

    .line 249
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public setBorderColor(I)V
    .locals 1

    .line 353
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    if-eq v0, p1, :cond_0

    .line 354
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    .line 355
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-nez v0, :cond_0

    .line 356
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderColor(I)V

    .line 357
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    return-void
.end method

.method public setBorderWidth(I)V
    .locals 1

    .line 364
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    if-eq v0, p1, :cond_0

    .line 365
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    .line 366
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-nez v0, :cond_0

    .line 367
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderWidth(I)V

    .line 368
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    return-void
.end method

.method public setBottomDividerAlpha(I)V
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBottomDividerAlpha(I)V

    .line 300
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public setChangeAlphaWhenDisable(Z)V
    .locals 1

    .line 152
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getAlphaViewHelper()Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;->setChangeAlphaWhenDisable(Z)V

    return-void
.end method

.method public setChangeAlphaWhenPress(Z)V
    .locals 1

    .line 143
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getAlphaViewHelper()Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;->setChangeAlphaWhenPress(Z)V

    return-void
.end method

.method public setCircle(Z)V
    .locals 1

    .line 156
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    if-eq v0, p1, :cond_0

    .line 157
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsCircle:Z

    .line 158
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->requestLayout()V

    .line 159
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 535
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mColorFilter:Landroid/graphics/ColorFilter;

    if-ne v0, p1, :cond_0

    return-void

    .line 538
    :cond_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mColorFilter:Landroid/graphics/ColorFilter;

    .line 539
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-nez v0, :cond_1

    .line 540
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_1
    return-void
.end method

.method public setCornerRadius(I)V
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->setRadius(I)V

    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 133
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setEnabled(Z)V

    .line 134
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getAlphaViewHelper()Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;->onEnabledChanged(Landroid/view/View;Z)V

    return-void
.end method

.method protected setFrame(IIII)Z
    .locals 0

    .line 122
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->setFrame(IIII)Z

    move-result p1

    return p1
.end method

.method public setHeightLimit(I)Z
    .locals 1

    .line 436
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setHeightLimit(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 437
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->requestLayout()V

    .line 438
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public setHideRadiusSide(I)V
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setHideRadiusSide(I)V

    return-void
.end method

.method public setLeftDividerAlpha(I)V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setLeftDividerAlpha(I)V

    .line 306
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public setOuterNormalColor(I)V
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setOuterNormalColor(I)V

    return-void
.end method

.method public setOutlineExcludePadding(Z)V
    .locals 1

    .line 450
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setOutlineExcludePadding(Z)V

    return-void
.end method

.method public setOutlineInset(IIII)V
    .locals 1

    .line 348
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setOutlineInset(IIII)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 1

    .line 127
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setPressed(Z)V

    .line 128
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->getAlphaViewHelper()Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaViewHelper;->onPressedChanged(Landroid/view/View;Z)V

    return-void
.end method

.method public setRadius(I)V
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRadius(I)V

    return-void
.end method

.method public setRadius(II)V
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRadius(II)V

    return-void
.end method

.method public setRadiusAndShadow(IIF)V
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRadiusAndShadow(IIF)V

    return-void
.end method

.method public setRadiusAndShadow(IIIF)V
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRadiusAndShadow(IIIF)V

    return-void
.end method

.method public setRadiusAndShadow(IIIIF)V
    .locals 6

    .line 328
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRadiusAndShadow(IIIIF)V

    return-void
.end method

.method public setRightDividerAlpha(I)V
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRightDividerAlpha(I)V

    .line 312
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public setSelected(Z)V
    .locals 2

    .line 497
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsInOnTouchEvent:Z

    if-nez v0, :cond_0

    .line 498
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setSelected(Z)V

    .line 500
    :cond_0
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eq v0, p1, :cond_4

    .line 501
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eqz p1, :cond_1

    .line 503
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedColorFilter:Landroid/graphics/ColorFilter;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_0

    .line 505
    :cond_1
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mColorFilter:Landroid/graphics/ColorFilter;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 507
    :goto_0
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eqz p1, :cond_2

    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderWidth:I

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderWidth:I

    :goto_1
    if-eqz p1, :cond_3

    .line 508
    iget p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderColor:I

    goto :goto_2

    :cond_3
    iget p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mBorderColor:I

    .line 509
    :goto_2
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v1, v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderWidth(I)V

    .line 510
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderColor(I)V

    .line 511
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_4
    return-void
.end method

.method public setSelectedBorderColor(I)V
    .locals 1

    .line 374
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderColor:I

    if-eq v0, p1, :cond_0

    .line 375
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderColor:I

    .line 376
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eqz v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderColor(I)V

    .line 378
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    return-void
.end method

.method public setSelectedBorderWidth(I)V
    .locals 1

    .line 385
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderWidth:I

    if-eq v0, p1, :cond_0

    .line 386
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedBorderWidth:I

    .line 387
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eqz v0, :cond_0

    .line 388
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setBorderWidth(I)V

    .line 389
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    return-void
.end method

.method public setSelectedColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 524
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedColorFilter:Landroid/graphics/ColorFilter;

    if-ne v0, p1, :cond_0

    return-void

    .line 527
    :cond_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedColorFilter:Landroid/graphics/ColorFilter;

    .line 528
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eqz v0, :cond_1

    .line 529
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_1
    return-void
.end method

.method public setSelectedMaskColor(I)V
    .locals 3

    .line 395
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    if-eq v0, p1, :cond_1

    .line 396
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    if-eqz p1, :cond_0

    .line 398
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DARKEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedColorFilter:Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 400
    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedColorFilter:Landroid/graphics/ColorFilter;

    .line 402
    :goto_0
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsSelected:Z

    if-eqz v0, :cond_1

    .line 403
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    .line 406
    :cond_1
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mSelectedMaskColor:I

    return-void
.end method

.method public setShadowAlpha(F)V
    .locals 1

    .line 465
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setShadowAlpha(F)V

    return-void
.end method

.method public setShadowColor(I)V
    .locals 1

    .line 470
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setShadowColor(I)V

    return-void
.end method

.method public setShadowElevation(I)V
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setShadowElevation(I)V

    return-void
.end method

.method public setShowBorderOnlyBeforeL(Z)V
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setShowBorderOnlyBeforeL(Z)V

    .line 412
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public setTopDividerAlpha(I)V
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setTopDividerAlpha(I)V

    .line 294
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public setTouchSelectModeEnabled(Z)V
    .locals 0

    .line 516
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mIsTouchSelectModeEnabled:Z

    return-void
.end method

.method public setUseThemeGeneralShadowElevation()V
    .locals 1

    .line 445
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setUseThemeGeneralShadowElevation()V

    return-void
.end method

.method public setWidthLimit(I)Z
    .locals 1

    .line 427
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setWidthLimit(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 428
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->requestLayout()V

    .line 429
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public updateBottomDivider(IIII)V
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateBottomDivider(IIII)V

    .line 230
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public updateBottomSeparatorColor(I)V
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateBottomSeparatorColor(I)V

    return-void
.end method

.method public updateLeftDivider(IIII)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateLeftDivider(IIII)V

    .line 236
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public updateLeftSeparatorColor(I)V
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateLeftSeparatorColor(I)V

    return-void
.end method

.method public updateRightDivider(IIII)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateRightDivider(IIII)V

    .line 242
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public updateRightSeparatorColor(I)V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateRightSeparatorColor(I)V

    return-void
.end method

.method public updateTopDivider(IIII)V
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateTopDivider(IIII)V

    .line 224
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->invalidate()V

    return-void
.end method

.method public updateTopSeparatorColor(I)V
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIRadiusImageView2;->mLayoutHelper:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->updateTopSeparatorColor(I)V

    return-void
.end method
