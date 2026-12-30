.class final Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;
.super Ljava/lang/Object;
.source "ScanBarView.kt"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/style1/ScanBarView;->startAnim()V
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/animation/ValueAnimator;",
        "kotlin.jvm.PlatformType",
        "onAnimationUpdate"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $alpha_height:F

.field final synthetic this$0:Lcom/ailiwean/core/view/style1/ScanBarView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/style1/ScanBarView;F)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    iput p2, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->$alpha_height:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 58
    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 59
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-static {v0}, Lcom/ailiwean/core/view/style1/ScanBarView;->access$getBarView$p(Lcom/ailiwean/core/view/style1/ScanBarView;)Landroid/widget/ImageView;

    move-result-object v0

    iget v1, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->$alpha_height:F

    cmpg-float v2, p1, v1

    if-gtz v2, :cond_0

    div-float v1, p1, v1

    goto :goto_0

    .line 62
    :cond_0
    iget-object v1, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-virtual {v1}, Lcom/ailiwean/core/view/style1/ScanBarView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, p1

    iget v2, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->$alpha_height:F

    div-float/2addr v1, v2

    .line 59
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 64
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;->this$0:Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-static {v0}, Lcom/ailiwean/core/view/style1/ScanBarView;->access$getBarView$p(Lcom/ailiwean/core/view/style1/ScanBarView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTranslationY(F)V

    return-void

    .line 58
    :cond_1
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
