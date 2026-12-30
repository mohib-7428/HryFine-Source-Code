.class public Lme/panpf/sketch/shaper/CircleImageShaper;
.super Ljava/lang/Object;
.source "CircleImageShaper.java"

# interfaces
.implements Lme/panpf/sketch/shaper/ImageShaper;


# instance fields
.field private boundsBack:Landroid/graphics/Rect;

.field private path:Landroid/graphics/Path;

.field private strokeColor:I

.field private strokePaint:Landroid/graphics/Paint;

.field private strokeWidth:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private updatePaint()V
    .locals 2

    .line 60
    iget v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeColor:I

    if-eqz v0, :cond_1

    iget v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeWidth:I

    if-lez v0, :cond_1

    .line 61
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokePaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 62
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokePaint:Landroid/graphics/Paint;

    .line 63
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokePaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 67
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 68
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_1
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Rect;)V
    .locals 4

    .line 105
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 106
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 107
    iget v3, p3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    .line 108
    iget p3, p3, Landroid/graphics/Rect;->top:I

    int-to-float p3, p3

    add-float/2addr p3, v2

    .line 109
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x1

    .line 111
    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 112
    invoke-virtual {p1, v3, p3, v0, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 114
    iget p2, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeColor:I

    if-eqz p2, :cond_0

    iget p2, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeWidth:I

    if-lez p2, :cond_0

    iget-object v2, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokePaint:Landroid/graphics/Paint;

    if-eqz v2, :cond_0

    int-to-float p2, p2

    div-float/2addr p2, v1

    sub-float/2addr v0, p2

    .line 118
    invoke-virtual {p1, v3, p3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public getPath(Landroid/graphics/Rect;)Landroid/graphics/Path;
    .locals 4

    .line 75
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->boundsBack:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    iget-object p1, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    return-object p1

    .line 79
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->boundsBack:Landroid/graphics/Rect;

    if-nez v0, :cond_1

    .line 80
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->boundsBack:Landroid/graphics/Rect;

    .line 82
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->boundsBack:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 84
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    if-nez v0, :cond_2

    .line 85
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    .line 87
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 89
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    .line 90
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    .line 91
    iget v2, p1, Landroid/graphics/Rect;->left:I

    sub-int v2, v0, v2

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int p1, v1, p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 92
    iget-object v2, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    int-to-float v0, v0

    int-to-float v1, v1

    int-to-float p1, p1

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v0, v1, p1, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 94
    iget-object p1, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->path:Landroid/graphics/Path;

    return-object p1
.end method

.method public getStrokeColor()I
    .locals 1

    .line 42
    iget v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeColor:I

    return v0
.end method

.method public getStrokeWidth()I
    .locals 1

    .line 56
    iget v0, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeWidth:I

    return v0
.end method

.method public onUpdateShaderMatrix(Landroid/graphics/Matrix;Landroid/graphics/Rect;IILme/panpf/sketch/request/ShapeSize;Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public setStroke(II)Lme/panpf/sketch/shaper/CircleImageShaper;
    .locals 0

    .line 48
    iput p1, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeColor:I

    .line 49
    iput p2, p0, Lme/panpf/sketch/shaper/CircleImageShaper;->strokeWidth:I

    .line 50
    invoke-direct {p0}, Lme/panpf/sketch/shaper/CircleImageShaper;->updatePaint()V

    return-object p0
.end method
