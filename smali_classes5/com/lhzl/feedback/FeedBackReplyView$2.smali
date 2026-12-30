.class Lcom/lhzl/feedback/FeedBackReplyView$2;
.super Ljava/lang/Object;
.source "FeedBackReplyView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/feedback/FeedBackReplyView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/feedback/FeedBackReplyView;


# direct methods
.method constructor <init>(Lcom/lhzl/feedback/FeedBackReplyView;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView$2;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView$2;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-static {v0}, Lcom/lhzl/feedback/FeedBackReplyView;->access$000(Lcom/lhzl/feedback/FeedBackReplyView;)Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView$2;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-static {v0}, Lcom/lhzl/feedback/FeedBackReplyView;->access$000(Lcom/lhzl/feedback/FeedBackReplyView;)Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;

    move-result-object v0

    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackReplyView$2;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-static {v1}, Lcom/lhzl/feedback/FeedBackReplyView;->access$100(Lcom/lhzl/feedback/FeedBackReplyView;)Lcom/lhzl/feedback/adapter/FBImageAdapter;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;->onAddClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;)V

    :cond_0
    return-void
.end method
