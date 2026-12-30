.class Lcom/lhzl/sportmodule/utils/CountDownUtils$1;
.super Ljava/lang/Object;
.source "CountDownUtils.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/sportmodule/utils/CountDownUtils;->startAnimation(Landroid/widget/TextView;Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$countView:Landroid/widget/TextView;

.field final synthetic val$state:Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$state:Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;

    iput-object p2, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$countView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onAnimationRepeat$0(Landroid/widget/TextView;)V
    .locals 1

    .line 66
    invoke-static {}, Lcom/lhzl/sportmodule/utils/CountDownUtils;->access$000()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Go"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {}, Lcom/lhzl/sportmodule/utils/CountDownUtils;->access$000()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2

    .line 56
    iget-object p1, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$countView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 57
    iget-object p1, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$countView:Landroid/widget/TextView;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 58
    iget-object p1, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$state:Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;

    invoke-interface {p1}, Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;->end()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 4

    .line 63
    invoke-static {}, Lcom/lhzl/sportmodule/utils/CountDownUtils;->access$006()I

    .line 65
    invoke-static {}, Lcom/lhzl/sportmodule/utils/CountDownUtils;->access$100()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$countView:Landroid/widget/TextView;

    new-instance v1, Lcom/lhzl/sportmodule/utils/CountDownUtils$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/lhzl/sportmodule/utils/CountDownUtils$1$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    const-wide/16 v2, 0x32

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 69
    iget-object p1, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$state:Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;

    invoke-interface {p1}, Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;->repeat()V

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    .line 50
    iget-object p1, p0, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;->val$state:Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;

    invoke-interface {p1}, Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;->start()V

    return-void
.end method
