.class final Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;
.super Ljava/lang/Object;
.source "FreeZxingView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/FreeZxingView;->handleMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFreeZxingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FreeZxingView.kt\ncom/ailiwean/core/view/FreeZxingView$handleMessage$1\n*L\n1#1,376:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $message:Landroid/os/Message;

.field final synthetic this$0:Lcom/ailiwean/core/view/FreeZxingView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/FreeZxingView;Landroid/os/Message;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    iput-object p2, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->$message:Landroid/os/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->$message:Landroid/os/Message;

    iget v0, v0, Landroid/os/Message;->what:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    iget-object v1, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->$message:Landroid/os/Message;

    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView;->setZoom(F)V

    goto :goto_0

    .line 103
    :cond_1
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->$message:Landroid/os/Message;

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    invoke-static {v0}, Lcom/ailiwean/core/view/FreeZxingView;->access$getLightView$p(Lcom/ailiwean/core/view/FreeZxingView;)Lcom/ailiwean/core/view/ScanLightViewCallBack;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanLightViewCallBack;->lightDark()V

    goto :goto_0

    .line 104
    :cond_2
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    invoke-static {v0}, Lcom/ailiwean/core/view/FreeZxingView;->access$getLightView$p(Lcom/ailiwean/core/view/FreeZxingView;)Lcom/ailiwean/core/view/ScanLightViewCallBack;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanLightViewCallBack;->lightBrighter()V

    goto :goto_0

    .line 95
    :cond_3
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    invoke-static {v0}, Lcom/ailiwean/core/view/FreeZxingView;->access$scanSucHelper(Lcom/ailiwean/core/view/FreeZxingView;)V

    .line 96
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->$message:Landroid/os/Message;

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ailiwean/core/Result;

    if-eqz v0, :cond_5

    .line 97
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    iget-object v1, p0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;->$message:Landroid/os/Message;

    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_4

    check-cast v1, Lcom/ailiwean/core/Result;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView;->showQRLoc(Lcom/ailiwean/core/Result;)V

    goto :goto_0

    :cond_4
    new-instance v0, Lkotlin/TypeCastException;

    const-string v1, "null cannot be cast to non-null type com.ailiwean.core.Result"

    invoke-direct {v0, v1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_0
    return-void
.end method
