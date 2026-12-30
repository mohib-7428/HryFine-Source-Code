.class Lcom/lhzl/feedback/FeedBackSubmitView$1;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "FeedBackSubmitView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/feedback/FeedBackSubmitView;->initView(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/lhzl/feedback/FeedBackSubmitView;Landroid/content/Context;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView$1;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 0

    .line 83
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 84
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p4

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    .line 85
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    .line 86
    iget-object p3, p0, Lcom/lhzl/feedback/FeedBackSubmitView$1;->val$context:Landroid/content/Context;

    const/high16 p4, 0x40c00000    # 6.0f

    invoke-static {p3, p4}, Lcom/lhzl/feedback/FeedBackSubmitView;->dp2px(Landroid/content/Context;F)I

    move-result p3

    if-nez p2, :cond_0

    move p2, p3

    goto :goto_0

    .line 87
    :cond_0
    div-int/lit8 p2, p3, 0x2

    :goto_0
    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 88
    div-int/lit8 p3, p3, 0x2

    iput p3, p1, Landroid/graphics/Rect;->right:I

    return-void
.end method
