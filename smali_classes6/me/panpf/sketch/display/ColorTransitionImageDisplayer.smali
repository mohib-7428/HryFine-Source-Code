.class public Lme/panpf/sketch/display/ColorTransitionImageDisplayer;
.super Ljava/lang/Object;
.source "ColorTransitionImageDisplayer.java"

# interfaces
.implements Lme/panpf/sketch/display/ImageDisplayer;


# static fields
.field private static final KEY:Ljava/lang/String; = "ColorTransitionImageDisplayer"


# instance fields
.field private alwaysUse:Z

.field private color:I

.field private duration:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    const/16 v0, 0x190

    const/4 v1, 0x0

    .line 52
    invoke-direct {p0, p1, v0, v1}, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;-><init>(IIZ)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, p2, v0}, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;-><init>(IIZ)V

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->color:I

    .line 39
    iput p2, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->duration:I

    .line 40
    iput-boolean p3, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->alwaysUse:Z

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 1

    const/16 v0, 0x190

    .line 48
    invoke-direct {p0, p1, v0, p2}, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;-><init>(IIZ)V

    return-void
.end method


# virtual methods
.method public display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    .line 60
    :cond_0
    new-instance v0, Landroid/graphics/drawable/TransitionDrawable;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    iget v3, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->color:I

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p2, v1, v2

    invoke-direct {v0, v1}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 61
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 62
    invoke-interface {p1, v0}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 63
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/TransitionDrawable;->setCrossFadeEnabled(Z)V

    .line 64
    iget p1, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->duration:I

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    return-void
.end method

.method public getColor()I
    .locals 1

    .line 84
    iget v0, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->color:I

    return v0
.end method

.method public getDuration()I
    .locals 1

    .line 80
    iget v0, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->duration:I

    return v0
.end method

.method public isAlwaysUse()Z
    .locals 1

    .line 75
    iget-boolean v0, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->alwaysUse:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 70
    iget v0, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->duration:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->color:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v2, p0, Lme/panpf/sketch/display/ColorTransitionImageDisplayer;->alwaysUse:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ColorTransitionImageDisplayer"

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(duration=%d,color=%d,alwaysUse=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
