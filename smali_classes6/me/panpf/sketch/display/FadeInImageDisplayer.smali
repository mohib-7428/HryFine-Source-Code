.class public Lme/panpf/sketch/display/FadeInImageDisplayer;
.super Ljava/lang/Object;
.source "FadeInImageDisplayer.java"

# interfaces
.implements Lme/panpf/sketch/display/ImageDisplayer;


# static fields
.field private static final KEY:Ljava/lang/String; = "FadeInImageDisplayer"


# instance fields
.field private alwaysUse:Z

.field private duration:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x190

    const/4 v1, 0x0

    .line 34
    invoke-direct {p0, v0, v1}, Lme/panpf/sketch/display/FadeInImageDisplayer;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Lme/panpf/sketch/display/FadeInImageDisplayer;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->duration:I

    .line 22
    iput-boolean p2, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->alwaysUse:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/16 v0, 0x190

    .line 30
    invoke-direct {p0, v0, p1}, Lme/panpf/sketch/display/FadeInImageDisplayer;-><init>(IZ)V

    return-void
.end method


# virtual methods
.method public display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 42
    :cond_0
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 43
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 44
    iget v1, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->duration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 45
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 46
    invoke-interface {p1, p2}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 47
    invoke-interface {p1, v0}, Lme/panpf/sketch/SketchView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public getDuration()I
    .locals 1

    .line 52
    iget v0, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->duration:I

    return v0
.end method

.method public isAlwaysUse()Z
    .locals 1

    .line 57
    iget-boolean v0, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->alwaysUse:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 63
    iget v0, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->duration:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lme/panpf/sketch/display/FadeInImageDisplayer;->alwaysUse:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "FadeInImageDisplayer"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(duration=%d,alwaysUse=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
