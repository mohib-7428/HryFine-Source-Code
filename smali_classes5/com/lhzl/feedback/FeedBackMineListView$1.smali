.class Lcom/lhzl/feedback/FeedBackMineListView$1;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "FeedBackMineListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/feedback/FeedBackMineListView;->initView(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/feedback/FeedBackMineListView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/lhzl/feedback/FeedBackMineListView;Landroid/content/Context;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackMineListView$1;->this$0:Lcom/lhzl/feedback/FeedBackMineListView;

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackMineListView$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 2

    .line 45
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 46
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p4

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p4

    .line 47
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    .line 48
    iget-object p3, p0, Lcom/lhzl/feedback/FeedBackMineListView$1;->this$0:Lcom/lhzl/feedback/FeedBackMineListView;

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackMineListView$1;->val$context:Landroid/content/Context;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p3, v0, v1}, Lcom/lhzl/feedback/FeedBackMineListView;->dp2px(Landroid/content/Context;F)I

    move-result p3

    if-nez p2, :cond_0

    move v0, p3

    goto :goto_0

    .line 49
    :cond_0
    div-int/lit8 v0, p3, 0x2

    :goto_0
    iput v0, p1, Landroid/graphics/Rect;->top:I

    add-int/lit8 p4, p4, -0x1

    if-ne p2, p4, :cond_1

    goto :goto_1

    .line 50
    :cond_1
    div-int/lit8 p3, p3, 0x2

    :goto_1
    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method
