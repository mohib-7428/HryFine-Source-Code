.class final Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ScanBarView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/style1/ScanBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroid/widget/ImageView;",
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
        "Landroid/widget/ImageView;",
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Lcom/ailiwean/core/view/style1/ScanBarView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/style1/ScanBarView;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    iput-object p2, p0, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/widget/ImageView;
    .locals 4

    .line 29
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;->$context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 30
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    iget-object v2, p0, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-static {v2}, Lcom/ailiwean/core/view/style1/ScanBarView;->access$getBAR_HEIGHT$p(Lcom/ailiwean/core/view/style1/ScanBarView;)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 31
    sget v1, Lcom/google/android/cameraview/R$drawable;->ic_scan_bar:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;->invoke()Landroid/widget/ImageView;

    move-result-object v0

    return-object v0
.end method
