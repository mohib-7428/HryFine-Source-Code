.class Lme/panpf/sketch/zoom/LocationRunner;
.super Ljava/lang/Object;
.source "LocationRunner.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private currentX:I

.field private currentY:I

.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

.field private scroller:Landroid/widget/Scroller;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/ImageZoomer;Lme/panpf/sketch/zoom/ScaleDragHelper;)V
    .locals 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    .line 39
    iput-object p1, p0, Lme/panpf/sketch/zoom/LocationRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 40
    iput-object p2, p0, Lme/panpf/sketch/zoom/LocationRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    return-void
.end method


# virtual methods
.method cancel()V
    .locals 2

    .line 97
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 98
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method isRunning()Z
    .locals 1

    .line 93
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method location(IIII)V
    .locals 6

    .line 47
    iput p1, p0, Lme/panpf/sketch/zoom/LocationRunner;->currentX:I

    .line 48
    iput p2, p0, Lme/panpf/sketch/zoom/LocationRunner;->currentY:I

    .line 50
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    sub-int v3, p3, p1

    sub-int v4, p4, p2

    const/16 v5, 0x12c

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 52
    iget-object p1, p0, Lme/panpf/sketch/zoom/LocationRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object p1

    .line 53
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 54
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 5

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    const v1, 0x80002

    const-string v2, "ImageZoomer"

    if-eqz v0, :cond_1

    .line 61
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    const-string v0, "finished. location run"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    .line 67
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_2

    .line 68
    const-string v0, "not working. location run"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    return-void

    .line 73
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-nez v0, :cond_4

    .line 74
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 75
    const-string v0, "scroll finished. location run"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void

    .line 80
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    .line 81
    iget-object v1, p0, Lme/panpf/sketch/zoom/LocationRunner;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    .line 82
    iget v2, p0, Lme/panpf/sketch/zoom/LocationRunner;->currentX:I

    sub-int/2addr v2, v0

    int-to-float v2, v2

    .line 83
    iget v3, p0, Lme/panpf/sketch/zoom/LocationRunner;->currentY:I

    sub-int/2addr v3, v1

    int-to-float v3, v3

    .line 84
    iget-object v4, p0, Lme/panpf/sketch/zoom/LocationRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v4, v2, v3}, Lme/panpf/sketch/zoom/ScaleDragHelper;->translateBy(FF)V

    .line 85
    iput v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->currentX:I

    .line 86
    iput v1, p0, Lme/panpf/sketch/zoom/LocationRunner;->currentY:I

    .line 89
    iget-object v0, p0, Lme/panpf/sketch/zoom/LocationRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0, p0}, Lme/panpf/sketch/util/SketchUtils;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method
