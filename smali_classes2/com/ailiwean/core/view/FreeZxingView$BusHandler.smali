.class public final Lcom/ailiwean/core/view/FreeZxingView$BusHandler;
.super Landroid/os/Handler;
.source "FreeZxingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ailiwean/core/view/FreeZxingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BusHandler"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFreeZxingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FreeZxingView.kt\ncom/ailiwean/core/view/FreeZxingView$BusHandler\n*L\n1#1,376:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0013\u001a\u00020\u0008J\u0012\u0010\u0015\u001a\u00020\u00142\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0016R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\"\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/ailiwean/core/view/FreeZxingView$BusHandler;",
        "Landroid/os/Handler;",
        "view",
        "Landroid/os/Handler$Callback;",
        "loop",
        "Landroid/os/Looper;",
        "(Landroid/os/Handler$Callback;Landroid/os/Looper;)V",
        "hasResult",
        "",
        "getHasResult",
        "()Z",
        "setHasResult",
        "(Z)V",
        "viewReference",
        "Ljava/lang/ref/WeakReference;",
        "getViewReference",
        "()Ljava/lang/ref/WeakReference;",
        "setViewReference",
        "(Ljava/lang/ref/WeakReference;)V",
        "enable",
        "",
        "handleMessage",
        "msg",
        "Landroid/os/Message;",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private hasResult:Z

.field private viewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/os/Handler$Callback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/os/Handler$Callback;Landroid/os/Looper;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loop"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 350
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 355
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->viewReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final enable(Z)V
    .locals 0

    .line 371
    iput-boolean p1, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->hasResult:Z

    return-void
.end method

.method public final getHasResult()Z
    .locals 1

    .line 351
    iget-boolean v0, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->hasResult:Z

    return v0
.end method

.method public final getViewReference()Ljava/lang/ref/WeakReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/os/Handler$Callback;",
            ">;"
        }
    .end annotation

    .line 352
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->viewReference:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 359
    iget-boolean v0, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->hasResult:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 362
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 363
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->enable(Z)V

    const/4 v0, 0x0

    .line 364
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 366
    :cond_1
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->viewReference:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler$Callback;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Landroid/os/Handler$Callback;->handleMessage(Landroid/os/Message;)Z

    :cond_2
    return-void
.end method

.method public final setHasResult(Z)V
    .locals 0

    .line 351
    iput-boolean p1, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->hasResult:Z

    return-void
.end method

.method public final setViewReference(Ljava/lang/ref/WeakReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/os/Handler$Callback;",
            ">;)V"
        }
    .end annotation

    .line 352
    iput-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->viewReference:Ljava/lang/ref/WeakReference;

    return-void
.end method
