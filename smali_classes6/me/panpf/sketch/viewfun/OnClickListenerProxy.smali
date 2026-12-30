.class Lme/panpf/sketch/viewfun/OnClickListenerProxy;
.super Ljava/lang/Object;
.source "OnClickListenerProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private viewWeakReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lme/panpf/sketch/viewfun/FunctionCallbackView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/OnClickListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public isClickable()Z
    .locals 4

    .line 51
    iget-object v0, p0, Lme/panpf/sketch/viewfun/OnClickListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 56
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v2

    iget-object v2, v2, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v2

    iget-object v2, v2, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 61
    :cond_1
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v2

    iget-object v2, v2, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v2

    iget-object v2, v2, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_2

    return v3

    .line 65
    :cond_2
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedClickListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_3

    move v1, v3

    :cond_3
    return v1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 32
    iget-object v0, p0, Lme/panpf/sketch/viewfun/OnClickListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-nez v0, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    iget-object v1, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    iget-object v1, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onClick(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 41
    :cond_1
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    iget-object v1, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    iget-object v1, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onClick(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 45
    :cond_2
    iget-object v1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedClickListener:Landroid/view/View$OnClickListener;

    if-eqz v1, :cond_3

    .line 46
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedClickListener:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_3
    return-void
.end method
