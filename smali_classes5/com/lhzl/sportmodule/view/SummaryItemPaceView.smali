.class public Lcom/lhzl/sportmodule/view/SummaryItemPaceView;
.super Landroid/widget/RelativeLayout;
.source "SummaryItemPaceView.java"


# instance fields
.field private itemProgress:Landroid/view/View;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 34
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 45
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 49
    iput-object p1, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->mContext:Landroid/content/Context;

    .line 50
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/lhzl/sportmodule/R$layout;->layout_summary_pace:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 51
    sget p1, Lcom/lhzl/sportmodule/R$id;->summary_pace_item_progress_view:I

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->itemProgress:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public setItemProgress(FI)V
    .locals 3

    .line 55
    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v0

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/SportConfigure;->getSummaryProgressWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->getMeasuredWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/lhzl/sportmodule/SportConfigure;->setSummaryProgressWidth(I)V

    .line 56
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/SportConfigure;->getSummaryProgressWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    float-to-int p1, p1

    const/4 v1, -0x1

    invoke-direct {v0, p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 57
    iget-object p1, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->itemProgress:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_2

    const/4 p1, 0x1

    if-eq p2, p1, :cond_1

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    iget-object p1, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->itemProgress:Landroid/view/View;

    iget-object p2, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->mContext:Landroid/content/Context;

    sget v0, Lcom/lhzl/sportmodule/R$drawable;->bg_summary_pace_item_slowest:I

    invoke-static {p2, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 64
    :cond_1
    iget-object p1, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->itemProgress:Landroid/view/View;

    iget-object p2, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->mContext:Landroid/content/Context;

    sget v0, Lcom/lhzl/sportmodule/R$drawable;->bg_summary_pace_item_fastest:I

    invoke-static {p2, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 60
    :cond_2
    iget-object p1, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->itemProgress:Landroid/view/View;

    iget-object p2, p0, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->mContext:Landroid/content/Context;

    sget v0, Lcom/lhzl/sportmodule/R$drawable;->bg_summary_pace_item_normal:I

    invoke-static {p2, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 71
    :goto_0
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->postInvalidate()V

    return-void
.end method
