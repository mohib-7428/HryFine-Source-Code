.class public Lme/panpf/sketch/viewfun/ShowGifFlagFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ShowGifFlagFunction.java"


# instance fields
.field private cacheViewHeight:I

.field private cacheViewWidth:I

.field private gifFlagDrawable:Landroid/graphics/drawable/Drawable;

.field private gifImage:Z

.field private iconDrawLeft:F

.field private iconDrawTop:F

.field private lastDrawable:Landroid/graphics/drawable/Drawable;

.field private view:Lme/panpf/sketch/viewfun/FunctionCallbackView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 40
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 45
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->lastDrawable:Landroid/graphics/drawable/Drawable;

    if-eq v0, v1, :cond_0

    .line 47
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->isGifImage(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    iput-boolean v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifImage:Z

    .line 48
    iput-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->lastDrawable:Landroid/graphics/drawable/Drawable;

    .line 51
    :cond_0
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifImage:Z

    if-nez v0, :cond_1

    return-void

    .line 55
    :cond_1
    iget v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->cacheViewWidth:I

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_2

    iget v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->cacheViewHeight:I

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getHeight()I

    move-result v1

    if-eq v0, v1, :cond_3

    .line 56
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getWidth()I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->cacheViewWidth:I

    .line 57
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getHeight()I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->cacheViewHeight:I

    .line 58
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifFlagDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->iconDrawLeft:F

    .line 59
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getHeight()I

    move-result v0

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifFlagDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->iconDrawTop:F

    .line 62
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 63
    iget v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->iconDrawLeft:F

    iget v1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->iconDrawTop:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifFlagDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 65
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public setGifFlagDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 3

    .line 69
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifFlagDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    return v1

    .line 73
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifFlagDrawable:Landroid/graphics/drawable/Drawable;

    .line 74
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->gifFlagDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p1, 0x1

    return p1
.end method
