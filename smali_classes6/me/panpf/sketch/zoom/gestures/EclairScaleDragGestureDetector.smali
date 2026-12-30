.class public Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;
.super Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;
.source "EclairScaleDragGestureDetector.java"


# static fields
.field private static final INVALID_POINTER_ID:I = -0x1


# instance fields
.field private mActivePointerId:I

.field private mActivePointerIndex:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 29
    iput p1, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerId:I

    const/4 p1, 0x0

    .line 30
    iput p1, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerIndex:I

    return-void
.end method


# virtual methods
.method protected getActiveX(Landroid/view/MotionEvent;)F
    .locals 1

    .line 39
    :try_start_0
    iget v0, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerIndex:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 41
    :catch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    return p1
.end method

.method protected getActiveY(Landroid/view/MotionEvent;)F
    .locals 1

    .line 48
    :try_start_0
    iget v0, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerIndex:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 50
    :catch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 56
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v3, :cond_2

    const/4 v4, 0x3

    if-eq v0, v4, :cond_2

    const/4 v4, 0x6

    if-eq v0, v4, :cond_0

    goto :goto_1

    .line 69
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getPointerIndex(I)I

    move-result v0

    .line 70
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    .line 71
    iget v5, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerId:I

    if-ne v4, v5, :cond_4

    if-nez v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v2

    .line 75
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    iput v4, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerId:I

    .line 76
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    iput v4, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mLastTouchX:F

    .line 77
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mLastTouchY:F

    goto :goto_1

    .line 63
    :cond_2
    iput v1, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerId:I

    goto :goto_1

    .line 59
    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerId:I

    .line 82
    :cond_4
    :goto_1
    iget v0, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerId:I

    if-eq v0, v1, :cond_5

    move v2, v0

    .line 83
    :cond_5
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/EclairScaleDragGestureDetector;->mActivePointerIndex:I

    .line 86
    :try_start_0
    invoke-super {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return v3
.end method
