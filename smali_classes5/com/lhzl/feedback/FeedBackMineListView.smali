.class public Lcom/lhzl/feedback/FeedBackMineListView;
.super Landroid/widget/FrameLayout;
.source "FeedBackMineListView.java"


# instance fields
.field private backAdapter:Lcom/lhzl/feedback/adapter/FeedBackAdapter;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackMineListView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackMineListView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackMineListView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 36
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackMineListView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 2

    .line 40
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_mine_list_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackMineListView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 41
    sget v0, Lcom/lhzl/feedback/R$id;->fbmine_list_view:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackMineListView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackMineListView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 42
    new-instance v1, Lcom/lhzl/feedback/FeedBackMineListView$1;

    invoke-direct {v1, p0, p1}, Lcom/lhzl/feedback/FeedBackMineListView$1;-><init>(Lcom/lhzl/feedback/FeedBackMineListView;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method


# virtual methods
.method public dp2px(Landroid/content/Context;F)I
    .locals 0

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method public getAdapter()Lcom/lhzl/feedback/adapter/FeedBackAdapter;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackMineListView;->backAdapter:Lcom/lhzl/feedback/adapter/FeedBackAdapter;

    return-object v0
.end method

.method public setBackAdapter(Lcom/lhzl/feedback/adapter/FeedBackAdapter;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 57
    :cond_0
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackMineListView;->backAdapter:Lcom/lhzl/feedback/adapter/FeedBackAdapter;

    .line 58
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackMineListView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method
