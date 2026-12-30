.class final Lcom/ailiwean/core/view/FreeZxingView$busHandle$2;
.super Lkotlin/jvm/internal/Lambda;
.source "FreeZxingView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/FreeZxingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/ailiwean/core/view/FreeZxingView$BusHandler;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lcom/ailiwean/core/view/FreeZxingView$BusHandler;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ailiwean/core/view/FreeZxingView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/FreeZxingView;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView$busHandle$2;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;
    .locals 4

    .line 72
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "BusHandle"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 74
    new-instance v1, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    iget-object v2, p0, Lcom/ailiwean/core/view/FreeZxingView$busHandle$2;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    check-cast v2, Landroid/os/Handler$Callback;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    const-string v3, "thread.looper"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;-><init>(Landroid/os/Handler$Callback;Landroid/os/Looper;)V

    return-object v1
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView$busHandle$2;->invoke()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    return-object v0
.end method
