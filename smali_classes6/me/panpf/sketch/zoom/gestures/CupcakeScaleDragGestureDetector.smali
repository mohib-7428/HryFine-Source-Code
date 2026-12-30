.class public Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;
.super Ljava/lang/Object;
.source "CupcakeScaleDragGestureDetector.java"

# interfaces
.implements Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;


# static fields
.field private static final NAME:Ljava/lang/String; = "CupcakeGestureDetector"


# instance fields
.field protected actionListener:Lme/panpf/sketch/zoom/gestures/ActionListener;

.field private mIsDragging:Z

.field protected mLastTouchX:F

.field protected mLastTouchY:F

.field protected mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

.field protected final mMinimumVelocity:F

.field protected final mTouchSlop:F

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 39
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mMinimumVelocity:F

    .line 40
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mTouchSlop:F

    return-void
.end method


# virtual methods
.method protected getActiveX(Landroid/view/MotionEvent;)F
    .locals 0

    .line 54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    return p1
.end method

.method protected getActiveY(Landroid/view/MotionEvent;)F
    .locals 0

    .line 58
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    return p1
.end method

.method public isDragging()Z
    .locals 1

    .line 68
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mIsDragging:Z

    return v0
.end method

.method public isScaling()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 73
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    const/4 v3, 0x0

    if-eq v0, v2, :cond_5

    const/4 v4, 0x2

    if-eq v0, v4, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    .line 117
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_1

    .line 118
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 119
    iput-object v3, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 122
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->actionListener:Lme/panpf/sketch/zoom/gestures/ActionListener;

    if-eqz v0, :cond_a

    .line 123
    invoke-interface {v0, p1}, Lme/panpf/sketch/zoom/gestures/ActionListener;->onActionCancel(Landroid/view/MotionEvent;)V

    goto/16 :goto_1

    .line 93
    :cond_2
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->getActiveX(Landroid/view/MotionEvent;)F

    move-result v0

    .line 94
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->getActiveY(Landroid/view/MotionEvent;)F

    move-result v3

    .line 95
    iget v4, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchX:F

    sub-float v4, v0, v4

    iget v5, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchY:F

    sub-float v5, v3, v5

    .line 97
    iget-boolean v6, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mIsDragging:Z

    if-nez v6, :cond_4

    mul-float v6, v4, v4

    mul-float v7, v5, v5

    add-float/2addr v6, v7

    float-to-double v6, v6

    .line 100
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    iget v8, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mTouchSlop:F

    float-to-double v8, v8

    cmpl-double v6, v6, v8

    if-ltz v6, :cond_3

    move v1, v2

    :cond_3
    iput-boolean v1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mIsDragging:Z

    .line 103
    :cond_4
    iget-boolean v1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mIsDragging:Z

    if-eqz v1, :cond_a

    .line 104
    iget-object v1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

    invoke-interface {v1, v4, v5}, Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;->onDrag(FF)V

    .line 105
    iput v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchX:F

    .line 106
    iput v3, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchY:F

    .line 108
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_a

    .line 109
    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    goto/16 :goto_1

    .line 129
    :cond_5
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mIsDragging:Z

    if-eqz v0, :cond_6

    .line 130
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_6

    .line 131
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->getActiveX(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchX:F

    .line 132
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->getActiveY(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchY:F

    .line 135
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 136
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 138
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    iget-object v1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 139
    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    .line 143
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v5, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mMinimumVelocity:F

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_6

    .line 144
    iget-object v4, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

    iget v5, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchX:F

    iget v6, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchY:F

    neg-float v0, v0

    neg-float v1, v1

    invoke-interface {v4, v5, v6, v0, v1}, Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;->onFling(FFFF)V

    .line 151
    :cond_6
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_7

    .line 152
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 153
    iput-object v3, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 156
    :cond_7
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->actionListener:Lme/panpf/sketch/zoom/gestures/ActionListener;

    if-eqz v0, :cond_a

    .line 157
    invoke-interface {v0, p1}, Lme/panpf/sketch/zoom/gestures/ActionListener;->onActionUp(Landroid/view/MotionEvent;)V

    goto :goto_1

    .line 75
    :cond_8
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_9

    .line 77
    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 79
    :cond_9
    const-string v0, "CupcakeGestureDetector"

    const-string v3, "Velocity tracker is null"

    invoke-static {v0, v3}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :goto_0
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->getActiveX(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchX:F

    .line 83
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->getActiveY(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mLastTouchY:F

    .line 84
    iput-boolean v1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mIsDragging:Z

    .line 86
    iget-object v0, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->actionListener:Lme/panpf/sketch/zoom/gestures/ActionListener;

    if-eqz v0, :cond_a

    .line 87
    invoke-interface {v0, p1}, Lme/panpf/sketch/zoom/gestures/ActionListener;->onActionDown(Landroid/view/MotionEvent;)V

    :cond_a
    :goto_1
    return v2
.end method

.method public setActionListener(Lme/panpf/sketch/zoom/gestures/ActionListener;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->actionListener:Lme/panpf/sketch/zoom/gestures/ActionListener;

    return-void
.end method

.method public setOnGestureListener(Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lme/panpf/sketch/zoom/gestures/CupcakeScaleDragGestureDetector;->mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

    return-void
.end method
