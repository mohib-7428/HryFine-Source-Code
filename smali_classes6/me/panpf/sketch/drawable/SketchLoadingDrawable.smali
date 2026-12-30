.class public Lme/panpf/sketch/drawable/SketchLoadingDrawable;
.super Lme/panpf/sketch/util/DrawableWrapper;
.source "SketchLoadingDrawable.java"

# interfaces
.implements Lme/panpf/sketch/drawable/SketchRefDrawable;


# instance fields
.field private refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

.field private sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

.field private weakReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lme/panpf/sketch/request/DisplayRequest;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/DisplayRequest;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/DrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V

    .line 40
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->weakReference:Ljava/lang/ref/WeakReference;

    .line 42
    instance-of p2, p1, Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz p2, :cond_0

    .line 43
    move-object p2, p1

    check-cast p2, Lme/panpf/sketch/drawable/SketchRefDrawable;

    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    .line 45
    :cond_0
    instance-of p2, p1, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz p2, :cond_1

    .line 46
    check-cast p1, Lme/panpf/sketch/drawable/SketchDrawable;

    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    :cond_1
    return-void
.end method


# virtual methods
.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 110
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 105
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 100
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 115
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 120
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 75
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 95
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 90
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 85
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getRequest()Lme/panpf/sketch/request/DisplayRequest;
    .locals 1

    .line 51
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->weakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/request/DisplayRequest;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getUri()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public isRecycled()Z
    .locals 1

    .line 70
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchRefDrawable;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setIsDisplayed(Ljava/lang/String;Z)V
    .locals 1

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_0

    .line 57
    invoke-interface {v0, p1, p2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsDisplayed(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public setIsWaitingUse(Ljava/lang/String;Z)V
    .locals 1

    .line 63
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0, p1, p2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsWaitingUse(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method
