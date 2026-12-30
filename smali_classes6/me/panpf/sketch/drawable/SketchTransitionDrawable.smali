.class public Lme/panpf/sketch/drawable/SketchTransitionDrawable;
.super Landroid/graphics/drawable/TransitionDrawable;
.source "SketchTransitionDrawable.java"

# interfaces
.implements Lme/panpf/sketch/drawable/SketchDrawable;


# instance fields
.field private sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 2

    const/4 v0, 0x2

    .line 30
    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    invoke-direct {p0, v0}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 32
    instance-of p1, p2, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz p1, :cond_0

    .line 33
    check-cast p2, Lme/panpf/sketch/drawable/SketchDrawable;

    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    :cond_0
    return-void
.end method


# virtual methods
.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 74
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getBitmapConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getByteCount()I
    .locals 1

    .line 69
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getByteCount()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getExifOrientation()I
    .locals 1

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getExifOrientation()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 79
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getInfo()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getInfo()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getKey()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getMimeType()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getOriginHeight()I
    .locals 1

    .line 54
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginHeight()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getOriginWidth()I
    .locals 1

    .line 49
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchTransitionDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getUri()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
