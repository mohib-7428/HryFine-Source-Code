.class Lme/panpf/sketch/zoom/FlingRunner;
.super Ljava/lang/Object;
.source "FlingRunner.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private currentX:I

.field private currentY:I

.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

.field private scroller:Lme/panpf/sketch/zoom/ScrollerProxy;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/ImageZoomer;Lme/panpf/sketch/zoom/ScaleDragHelper;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/zoom/ScrollerProxy;->getScroller(Landroid/content/Context;)Lme/panpf/sketch/zoom/ScrollerProxy;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    .line 35
    iput-object p1, p0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 36
    iput-object p2, p0, Lme/panpf/sketch/zoom/FlingRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    return-void
.end method


# virtual methods
.method public cancelFling()V
    .locals 2

    const v0, 0x80002

    .line 124
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    const-string v0, "ImageZoomer"

    const-string v1, "cancel fling"

    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 129
    invoke-virtual {v0, v1}, Lme/panpf/sketch/zoom/ScrollerProxy;->forceFinished(Z)V

    .line 131
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 133
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method fling(II)V
    .locals 21

    move-object/from16 v0, p0

    .line 40
    iget-object v1, v0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v1

    const-string v2, "ImageZoomer"

    if-nez v1, :cond_0

    .line 41
    const-string v1, "not working. fling"

    invoke-static {v2, v1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 45
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 46
    iget-object v3, v0, Lme/panpf/sketch/zoom/FlingRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v3, v1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawRect(Landroid/graphics/RectF;)V

    .line 47
    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 51
    :cond_1
    iget-object v3, v0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v3

    .line 52
    invoke-virtual {v3}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v4

    .line 53
    invoke-virtual {v3}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v3

    .line 55
    iget v5, v1, Landroid/graphics/RectF;->left:F

    neg-float v5, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v7

    int-to-float v4, v4

    .line 57
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v5

    cmpg-float v5, v4, v5

    const/4 v6, 0x0

    if-gez v5, :cond_2

    .line 59
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v5

    sub-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    move v12, v4

    move v11, v6

    goto :goto_0

    :cond_2
    move v11, v7

    move v12, v11

    .line 64
    :goto_0
    iget v4, v1, Landroid/graphics/RectF;->top:F

    neg-float v4, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-float v3, v3

    .line 65
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v4, v3, v4

    if-gez v4, :cond_3

    .line 67
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move v14, v1

    move v13, v6

    goto :goto_1

    :cond_3
    move v13, v8

    move v14, v13

    :goto_1
    const v1, 0x80002

    .line 72
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 74
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    filled-new-array/range {v15 .. v20}, [Ljava/lang/Object;

    move-result-object v1

    .line 73
    const-string v3, "fling. start=%dx %d, min=%dx%d, max=%dx%d"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_4
    if-ne v7, v12, :cond_5

    if-eq v8, v14, :cond_6

    .line 79
    :cond_5
    iput v7, v0, Lme/panpf/sketch/zoom/FlingRunner;->currentX:I

    .line 80
    iput v8, v0, Lme/panpf/sketch/zoom/FlingRunner;->currentY:I

    .line 81
    iget-object v6, v0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    const/4 v15, 0x0

    const/16 v16, 0x0

    move/from16 v9, p1

    move/from16 v10, p2

    invoke-virtual/range {v6 .. v16}, Lme/panpf/sketch/zoom/ScrollerProxy;->fling(IIIIIIIIII)V

    .line 85
    :cond_6
    iget-object v1, v0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v1

    .line 86
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 87
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 5

    .line 93
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollerProxy;->isFinished()Z

    move-result v0

    const v1, 0x80002

    const-string v2, "ImageZoomer"

    if-eqz v0, :cond_1

    .line 94
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    const-string v0, "finished. fling run"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    .line 100
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_2

    .line 101
    const-string v0, "not working. fling run"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 105
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollerProxy;->computeScrollOffset()Z

    move-result v0

    if-nez v0, :cond_4

    .line 106
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 107
    const-string v0, "scroll finished. fling run"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void

    .line 112
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollerProxy;->getCurrX()I

    move-result v0

    .line 113
    iget-object v1, p0, Lme/panpf/sketch/zoom/FlingRunner;->scroller:Lme/panpf/sketch/zoom/ScrollerProxy;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ScrollerProxy;->getCurrY()I

    move-result v1

    .line 114
    iget-object v2, p0, Lme/panpf/sketch/zoom/FlingRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    iget v3, p0, Lme/panpf/sketch/zoom/FlingRunner;->currentX:I

    sub-int/2addr v3, v0

    int-to-float v3, v3

    iget v4, p0, Lme/panpf/sketch/zoom/FlingRunner;->currentY:I

    sub-int/2addr v4, v1

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Lme/panpf/sketch/zoom/ScaleDragHelper;->translateBy(FF)V

    .line 115
    iput v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->currentX:I

    .line 116
    iput v1, p0, Lme/panpf/sketch/zoom/FlingRunner;->currentY:I

    .line 119
    iget-object v0, p0, Lme/panpf/sketch/zoom/FlingRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0, p0}, Lme/panpf/sketch/util/SketchUtils;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method
