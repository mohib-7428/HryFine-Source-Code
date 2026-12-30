.class Lcom/lhzl/feedback/FeedBackSubmitView$4;
.super Ljava/lang/Object;
.source "FeedBackSubmitView.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 236
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView$4;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 249
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 250
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView$4;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-static {v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->access$300(Lcom/lhzl/feedback/FeedBackSubmitView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%d/%d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 251
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView$4;->this$0:Lcom/lhzl/feedback/FeedBackSubmitView;

    invoke-static {v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->access$400(Lcom/lhzl/feedback/FeedBackSubmitView;)Landroid/widget/TextView;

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
