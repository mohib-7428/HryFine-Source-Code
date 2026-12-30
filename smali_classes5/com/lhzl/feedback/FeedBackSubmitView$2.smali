.class Lcom/lhzl/feedback/FeedBackSubmitView$2;
.super Ljava/lang/Object;
.source "FeedBackSubmitView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/feedback/FeedBackSubmitView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/feedback/FeedBackSubmitView;


# direct methods
.method constructor <init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView$2;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 221
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 222
    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackSubmitView$2;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-virtual {v1, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->setCheckTab(I)V

    .line 223
    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackSubmitView$2;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-static {v1}, Lcom/lhzl/feedback/FeedBackSubmitView;->access$000(Lcom/lhzl/feedback/FeedBackSubmitView;)Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 224
    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackSubmitView$2;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-static {v1}, Lcom/lhzl/feedback/FeedBackSubmitView;->access$000(Lcom/lhzl/feedback/FeedBackSubmitView;)Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;

    move-result-object v1

    invoke-interface {v1, p1, v0}, Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;->onTabItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
