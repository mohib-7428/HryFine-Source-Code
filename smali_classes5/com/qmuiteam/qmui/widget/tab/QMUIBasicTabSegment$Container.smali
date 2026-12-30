.class final Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;
.super Landroid/view/ViewGroup;
.source "QMUIBasicTabSegment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Container"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;


# direct methods
.method public constructor <init>(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;Landroid/content/Context;)V
    .locals 0

    .line 801
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    .line 802
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 803
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->setClipChildren(Z)V

    .line 804
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 943
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    .line 944
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$700(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabIndicator;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$800(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getSize()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 945
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$700(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabIndicator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, p0, p1, v1, v2}, Lcom/qmuiteam/qmui/widget/tab/QMUITabIndicator;->draw(Landroid/view/View;Landroid/graphics/Canvas;II)V

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 10

    .line 889
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {p1}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getViews()Ljava/util/List;

    move-result-object p1

    .line 890
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 p4, 0x0

    move v0, p4

    move v1, v0

    :goto_0
    if-ge v0, p2, :cond_1

    .line 894
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 895
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_9

    if-nez v1, :cond_2

    goto/16 :goto_4

    .line 904
    :cond_2
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingLeft()I

    move-result v0

    move v1, p4

    :goto_1
    if-ge v1, p2, :cond_8

    .line 906
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qmuiteam/qmui/widget/tab/QMUITabView;

    .line 907
    invoke-virtual {v2}, Lcom/qmuiteam/qmui/widget/tab/QMUITabView;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_3

    .line 910
    :cond_3
    invoke-virtual {v2}, Lcom/qmuiteam/qmui/widget/tab/QMUITabView;->getMeasuredWidth()I

    move-result v3

    .line 911
    iget-object v4, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v4}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;

    .line 912
    iget v5, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->leftAddonMargin:I

    add-int/2addr v0, v5

    .line 913
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingTop()I

    move-result v5

    add-int v6, v0, v3

    sub-int v7, p5, p3

    .line 914
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingBottom()I

    move-result v8

    sub-int/2addr v7, v8

    .line 913
    invoke-virtual {v2, v0, v5, v6, v7}, Lcom/qmuiteam/qmui/widget/tab/QMUITabView;->layout(IIII)V

    .line 918
    iget v5, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->contentLeft:I

    .line 919
    iget v7, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->contentWidth:I

    .line 920
    iget-object v8, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v8}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$500(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_4

    iget-object v8, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v8}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$700(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabIndicator;

    move-result-object v8

    if-eqz v8, :cond_4

    iget-object v8, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v8}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$700(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabIndicator;

    move-result-object v8

    invoke-virtual {v8}, Lcom/qmuiteam/qmui/widget/tab/QMUITabIndicator;->isIndicatorWidthFollowContent()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 921
    invoke-virtual {v2}, Lcom/qmuiteam/qmui/widget/tab/QMUITabView;->getContentViewLeft()I

    move-result v3

    add-int/2addr v0, v3

    .line 922
    invoke-virtual {v2}, Lcom/qmuiteam/qmui/widget/tab/QMUITabView;->getContentViewWidth()I

    move-result v3

    :cond_4
    if-ne v5, v0, :cond_5

    if-eq v7, v3, :cond_6

    .line 928
    :cond_5
    iput v0, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->contentLeft:I

    .line 929
    iput v3, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->contentWidth:I

    .line 931
    :cond_6
    iget v0, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->rightAddonMargin:I

    add-int/2addr v6, v0

    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    .line 932
    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$500(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)I

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$600(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)I

    move-result v0

    goto :goto_2

    :cond_7
    move v0, p4

    :goto_2
    add-int/2addr v6, v0

    move v0, v6

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 935
    :cond_8
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    iget p1, p1, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->mCurrentSelectedIndex:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_9

    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    iget-object p1, p1, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->mSelectAnimator:Landroid/animation/Animator;

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    .line 936
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->needPreventEvent()Z

    move-result p1

    if-nez p1, :cond_9

    .line 937
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {p1}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object p2

    iget-object p3, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    iget p3, p3, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->mCurrentSelectedIndex:I

    invoke-virtual {p2, p3}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/qmuiteam/qmui/widget/tab/QMUITab;

    invoke-static {p1, p2, p4}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$300(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;Lcom/qmuiteam/qmui/widget/tab/QMUITab;Z)V

    :cond_9
    :goto_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 12

    .line 810
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 811
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 812
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getViews()Ljava/util/List;

    move-result-object v0

    .line 813
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_1

    .line 818
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 819
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_a

    if-nez v4, :cond_2

    goto/16 :goto_7

    .line 828
    :cond_2
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingTop()I

    move-result v3

    sub-int v3, p2, v3

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v3, v5

    .line 830
    iget-object v5, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v5}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$500(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v7, 0x1

    if-ne v5, v7, :cond_4

    .line 832
    div-int v4, p1, v4

    move v5, v2

    :goto_1
    if-ge v5, v1, :cond_9

    .line 834
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 835
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_2

    .line 838
    :cond_3
    invoke-static {v4, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 839
    invoke-static {v3, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 840
    invoke-virtual {v7, v8, v9}, Landroid/view/View;->measure(II)V

    .line 843
    iget-object v7, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v7}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object v7

    invoke-virtual {v7, v5}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/qmuiteam/qmui/widget/tab/QMUITab;

    .line 844
    iput v2, v7, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->leftAddonMargin:I

    .line 845
    iput v2, v7, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->rightAddonMargin:I

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    move v5, v2

    move v7, v5

    move v8, v4

    :goto_3
    if-ge v5, v1, :cond_6

    .line 850
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 851
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_4

    :cond_5
    const/high16 v10, -0x80000000

    .line 854
    invoke-static {p1, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 855
    invoke-static {v3, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 856
    invoke-virtual {v9, v10, v11}, Landroid/view/View;->measure(II)V

    .line 857
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    iget-object v10, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v10}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$600(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)I

    move-result v10

    add-int/2addr v9, v10

    add-int/2addr v7, v9

    .line 859
    iget-object v9, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v9}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object v9

    invoke-virtual {v9, v5}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/qmuiteam/qmui/widget/tab/QMUITab;

    .line 860
    iget v10, v9, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->leftSpaceWeight:F

    iget v11, v9, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->rightSpaceWeight:F

    add-float/2addr v10, v11

    add-float/2addr v8, v10

    .line 863
    iput v2, v9, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->leftAddonMargin:I

    .line 864
    iput v2, v9, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->rightAddonMargin:I

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 867
    :cond_6
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v3}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$600(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)I

    move-result v3

    sub-int/2addr v7, v3

    cmpl-float v3, v8, v4

    if-lez v3, :cond_8

    if-ge v7, p1, :cond_8

    sub-int v3, p1, v7

    :goto_5
    if-ge v2, v1, :cond_9

    .line 873
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 874
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_6

    .line 877
    :cond_7
    iget-object v4, p0, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->this$0:Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;

    invoke-static {v4}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;->access$400(Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment;)Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/qmuiteam/qmui/widget/tab/QMUITabAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;

    int-to-float v5, v3

    .line 878
    iget v6, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->leftSpaceWeight:F

    mul-float/2addr v6, v5

    div-float/2addr v6, v8

    float-to-int v6, v6

    iput v6, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->leftAddonMargin:I

    .line 879
    iget v6, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->rightSpaceWeight:F

    mul-float/2addr v5, v6

    div-float/2addr v5, v8

    float-to-int v5, v5

    iput v5, v4, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->rightAddonMargin:I

    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    move p1, v7

    .line 884
    :cond_9
    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->setMeasuredDimension(II)V

    return-void

    .line 824
    :cond_a
    :goto_7
    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/tab/QMUIBasicTabSegment$Container;->setMeasuredDimension(II)V

    return-void
.end method
