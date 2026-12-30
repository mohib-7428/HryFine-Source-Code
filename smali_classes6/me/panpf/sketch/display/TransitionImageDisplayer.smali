.class public Lme/panpf/sketch/display/TransitionImageDisplayer;
.super Ljava/lang/Object;
.source "TransitionImageDisplayer.java"

# interfaces
.implements Lme/panpf/sketch/display/ImageDisplayer;


# static fields
.field private static final KEY:Ljava/lang/String; = "TransitionImageDisplayer"


# instance fields
.field private alwaysUse:Z

.field private duration:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x190

    const/4 v1, 0x0

    .line 55
    invoke-direct {p0, v0, v1}, Lme/panpf/sketch/display/TransitionImageDisplayer;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, v0}, Lme/panpf/sketch/display/TransitionImageDisplayer;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->duration:I

    .line 43
    iput-boolean p2, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->alwaysUse:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/16 v0, 0x190

    .line 51
    invoke-direct {p0, v0, p1}, Lme/panpf/sketch/display/TransitionImageDisplayer;-><init>(IZ)V

    return-void
.end method


# virtual methods
.method public display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 63
    :cond_0
    instance-of v0, p2, Lme/panpf/sketch/drawable/SketchGifDrawable;

    if-eqz v0, :cond_1

    .line 64
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 65
    invoke-interface {p1, p2}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 67
    :cond_1
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getLastDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_2

    .line 69
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 72
    :cond_2
    instance-of v1, v0, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v1, :cond_3

    instance-of v1, v0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    if-nez v1, :cond_3

    instance-of v1, p2, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v1, :cond_3

    move-object v1, v0

    check-cast v1, Lme/panpf/sketch/drawable/SketchDrawable;

    .line 75
    invoke-interface {v1}, Lme/panpf/sketch/drawable/SketchDrawable;->getKey()Ljava/lang/String;

    move-result-object v1

    move-object v2, p2

    check-cast v2, Lme/panpf/sketch/drawable/SketchDrawable;

    invoke-interface {v2}, Lme/panpf/sketch/drawable/SketchDrawable;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 76
    invoke-interface {p1, p2}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 78
    :cond_3
    new-instance v1, Lme/panpf/sketch/drawable/SketchTransitionDrawable;

    invoke-direct {v1, v0, p2}, Lme/panpf/sketch/drawable/SketchTransitionDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 79
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 80
    invoke-interface {p1, v1}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    .line 81
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/TransitionDrawable;->setCrossFadeEnabled(Z)V

    .line 82
    iget p1, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->duration:I

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    :goto_0
    return-void
.end method

.method public getDuration()I
    .locals 1

    .line 96
    iget v0, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->duration:I

    return v0
.end method

.method public isAlwaysUse()Z
    .locals 1

    .line 89
    iget-boolean v0, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->alwaysUse:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 102
    iget v0, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->duration:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lme/panpf/sketch/display/TransitionImageDisplayer;->alwaysUse:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "TransitionImageDisplayer"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(duration=%d,alwaysUse=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
