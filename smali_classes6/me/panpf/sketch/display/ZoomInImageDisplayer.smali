.class public Lme/panpf/sketch/display/ZoomInImageDisplayer;
.super Ljava/lang/Object;
.source "ZoomInImageDisplayer.java"

# interfaces
.implements Lme/panpf/sketch/display/ImageDisplayer;


# static fields
.field private static final DEFAULT_FROM:F = 0.5f

.field private static final KEY:Ljava/lang/String; = "ZoomInImageDisplayer"


# instance fields
.field private alwaysUse:Z

.field private duration:I

.field private fromX:F

.field private fromY:F

.field private interpolator:Landroid/view/animation/Interpolator;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 91
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/16 v4, 0x190

    const/4 v5, 0x0

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f000000    # 0.5f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 6

    .line 67
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/16 v4, 0x190

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(FFLandroid/view/animation/Interpolator;)V
    .locals 6

    const/16 v4, 0x190

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    .line 59
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(FFLandroid/view/animation/Interpolator;I)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    .line 51
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(FFLandroid/view/animation/Interpolator;IZ)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p4, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->duration:I

    .line 44
    iput p2, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromY:F

    .line 45
    iput p1, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromX:F

    .line 46
    iput-object p3, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->interpolator:Landroid/view/animation/Interpolator;

    .line 47
    iput-boolean p5, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->alwaysUse:Z

    return-void
.end method

.method public constructor <init>(FFLandroid/view/animation/Interpolator;Z)V
    .locals 6

    const/16 v4, 0x190

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v5, p4

    .line 55
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(FFZ)V
    .locals 6

    .line 63
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/16 v4, 0x190

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 6

    .line 83
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/4 v5, 0x0

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f000000    # 0.5f

    move-object v0, p0

    move v4, p1

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 6

    .line 79
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f000000    # 0.5f

    move-object v0, p0

    move v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(Landroid/view/animation/Interpolator;)V
    .locals 6

    const/16 v4, 0x190

    const/4 v5, 0x0

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f000000    # 0.5f

    move-object v0, p0

    move-object v3, p1

    .line 75
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(Landroid/view/animation/Interpolator;Z)V
    .locals 6

    const/high16 v2, 0x3f000000    # 0.5f

    const/16 v4, 0x190

    const/high16 v1, 0x3f000000    # 0.5f

    move-object v0, p0

    move-object v3, p1

    move v5, p2

    .line 71
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 6

    .line 87
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/16 v4, 0x190

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f000000    # 0.5f

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/display/ZoomInImageDisplayer;-><init>(FFLandroid/view/animation/Interpolator;IZ)V

    return-void
.end method


# virtual methods
.method public display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V
    .locals 10

    if-nez p2, :cond_0

    return-void

    .line 99
    :cond_0
    new-instance v9, Landroid/view/animation/ScaleAnimation;

    iget v1, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromX:F

    iget v3, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromY:F

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 100
    iget-object v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->interpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v9, v0}, Landroid/view/animation/ScaleAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 101
    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->duration:I

    int-to-long v0, v0

    invoke-virtual {v9, v0, v1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 102
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 103
    invoke-interface {p1, p2}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 104
    invoke-interface {p1, v9}, Lme/panpf/sketch/SketchView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public getDuration()I
    .locals 1

    .line 121
    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->duration:I

    return v0
.end method

.method public getFromX()F
    .locals 1

    .line 125
    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromX:F

    return v0
.end method

.method public getFromY()F
    .locals 1

    .line 129
    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromY:F

    return v0
.end method

.method public getInterpolator()Landroid/view/animation/Interpolator;
    .locals 1

    .line 133
    iget-object v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->interpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public isAlwaysUse()Z
    .locals 1

    .line 116
    iget-boolean v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->alwaysUse:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    .line 110
    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->duration:I

    .line 111
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromX:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->fromY:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget-object v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->interpolator:Landroid/view/animation/Interpolator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v5, v0

    iget-boolean v0, p0, Lme/panpf/sketch/display/ZoomInImageDisplayer;->alwaysUse:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v1, "ZoomInImageDisplayer"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 110
    const-string v1, "%s(duration=%d,fromX=%s,fromY=%s,interpolator=%s,alwaysUse=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
