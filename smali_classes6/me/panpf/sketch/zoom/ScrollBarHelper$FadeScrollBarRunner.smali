.class Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;
.super Ljava/lang/Object;
.source "ScrollBarHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/ScrollBarHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FadeScrollBarRunner"
.end annotation


# instance fields
.field private scroller:Landroid/widget/Scroller;

.field final synthetic this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/ScrollBarHelper;Landroid/content/Context;)V
    .locals 1

    .line 151
    iput-object p1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    new-instance p1, Landroid/widget/Scroller;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-direct {p1, p2, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->scroller:Landroid/widget/Scroller;

    const/4 p2, 0x1

    .line 153
    invoke-virtual {p1, p2}, Landroid/widget/Scroller;->forceFinished(Z)V

    return-void
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 166
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    return-void
.end method

.method isRunning()Z
    .locals 1

    .line 162
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public run()V
    .locals 3

    .line 171
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$400(Lme/panpf/sketch/zoom/ScrollBarHelper;)Landroid/graphics/Paint;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrX()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 173
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$500(Lme/panpf/sketch/zoom/ScrollBarHelper;)V

    .line 174
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$300(Lme/panpf/sketch/zoom/ScrollBarHelper;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 6

    .line 157
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->scroller:Landroid/widget/Scroller;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v1}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$200(Lme/panpf/sketch/zoom/ScrollBarHelper;)I

    move-result v1

    iget-object v2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v2}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$200(Lme/panpf/sketch/zoom/ScrollBarHelper;)I

    move-result v2

    neg-int v3, v2

    const/4 v4, 0x0

    const/16 v5, 0x12c

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 158
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$300(Lme/panpf/sketch/zoom/ScrollBarHelper;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
