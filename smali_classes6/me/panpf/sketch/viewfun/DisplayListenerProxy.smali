.class Lme/panpf/sketch/viewfun/DisplayListenerProxy;
.super Ljava/lang/Object;
.source "DisplayListenerProxy.java"

# interfaces
.implements Lme/panpf/sketch/request/DisplayListener;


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

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/DisplayListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onCanceled(Lme/panpf/sketch/request/CancelCause;)V
    .locals 2

    .line 90
    iget-object v0, p0, Lme/panpf/sketch/viewfun/DisplayListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-nez v0, :cond_0

    return-void

    .line 95
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 97
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    .line 100
    :cond_1
    iget-object v1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v1, :cond_2

    .line 101
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    invoke-interface {v0, p1}, Lme/panpf/sketch/request/DisplayListener;->onCanceled(Lme/panpf/sketch/request/CancelCause;)V

    :cond_2
    return-void
.end method

.method public onCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/viewfun/DisplayListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 63
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    .line 66
    :cond_1
    iget-object v1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v1, :cond_2

    .line 67
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    invoke-interface {v0, p1, p2, p3}, Lme/panpf/sketch/request/DisplayListener;->onCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    :cond_2
    return-void
.end method

.method public onError(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 2

    .line 73
    iget-object v0, p0, Lme/panpf/sketch/viewfun/DisplayListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-nez v0, :cond_0

    return-void

    .line 78
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 80
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    .line 83
    :cond_1
    iget-object v1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v1, :cond_2

    .line 84
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    invoke-interface {v0, p1}, Lme/panpf/sketch/request/DisplayListener;->onError(Lme/panpf/sketch/request/ErrorCause;)V

    :cond_2
    return-void
.end method

.method public onStarted()V
    .locals 2

    .line 39
    iget-object v0, p0, Lme/panpf/sketch/viewfun/DisplayListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-nez v0, :cond_0

    return-void

    .line 44
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDisplayStarted()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    .line 49
    :cond_1
    iget-object v1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v1, :cond_2

    .line 50
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    invoke-interface {v0}, Lme/panpf/sketch/request/DisplayListener;->onStarted()V

    :cond_2
    return-void
.end method
