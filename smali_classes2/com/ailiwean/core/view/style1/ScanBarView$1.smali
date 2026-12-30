.class final Lcom/ailiwean/core/view/style1/ScanBarView$1;
.super Ljava/lang/Object;
.source "ScanBarView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/style1/ScanBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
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
.field final synthetic this$0:Lcom/ailiwean/core/view/style1/ScanBarView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/style1/ScanBarView;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/style1/ScanBarView$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-static {v0}, Lcom/ailiwean/core/view/style1/ScanBarView;->access$getBarView$p(Lcom/ailiwean/core/view/style1/ScanBarView;)Landroid/widget/ImageView;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/style1/ScanBarView;->addView(Landroid/view/View;)V

    .line 38
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-virtual {v0}, Lcom/ailiwean/core/view/style1/ScanBarView;->startAnim()V

    return-void
.end method
