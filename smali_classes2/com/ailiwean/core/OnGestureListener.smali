.class public abstract Lcom/ailiwean/core/OnGestureListener;
.super Ljava/lang/Object;
.source "OnGestureListener.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field distance:F

.field first:Landroid/graphics/PointF;

.field private lastClickTime:J

.field mContext:Landroid/content/Context;

.field sencond:Landroid/graphics/PointF;

.field total:F

.field private final totalTime:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1f4

    .line 20
    iput v0, p0, Lcom/ailiwean/core/OnGestureListener;->totalTime:I

    const-wide/16 v0, 0x0

    .line 22
    iput-wide v0, p0, Lcom/ailiwean/core/OnGestureListener;->lastClickTime:J

    .line 28
    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/ailiwean/core/OnGestureListener;->first:Landroid/graphics/PointF;

    .line 31
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/ailiwean/core/OnGestureListener;->sencond:Landroid/graphics/PointF;

    .line 34
    iput v1, p0, Lcom/ailiwean/core/OnGestureListener;->distance:F

    .line 37
    iput v1, p0, Lcom/ailiwean/core/OnGestureListener;->total:F

    .line 40
    iput-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getDistance(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .locals 4

    .line 109
    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget v1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget p2, p2, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    add-double/2addr v0, p1

    double-to-int p1, v0

    int-to-double p1, p1

    .line 111
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method


# virtual methods
.method public abstract onDoubleClick()V
.end method

.method public abstract onStepEnd()V
.end method

.method public abstract onStepFingerChange(FF)V
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 59
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 60
    iput v0, p0, Lcom/ailiwean/core/OnGestureListener;->distance:F

    .line 61
    iput v0, p0, Lcom/ailiwean/core/OnGestureListener;->total:F

    .line 67
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-le p1, v1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_2

    .line 69
    iget-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->first:Landroid/graphics/PointF;

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    iput v3, p1, Landroid/graphics/PointF;->x:F

    .line 70
    iget-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->first:Landroid/graphics/PointF;

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    iput v2, p1, Landroid/graphics/PointF;->y:F

    .line 71
    iget-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->sencond:Landroid/graphics/PointF;

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, p1, Landroid/graphics/PointF;->x:F

    .line 72
    iget-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->sencond:Landroid/graphics/PointF;

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p2

    iput p2, p1, Landroid/graphics/PointF;->y:F

    .line 74
    iget p1, p0, Lcom/ailiwean/core/OnGestureListener;->distance:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_1

    .line 75
    iget-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->first:Landroid/graphics/PointF;

    iget-object p2, p0, Lcom/ailiwean/core/OnGestureListener;->sencond:Landroid/graphics/PointF;

    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/OnGestureListener;->getDistance(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result p1

    iget p2, p0, Lcom/ailiwean/core/OnGestureListener;->distance:F

    sub-float/2addr p1, p2

    float-to-int p1, p1

    .line 76
    iget p2, p0, Lcom/ailiwean/core/OnGestureListener;->total:F

    int-to-float p1, p1

    add-float/2addr p2, p1

    iput p2, p0, Lcom/ailiwean/core/OnGestureListener;->total:F

    .line 77
    invoke-virtual {p0, p2, p1}, Lcom/ailiwean/core/OnGestureListener;->onStepFingerChange(FF)V

    .line 79
    :cond_1
    iget-object p1, p0, Lcom/ailiwean/core/OnGestureListener;->first:Landroid/graphics/PointF;

    iget-object p2, p0, Lcom/ailiwean/core/OnGestureListener;->sencond:Landroid/graphics/PointF;

    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/OnGestureListener;->getDistance(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result p1

    iput p1, p0, Lcom/ailiwean/core/OnGestureListener;->distance:F

    return v1

    .line 84
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x6

    if-ne p1, v2, :cond_3

    .line 85
    iput v0, p0, Lcom/ailiwean/core/OnGestureListener;->distance:F

    .line 88
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_4

    .line 89
    invoke-virtual {p0}, Lcom/ailiwean/core/OnGestureListener;->onStepEnd()V

    .line 95
    :cond_4
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_6

    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v2, p0, Lcom/ailiwean/core/OnGestureListener;->lastClickTime:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x1f4

    cmp-long p1, p1, v2

    if-gez p1, :cond_5

    .line 97
    invoke-virtual {p0}, Lcom/ailiwean/core/OnGestureListener;->onDoubleClick()V

    const-wide/16 p1, 0x0

    .line 98
    iput-wide p1, p0, Lcom/ailiwean/core/OnGestureListener;->lastClickTime:J

    goto :goto_0

    .line 100
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ailiwean/core/OnGestureListener;->lastClickTime:J

    :cond_6
    :goto_0
    return v1
.end method
