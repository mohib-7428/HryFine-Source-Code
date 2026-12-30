.class public Lme/panpf/sketch/viewfun/ClickPlayGifFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ClickPlayGifFunction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;
    }
.end annotation


# instance fields
.field private cacheViewHeight:I

.field private cacheViewWidth:I

.field private canClickPlay:Z

.field private iconDrawLeft:I

.field private iconDrawTop:I

.field private lastDrawable:Landroid/graphics/drawable/Drawable;

.field private playIconDrawable:Landroid/graphics/drawable/Drawable;

.field private redisplayListener:Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;

.field private view:Lme/panpf/sketch/viewfun/FunctionCallbackView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 47
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    return-void
.end method

.method private canClickPlay(Landroid/graphics/drawable/Drawable;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 102
    :cond_0
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->getLastDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 103
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->isGifImage(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_1

    instance-of p1, p1, Lme/panpf/sketch/drawable/SketchGifDrawable;

    if-nez p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method


# virtual methods
.method public isClickable()Z
    .locals 1

    .line 95
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->canClickPlay:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)Z
    .locals 1

    .line 84
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->isClickable()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 85
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->redisplayListener:Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;

    if-nez p1, :cond_0

    .line 86
    new-instance p1, Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;-><init>(Lme/panpf/sketch/viewfun/ClickPlayGifFunction$1;)V

    iput-object p1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->redisplayListener:Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;

    .line 88
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->redisplayListener:Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;

    invoke-virtual {p1, v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->redisplay(Lme/panpf/sketch/request/RedisplayListener;)Z

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 52
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 53
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->lastDrawable:Landroid/graphics/drawable/Drawable;

    if-eq v0, v1, :cond_0

    .line 54
    invoke-direct {p0, v0}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->canClickPlay(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    iput-boolean v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->canClickPlay:Z

    .line 55
    iput-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->lastDrawable:Landroid/graphics/drawable/Drawable;

    .line 58
    :cond_0
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->canClickPlay:Z

    if-nez v0, :cond_1

    return-void

    .line 62
    :cond_1
    iget v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->cacheViewWidth:I

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_2

    iget v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->cacheViewHeight:I

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getHeight()I

    move-result v1

    if-eq v0, v1, :cond_3

    .line 63
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getWidth()I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->cacheViewWidth:I

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getHeight()I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->cacheViewHeight:I

    .line 65
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->playIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v0, v1

    .line 66
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getHeight()I

    move-result v1

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->playIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int/2addr v1, v2

    .line 67
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingLeft()I

    move-result v2

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    iput v2, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->iconDrawLeft:I

    .line 68
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingTop()I

    move-result v0

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->iconDrawTop:I

    .line 71
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 72
    iget v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->iconDrawLeft:I

    int-to-float v0, v0

    iget v1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->iconDrawTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 73
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->playIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 74
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public setPlayIconDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 3

    .line 107
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->playIconDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    return v1

    .line 111
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->playIconDrawable:Landroid/graphics/drawable/Drawable;

    .line 112
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p1, 0x1

    return p1
.end method
