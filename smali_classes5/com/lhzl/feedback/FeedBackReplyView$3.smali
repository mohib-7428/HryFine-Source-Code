.class Lcom/lhzl/feedback/FeedBackReplyView$3;
.super Ljava/lang/Object;
.source "FeedBackReplyView.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 180
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView$3;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 193
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 194
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView$3;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-static {v0}, Lcom/lhzl/feedback/FeedBackReplyView;->access$200(Lcom/lhzl/feedback/FeedBackReplyView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%d/%d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 195
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView$3;->this$0:Lcom/lhzl/feedback/FeedBackReplyView;

    invoke-static {v0}, Lcom/lhzl/feedback/FeedBackReplyView;->access$300(Lcom/lhzl/feedback/FeedBackReplyView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
