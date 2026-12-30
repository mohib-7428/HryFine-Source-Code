.class final Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;
.super Ljava/lang/Object;
.source "FreeZxingView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/FreeZxingView;->onParseResult(Lcom/ailiwean/core/zxing/core/Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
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
.field final synthetic $result:Lcom/ailiwean/core/zxing/core/Result;

.field final synthetic this$0:Lcom/ailiwean/core/view/FreeZxingView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/FreeZxingView;Lcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    iput-object p2, p0, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;->$result:Lcom/ailiwean/core/zxing/core/Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 313
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    iget-object v1, p0, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;->$result:Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView;->resultBackFile(Lcom/ailiwean/core/zxing/core/Result;)V

    .line 314
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    invoke-static {v0}, Lcom/ailiwean/core/view/FreeZxingView;->access$scanSucHelper(Lcom/ailiwean/core/view/FreeZxingView;)V

    return-void
.end method
