.class public Lme/panpf/sketch/viewfun/ShowImageFromFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ShowImageFromFunction.java"


# static fields
.field private static final FROM_FLAG_COLOR_DISK_CACHE:I = -0x77000100

.field private static final FROM_FLAG_COLOR_LOCAL:I = -0x77ffff01

.field private static final FROM_FLAG_COLOR_MEMORY:I = -0x775fdf10

.field private static final FROM_FLAG_COLOR_MEMORY_CACHE:I = -0x77ff0100

.field private static final FROM_FLAG_COLOR_NETWORK:I = -0x77010000


# instance fields
.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;

.field private imageFromPaint:Landroid/graphics/Paint;

.field private imageFromPath:Landroid/graphics/Path;

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 57
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->view:Landroid/view/View;

    return-void
.end method

.method private initImageFromPath()V
    .locals 7

    .line 107
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    if-nez v0, :cond_0

    .line 108
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 112
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    .line 113
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    .line 114
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    .line 115
    iget-object v3, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 116
    iget-object v4, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    int-to-float v5, v2

    int-to-float v6, v3

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 117
    iget-object v4, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    add-int/2addr v2, v0

    int-to-float v0, v2

    invoke-virtual {v4, v0, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 118
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    add-int/2addr v3, v1

    int-to-float v1, v3

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 119
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-void
.end method


# virtual methods
.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 143
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public onDetachedFromWindow()Z
    .locals 1

    const/4 v0, 0x0

    .line 125
    iput-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    const/4 v0, 0x0

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 73
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    if-nez v0, :cond_1

    .line 78
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->initImageFromPath()V

    .line 80
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 81
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    .line 82
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 84
    :cond_2
    sget-object v0, Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;->$SwitchMap$me$panpf$sketch$request$ImageFrom:[I

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v2}, Lme/panpf/sketch/request/ImageFrom;->ordinal()I

    move-result v2

    aget v0, v0, v2

    if-eq v0, v1, :cond_7

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    const/4 v1, 0x4

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    return-void

    .line 98
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    const v1, -0x775fdf10

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 95
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    const v1, -0x77ffff01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 92
    :cond_5
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x77010000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 89
    :cond_6
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    const v1, -0x77000100

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 86
    :cond_7
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    const v1, -0x77ff0100

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPath:Landroid/graphics/Path;

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFromPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z
    .locals 0

    .line 131
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 133
    invoke-static {p3}, Lme/panpf/sketch/util/SketchUtils;->getLastDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 134
    instance-of p3, p2, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    if-nez p3, :cond_0

    instance-of p3, p2, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz p3, :cond_0

    .line 135
    check-cast p2, Lme/panpf/sketch/drawable/SketchDrawable;

    .line 136
    invoke-interface {p2}, Lme/panpf/sketch/drawable/SketchDrawable;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 138
    :goto_0
    iput-object p2, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    if-eq p1, p2, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method public onLayout(ZIIII)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->initImageFromPath()V

    return-void
.end method

.method public onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z
    .locals 0

    const/4 p1, 0x0

    .line 62
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    const/4 p1, 0x1

    return p1
.end method

.method public setImageFrom(Lme/panpf/sketch/request/ImageFrom;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method
