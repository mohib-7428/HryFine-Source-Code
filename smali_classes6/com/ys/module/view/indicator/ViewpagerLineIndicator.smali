.class public Lcom/ys/module/view/indicator/ViewpagerLineIndicator;
.super Landroid/view/View;
.source "ViewpagerLineIndicator.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/view/ViewGroup;",
        ">",
        "Landroid/view/View;",
        "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# instance fields
.field private color:I

.field private currentColor:I

.field private currentPosition:I

.field private lineColor:I

.field private nomalColor:I

.field private paddingSize:I

.field private pageChangeListener:Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;

.field private pageOffeset:F

.field private paint:Landroid/graphics/Paint;

.field top:I

.field private view:Landroid/view/ViewGroup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 29
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    .line 37
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->top:I

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageOffeset:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    .line 37
    iput v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->top:I

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageOffeset:F

    .line 45
    sget-object v0, Lcom/ys/module/R$styleable;->ViewpagerIndicator_:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 46
    sget v0, Lcom/ys/module/R$styleable;->ViewpagerIndicator__text_checked_color:I

    sget v1, Lcom/ys/module/R$color;->title_bg_color:I

    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentColor:I

    .line 47
    sget v0, Lcom/ys/module/R$styleable;->ViewpagerIndicator__text_nomalColor:I

    const v1, -0x777778

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->nomalColor:I

    .line 48
    sget v0, Lcom/ys/module/R$styleable;->ViewpagerIndicator__line_color:I

    sget v1, Lcom/ys/module/R$color;->title_bg_color:I

    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->lineColor:I

    .line 49
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 181
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 183
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :goto_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 63
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 65
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_0

    return-void

    .line 71
    :cond_0
    iget v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-le v1, v0, :cond_1

    return-void

    .line 74
    :cond_1
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->view:Landroid/view/ViewGroup;

    iget v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paddingSize:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 75
    iget-object v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->view:Landroid/view/ViewGroup;

    iget v3, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    iget v3, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paddingSize:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 77
    iget v3, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageOffeset:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2

    iget v3, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    iget-object v4, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v4

    sub-int/2addr v4, v2

    if-ge v3, v4, :cond_2

    .line 79
    iget-object v3, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->view:Landroid/view/ViewGroup;

    iget v4, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 80
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    iget v5, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paddingSize:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    .line 81
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    iget v5, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paddingSize:I

    sub-int/2addr v3, v5

    int-to-float v3, v3

    .line 83
    iget v5, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageOffeset:F

    mul-float/2addr v4, v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v7, v6, v5

    mul-float/2addr v7, v0

    add-float v0, v4, v7

    mul-float/2addr v3, v5

    sub-float/2addr v6, v5

    mul-float/2addr v6, v1

    add-float v1, v3, v6

    :cond_2
    move v4, v0

    move v6, v1

    .line 87
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paint:Landroid/graphics/Paint;

    .line 88
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 89
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->lineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 90
    iget v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->top:I

    int-to-float v5, v0

    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->getHeight()I

    move-result v0

    int-to-float v7, v0

    iget-object v8, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageChangeListener:Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;

    if-eqz v0, :cond_0

    .line 143
    invoke-interface {v0, p1}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;->onPageScrollStateChanged(I)V

    :cond_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    .line 149
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    .line 150
    iput p2, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageOffeset:F

    .line 151
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->invalidate()V

    .line 152
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageChangeListener:Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;

    if-eqz v0, :cond_0

    .line 153
    invoke-interface {v0, p1, p2, p3}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;->onPageScrolled(IFI)V

    :cond_0
    return-void
.end method

.method public onPageSelected(I)V
    .locals 3

    const/4 v0, 0x0

    .line 160
    :goto_0
    iget-object v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 161
    iget-object v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->view:Landroid/view/ViewGroup;

    .line 162
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 163
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 164
    check-cast v1, Landroid/widget/TextView;

    if-ne p1, v0, :cond_0

    .line 166
    iget v2, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentColor:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 168
    :cond_0
    iget v2, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->nomalColor:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 173
    :cond_2
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageChangeListener:Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;

    if-eqz v0, :cond_3

    .line 174
    invoke-interface {v0, p1}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;->onPageSelected(I)V

    :cond_3
    return-void
.end method

.method public setColor(I)V
    .locals 0

    .line 124
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentColor:I

    .line 125
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->invalidate()V

    return-void
.end method

.method public setIndicatorView(Landroid/view/ViewGroup;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->view:Landroid/view/ViewGroup;

    .line 96
    iget-object v0, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 97
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 98
    check-cast v0, Landroid/widget/TextView;

    .line 99
    iget v1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    const/4 v0, 0x0

    .line 102
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 103
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 104
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 105
    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 108
    :cond_1
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->invalidate()V

    return-void
.end method

.method public setLineColor(I)V
    .locals 0

    .line 134
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->lineColor:I

    .line 135
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->invalidate()V

    return-void
.end method

.method public setNomalColor(I)V
    .locals 0

    .line 130
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->nomalColor:I

    return-void
.end method

.method public setPading(I)V
    .locals 0

    .line 119
    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->paddingSize:I

    .line 120
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->invalidate()V

    return-void
.end method

.method public setPageChangeListener(Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->pageChangeListener:Lcom/ys/module/view/indicator/ViewpagerLineIndicator$PageChangeListener;

    return-void
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    .line 113
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    iput p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->currentPosition:I

    .line 114
    iget-object p1, p0, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 115
    invoke-virtual {p0}, Lcom/ys/module/view/indicator/ViewpagerLineIndicator;->invalidate()V

    return-void
.end method
