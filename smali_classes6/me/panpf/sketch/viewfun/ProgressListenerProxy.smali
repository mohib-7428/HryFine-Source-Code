.class Lme/panpf/sketch/viewfun/ProgressListenerProxy;
.super Ljava/lang/Object;
.source "ProgressListenerProxy.java"

# interfaces
.implements Lme/panpf/sketch/request/DownloadProgressListener;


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

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ProgressListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onUpdateDownloadProgress(II)V
    .locals 2

    .line 32
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ProgressListenerProxy;->viewWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-nez v0, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ViewFunctions;->onUpdateDownloadProgress(II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 39
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    .line 42
    :cond_1
    iget-object v1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    if-eqz v1, :cond_2

    .line 43
    iget-object v0, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    invoke-interface {v0, p1, p2}, Lme/panpf/sketch/request/DownloadProgressListener;->onUpdateDownloadProgress(II)V

    :cond_2
    return-void
.end method
