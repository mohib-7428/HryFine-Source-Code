.class public Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;
.super Landroid/widget/LinearLayout;
.source "QMUIBottomSheetGridLineLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;
    }
.end annotation


# static fields
.field private static DEFAULT_CALCULATOR:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;


# instance fields
.field private itemWidth:I

.field private linePaddingHor:I

.field private mFirstLineViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Landroid/widget/LinearLayout$LayoutParams;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mItemWidthCalculator:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;

.field private mSecondLineViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Landroid/widget/LinearLayout$LayoutParams;",
            ">;>;"
        }
    .end annotation
.end field

.field private maxItemCountInLines:I

.field private miniItemWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$1;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$1;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->DEFAULT_CALCULATOR:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;

    return-void
.end method

.method public constructor <init>(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;Ljava/util/List;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;",
            "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Landroid/widget/LinearLayout$LayoutParams;",
            ">;>;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Landroid/widget/LinearLayout$LayoutParams;",
            ">;>;)V"
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->miniItemWidth:I

    const/4 v0, 0x1

    .line 73
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->setOrientation(I)V

    const/16 v1, 0x30

    .line 74
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->setGravity(I)V

    if-nez p2, :cond_0

    .line 76
    sget-object p2, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->DEFAULT_CALCULATOR:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;

    :cond_0
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->mItemWidthCalculator:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;

    .line 79
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_grid_padding_top:I

    .line 78
    invoke-static {p2, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result p2

    .line 81
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_grid_padding_bottom:I

    .line 80
    invoke-static {v1, v2}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    .line 82
    invoke-virtual {p0, v2, p2, v2, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->setPadding(IIII)V

    .line 83
    iput-object p3, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->mFirstLineViews:Ljava/util/List;

    .line 84
    iput-object p4, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->mSecondLineViews:Ljava/util/List;

    if-eqz p3, :cond_1

    .line 86
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, v2

    :goto_0
    if-eqz p4, :cond_2

    .line 87
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_1

    :cond_2
    move v1, v2

    .line 85
    :goto_1
    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->maxItemCountInLines:I

    .line 89
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_padding_hor:I

    .line 88
    invoke-static {p2, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->linePaddingHor:I

    const/4 p2, -0x2

    if-eqz p3, :cond_3

    .line 92
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 94
    invoke-virtual {p0, p1, p3}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->createHorScroller(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Ljava/util/List;)Landroid/widget/HorizontalScrollView;

    move-result-object p3

    .line 95
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    if-eqz p4, :cond_5

    .line 99
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_5

    .line 100
    invoke-virtual {p0, p1, p4}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->createHorScroller(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Ljava/util/List;)Landroid/widget/HorizontalScrollView;

    move-result-object p3

    .line 101
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v0, :cond_4

    .line 105
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_grid_line_vertical_space:I

    .line 104
    invoke-static {p1, p2}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result p1

    iput p1, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 107
    :cond_4
    invoke-virtual {p0, p3, p4}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    return-void
.end method

.method private calculateItemWidth(IIII)I
    .locals 8

    .line 165
    iget v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->miniItemWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 166
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_grid_item_mini_width:I

    invoke-static {v0, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->miniItemWidth:I

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->mItemWidthCalculator:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v4, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->miniItemWidth:I

    move v3, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-interface/range {v1 .. v7}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;->calculate(Landroid/content/Context;IIIII)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected createHorScroller(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Ljava/util/List;)Landroid/widget/HorizontalScrollView;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Landroid/widget/LinearLayout$LayoutParams;",
            ">;>;)",
            "Landroid/widget/HorizontalScrollView;"
        }
    .end annotation

    .line 138
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 139
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 140
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    const/4 v2, 0x1

    .line 141
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 143
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x10

    .line 145
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 146
    iget p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->linePaddingHor:I

    invoke-virtual {v2, p1, v1, p1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_0

    .line 151
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    .line 152
    iget-object v3, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected measureChild(Landroid/view/View;II)V
    .locals 0

    .line 161
    invoke-super {p0, p1, p2, p3}, Landroid/widget/LinearLayout;->measureChild(Landroid/view/View;II)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 113
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 114
    iget v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->maxItemCountInLines:I

    iget v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->linePaddingHor:I

    invoke-direct {p0, v0, v1, v2, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->calculateItemWidth(IIII)I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->itemWidth:I

    .line 116
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->mFirstLineViews:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 117
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 118
    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget v3, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->itemWidth:I

    if-eq v2, v3, :cond_0

    .line 119
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->itemWidth:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    goto :goto_0

    .line 124
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->mSecondLineViews:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 125
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 126
    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget v3, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->itemWidth:I

    if-eq v2, v3, :cond_2

    .line 127
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;->itemWidth:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    goto :goto_1

    .line 132
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method
