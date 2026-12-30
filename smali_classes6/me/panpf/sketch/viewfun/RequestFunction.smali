.class public Lme/panpf/sketch/viewfun/RequestFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "RequestFunction.java"


# instance fields
.field private displayCache:Lme/panpf/sketch/request/DisplayCache;

.field private displayOptions:Lme/panpf/sketch/request/DisplayOptions;

.field private newDrawableFromSketch:Z

.field private oldDrawableFromSketch:Z

.field private sketchView:Lme/panpf/sketch/SketchView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/SketchView;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 41
    new-instance v0, Lme/panpf/sketch/request/DisplayOptions;

    invoke-direct {v0}, Lme/panpf/sketch/request/DisplayOptions;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    .line 48
    iput-object p1, p0, Lme/panpf/sketch/viewfun/RequestFunction;->sketchView:Lme/panpf/sketch/SketchView;

    return-void
.end method

.method private static notifyDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 66
    :cond_0
    instance-of v1, p1, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v1, :cond_1

    .line 67
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    .line 68
    invoke-virtual {p1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v1

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_5

    .line 69
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-static {p0, v3, p2}, Lme/panpf/sketch/viewfun/RequestFunction;->notifyDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)Z

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-nez p2, :cond_2

    .line 72
    instance-of v0, p1, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    if-eqz v0, :cond_2

    .line 73
    move-object v0, p1

    check-cast v0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    .line 74
    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->getRequest()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 75
    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayRequest;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2

    .line 76
    sget-object v1, Lme/panpf/sketch/request/CancelCause;->BE_REPLACED_ON_SET_DRAWABLE:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayRequest;->cancel(Lme/panpf/sketch/request/CancelCause;)Z

    .line 80
    :cond_2
    instance-of v0, p1, Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_3

    .line 81
    move-object v0, p1

    check-cast v0, Lme/panpf/sketch/drawable/SketchRefDrawable;

    invoke-interface {v0, p0, p2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsDisplayed(Ljava/lang/String;Z)V

    goto :goto_1

    .line 82
    :cond_3
    instance-of p0, p1, Lme/panpf/sketch/drawable/SketchGifDrawable;

    if-eqz p0, :cond_4

    if-nez p2, :cond_4

    .line 84
    move-object p0, p1

    check-cast p0, Lme/panpf/sketch/drawable/SketchGifDrawable;

    invoke-interface {p0}, Lme/panpf/sketch/drawable/SketchGifDrawable;->recycle()V

    .line 88
    :cond_4
    :goto_1
    instance-of v2, p1, Lme/panpf/sketch/drawable/SketchDrawable;

    :cond_5
    return v2
.end method


# virtual methods
.method public getDisplayCache()Lme/panpf/sketch/request/DisplayCache;
    .locals 1

    .line 122
    iget-object v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->displayCache:Lme/panpf/sketch/request/DisplayCache;

    return-object v0
.end method

.method public getDisplayOptions()Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 140
    iget-object v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    return-object v0
.end method

.method public isNewDrawableFromSketch()Z
    .locals 1

    .line 136
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->newDrawableFromSketch:Z

    return v0
.end method

.method public isOldDrawableFromSketch()Z
    .locals 1

    .line 131
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->oldDrawableFromSketch:Z

    return v0
.end method

.method public onDetachedFromWindow()Z
    .locals 3

    .line 97
    iget-object v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->findDisplayRequest(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayRequest;->isFinished()Z

    move-result v1

    if-nez v1, :cond_0

    .line 99
    sget-object v1, Lme/panpf/sketch/request/CancelCause;->ON_DETACHED_FROM_WINDOW:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayRequest;->cancel(Lme/panpf/sketch/request/CancelCause;)Z

    .line 103
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/RequestFunction;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0}, Lme/panpf/sketch/SketchView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 104
    const-string v2, "onDetachedFromWindow"

    invoke-static {v2, v0, v1}, Lme/panpf/sketch/viewfun/RequestFunction;->notifyDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z
    .locals 2

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":newDrawable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p3, v1}, Lme/panpf/sketch/viewfun/RequestFunction;->notifyDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)Z

    move-result p3

    iput-boolean p3, p0, Lme/panpf/sketch/viewfun/RequestFunction;->newDrawableFromSketch:Z

    .line 111
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ":oldDrawable"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lme/panpf/sketch/viewfun/RequestFunction;->notifyDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)Z

    move-result p1

    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/RequestFunction;->oldDrawableFromSketch:Z

    .line 114
    iget-boolean p1, p0, Lme/panpf/sketch/viewfun/RequestFunction;->newDrawableFromSketch:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 115
    iput-object p1, p0, Lme/panpf/sketch/viewfun/RequestFunction;->displayCache:Lme/panpf/sketch/request/DisplayCache;

    :cond_0
    return p3
.end method

.method public setDisplayCache(Lme/panpf/sketch/request/DisplayCache;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lme/panpf/sketch/viewfun/RequestFunction;->displayCache:Lme/panpf/sketch/request/DisplayCache;

    return-void
.end method
