.class Lme/panpf/sketch/zoom/ZoomRunner;
.super Ljava/lang/Object;
.source "ZoomRunner.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private final mFocalX:F

.field private final mFocalY:F

.field private final mStartTime:J

.field private final mZoomEnd:F

.field private final mZoomStart:F

.field private scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/ImageZoomer;Lme/panpf/sketch/zoom/ScaleDragHelper;FFFF)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lme/panpf/sketch/zoom/ZoomRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 35
    iput-object p2, p0, Lme/panpf/sketch/zoom/ZoomRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    .line 36
    iput p5, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mFocalX:F

    .line 37
    iput p6, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mFocalY:F

    .line 38
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mStartTime:J

    .line 39
    iput p3, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mZoomStart:F

    .line 40
    iput p4, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mZoomEnd:F

    return-void
.end method

.method private interpolate()F
    .locals 4

    .line 69
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mStartTime:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    iget-object v2, p0, Lme/panpf/sketch/zoom/ZoomRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getZoomDuration()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 70
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 71
    iget-object v1, p0, Lme/panpf/sketch/zoom/ZoomRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getZoomInterpolator()Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    return v0
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 45
    iget-object v0, p0, Lme/panpf/sketch/zoom/ZoomRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    const-string v1, "ImageZoomer"

    if-nez v0, :cond_0

    .line 46
    const-string v0, "not working. zoom run"

    invoke-static {v1, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 50
    :cond_0
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ZoomRunner;->interpolate()F

    move-result v0

    .line 51
    iget v2, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mZoomStart:F

    iget v3, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mZoomEnd:F

    sub-float/2addr v3, v2

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 52
    iget-object v3, p0, Lme/panpf/sketch/zoom/ZoomRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result v3

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 55
    :goto_0
    iget-object v3, p0, Lme/panpf/sketch/zoom/ZoomRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v3, v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->setZooming(Z)V

    .line 56
    iget-object v3, p0, Lme/panpf/sketch/zoom/ZoomRunner;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    iget v4, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mFocalX:F

    iget v5, p0, Lme/panpf/sketch/zoom/ZoomRunner;->mFocalY:F

    invoke-virtual {v3, v2, v4, v5}, Lme/panpf/sketch/zoom/ScaleDragHelper;->onScale(FFF)V

    if-eqz v0, :cond_2

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/zoom/ZoomRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0, p0}, Lme/panpf/sketch/util/SketchUtils;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_2
    const v0, 0x80002

    .line 62
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 63
    const-string v0, "finished. zoom run"

    invoke-static {v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

.method public zoom()V
    .locals 1

    .line 76
    iget-object v0, p0, Lme/panpf/sketch/zoom/ZoomRunner;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
