.class final Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;
.super Ljava/util/TimerTask;
.source "SmoothScrollTimerTask.java"


# instance fields
.field final loopView:Lcom/bigkoo/pickerview/lib/WheelView;

.field offset:I

.field realOffset:I

.field realTotalOffset:I


# direct methods
.method constructor <init>(Lcom/bigkoo/pickerview/lib/WheelView;I)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    .line 17
    iput p2, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->offset:I

    const p1, 0x7fffffff

    .line 18
    iput p1, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realTotalOffset:I

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 24
    iget v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realTotalOffset:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 25
    iget v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->offset:I

    iput v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realTotalOffset:I

    .line 28
    :cond_0
    iget v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realTotalOffset:I

    int-to-float v1, v0

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    const/4 v2, 0x1

    if-nez v1, :cond_2

    if-gez v0, :cond_1

    const/4 v1, -0x1

    .line 32
    iput v1, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    goto :goto_0

    .line 34
    :cond_1
    iput v2, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    .line 38
    :cond_2
    :goto_0
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0xbb8

    if-gt v0, v2, :cond_3

    .line 39
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/lib/WheelView;->cancelFuture()V

    .line 40
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget-object v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 42
    :cond_3
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v3, v0, Lcom/bigkoo/pickerview/lib/WheelView;->totalScrollY:F

    iget v4, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v0, Lcom/bigkoo/pickerview/lib/WheelView;->totalScrollY:F

    .line 45
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget-boolean v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->isLoop:Z

    if-nez v0, :cond_5

    .line 46
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->itemHeight:F

    .line 47
    iget-object v3, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v3, v3, Lcom/bigkoo/pickerview/lib/WheelView;->initPosition:I

    neg-int v3, v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    .line 48
    iget-object v4, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    invoke-virtual {v4}, Lcom/bigkoo/pickerview/lib/WheelView;->getItemsCount()I

    move-result v4

    sub-int/2addr v4, v2

    iget-object v2, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v2, v2, Lcom/bigkoo/pickerview/lib/WheelView;->initPosition:I

    sub-int/2addr v4, v2

    int-to-float v2, v4

    mul-float/2addr v2, v0

    .line 49
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->totalScrollY:F

    cmpg-float v0, v0, v3

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->totalScrollY:F

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_5

    .line 50
    :cond_4
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget v2, v0, Lcom/bigkoo/pickerview/lib/WheelView;->totalScrollY:F

    iget v3, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Lcom/bigkoo/pickerview/lib/WheelView;->totalScrollY:F

    .line 51
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/lib/WheelView;->cancelFuture()V

    .line 52
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget-object v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 56
    :cond_5
    iget-object v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->loopView:Lcom/bigkoo/pickerview/lib/WheelView;

    iget-object v0, v0, Lcom/bigkoo/pickerview/lib/WheelView;->handler:Landroid/os/Handler;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 57
    iget v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realTotalOffset:I

    iget v1, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realOffset:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/bigkoo/pickerview/lib/SmoothScrollTimerTask;->realTotalOffset:I

    :goto_1
    return-void
.end method
