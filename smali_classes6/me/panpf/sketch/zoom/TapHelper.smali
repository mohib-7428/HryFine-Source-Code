.class Lme/panpf/sketch/zoom/TapHelper;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "TapHelper.java"


# instance fields
.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private tapGestureDetector:Landroid/view/GestureDetector;


# direct methods
.method constructor <init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 34
    iput-object p2, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 35
    new-instance p2, Landroid/view/GestureDetector;

    invoke-direct {p2, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lme/panpf/sketch/zoom/TapHelper;->tapGestureDetector:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 90
    iget-object v0, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getZoomScale()F

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v0

    .line 92
    iget-object v2, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getDoubleClickZoomScales()[F

    move-result-object v2

    .line 93
    array-length v3, v2

    const/4 v4, 0x1

    if-ge v3, v1, :cond_0

    return v4

    :cond_0
    const/4 v3, 0x0

    .line 96
    aget v3, v2, v3

    .line 97
    array-length v5, v2

    sub-int/2addr v5, v4

    :goto_0
    if-ltz v5, :cond_2

    .line 98
    aget v6, v2, v5

    .line 99
    invoke-static {v6, v1}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v7

    cmpg-float v7, v0, v7

    if-gez v7, :cond_1

    move v3, v6

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    .line 106
    :cond_2
    :goto_1
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v3, v1, p1, v4}, Lme/panpf/sketch/zoom/ImageZoomer;->zoom(FFFZ)Z
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v4
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    .line 70
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onLongPress(Landroid/view/MotionEvent;)V

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getOnViewLongPressListener()Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 75
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v1, v0, v2, p1}, Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;->onViewLongPress(Landroid/view/View;FF)V

    return-void

    .line 79
    :cond_0
    instance-of p1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-eqz p1, :cond_1

    .line 80
    move-object p1, v0

    check-cast p1, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    .line 81
    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getOnLongClickListener()Landroid/view/View$OnLongClickListener;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 82
    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->isLongClickable()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 83
    invoke-interface {v1, v0}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    :cond_1
    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 49
    iget-object v0, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    .line 50
    iget-object v1, p0, Lme/panpf/sketch/zoom/TapHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getOnViewTapListener()Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 52
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v1, v0, v3, p1}, Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;->onViewTap(Landroid/view/View;FF)V

    return v2

    .line 56
    :cond_0
    instance-of p1, v0, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    if-eqz p1, :cond_1

    .line 57
    move-object p1, v0

    check-cast p1, Lme/panpf/sketch/viewfun/FunctionCallbackView;

    .line 58
    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 59
    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->isClickable()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 60
    invoke-interface {v1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return v2

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 39
    iget-object v0, p0, Lme/panpf/sketch/zoom/TapHelper;->tapGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
