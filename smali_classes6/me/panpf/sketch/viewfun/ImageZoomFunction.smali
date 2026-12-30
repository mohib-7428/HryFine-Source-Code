.class public Lme/panpf/sketch/viewfun/ImageZoomFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ImageZoomFunction.java"


# instance fields
.field private zoomer:Lme/panpf/sketch/zoom/ImageZoomer;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionPropertyView;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 35
    new-instance v0, Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-direct {v0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;-><init>(Landroid/widget/ImageView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    return-void
.end method


# virtual methods
.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 77
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    return-object v0
.end method

.method public getZoomer()Lme/panpf/sketch/zoom/ImageZoomer;
    .locals 1

    .line 86
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    return-object v0
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 40
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    const-string v1, "onAttachedToWindow"

    invoke-virtual {v0, v1}, Lme/panpf/sketch/zoom/ImageZoomer;->reset(Ljava/lang/String;)Z

    return-void
.end method

.method public onDetachedFromWindow()Z
    .locals 1

    .line 67
    const-string v0, "onDetachedFromWindow"

    invoke-virtual {p0, v0}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->recycle(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 45
    invoke-super {p0, p1}, Lme/panpf/sketch/viewfun/ViewFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 46
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z
    .locals 0

    .line 56
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    const-string p2, "onDrawableChanged"

    invoke-virtual {p1, p2}, Lme/panpf/sketch/zoom/ImageZoomer;->reset(Ljava/lang/String;)Z

    const/4 p1, 0x0

    return p1
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    .line 62
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    const-string p2, "onSizeChanged"

    invoke-virtual {p1, p2}, Lme/panpf/sketch/zoom/ImageZoomer;->reset(Ljava/lang/String;)Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 51
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method recycle(Ljava/lang/String;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->recycle(Ljava/lang/String;)V

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ImageZoomFunction;->zoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method
