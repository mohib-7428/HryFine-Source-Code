.class public Lme/panpf/sketch/shaper/RoundRectImageShaper;
.super Ljava/lang/Object;
.source "RoundRectImageShaper.java"

# interfaces
.implements Lme/panpf/sketch/shaper/ImageShaper;


# instance fields
.field private bitmapPath:Landroid/graphics/Path;

.field private boundsBack:Landroid/graphics/Rect;

.field private boundsCached:Landroid/graphics/Rect;

.field private clipPath:Landroid/graphics/Path;

.field private innerStrokePath:Landroid/graphics/Path;

.field private outerRadii:[F

.field private outerStrokePath:Landroid/graphics/Path;

.field private path:Landroid/graphics/Path;

.field private rectF:Landroid/graphics/RectF;

.field private strokeColor:I

.field private strokePaint:Landroid/graphics/Paint;

.field private strokeWidth:I


# direct methods
.method public constructor <init>(F)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p1, p1, p1}, Lme/panpf/sketch/shaper/RoundRectImageShaper;-><init>(FFFF)V

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 2

    const/16 v0, 0x8

    .line 60
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v1, 0x1

    aput p1, v0, v1

    const/4 p1, 0x2

    aput p2, v0, p1

    const/4 p1, 0x3

    aput p2, v0, p1

    const/4 p1, 0x4

    aput p3, v0, p1

    const/4 p1, 0x5

    aput p3, v0, p1

    const/4 p1, 0x6

    aput p4, v0, p1

    const/4 p1, 0x7

    aput p4, v0, p1

    invoke-direct {p0, v0}, Lme/panpf/sketch/shaper/RoundRectImageShaper;-><init>([F)V

    return-void
.end method

.method public constructor <init>([F)V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsCached:Landroid/graphics/Rect;

    .line 38
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->bitmapPath:Landroid/graphics/Path;

    if-eqz p1, :cond_0

    .line 53
    array-length v0, p1

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 56
    iput-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    return-void

    .line 54
    :cond_0
    new-instance p1, Ljava/lang/ArrayIndexOutOfBoundsException;

    const-string v0, "outer radii must have >= 8 values"

    invoke-direct {p1, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private hasStroke()Z
    .locals 1

    .line 117
    iget v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeColor:I

    if-eqz v0, :cond_0

    iget v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeWidth:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private updatePaint()V
    .locals 2

    .line 92
    invoke-direct {p0}, Lme/panpf/sketch/shaper/RoundRectImageShaper;->hasStroke()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 93
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 94
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    .line 95
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 96
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 99
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 100
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 102
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->innerStrokePath:Landroid/graphics/Path;

    if-nez v0, :cond_1

    .line 103
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->innerStrokePath:Landroid/graphics/Path;

    .line 106
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerStrokePath:Landroid/graphics/Path;

    if-nez v0, :cond_2

    .line 107
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerStrokePath:Landroid/graphics/Path;

    .line 110
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->clipPath:Landroid/graphics/Path;

    if-nez v0, :cond_3

    .line 111
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->clipPath:Landroid/graphics/Path;

    :cond_3
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Rect;)V
    .locals 6

    .line 156
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsCached:Landroid/graphics/Rect;

    invoke-virtual {v0, p3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 159
    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->bitmapPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 160
    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->bitmapPath:Landroid/graphics/Path;

    iget-object v2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 164
    invoke-direct {p0}, Lme/panpf/sketch/shaper/RoundRectImageShaper;->hasStroke()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 166
    iget v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeWidth:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 167
    iget v2, p3, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    iget v3, p3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    iget v4, p3, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    sub-float/2addr v4, v1

    iget v5, p3, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    sub-float/2addr v5, v1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 169
    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->innerStrokePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 170
    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->innerStrokePath:Landroid/graphics/Path;

    iget-object v2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 173
    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerStrokePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 174
    iget v1, p3, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p3, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v3, p3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v4, p3, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 175
    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerStrokePath:Landroid/graphics/Path;

    iget-object v2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 177
    invoke-virtual {v0, p3}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 178
    iget-object p3, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->clipPath:Landroid/graphics/Path;

    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p3, v0, v1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    :cond_0
    const/4 p3, 0x1

    .line 182
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 183
    iget-object p3, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->bitmapPath:Landroid/graphics/Path;

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 185
    invoke-direct {p0}, Lme/panpf/sketch/shaper/RoundRectImageShaper;->hasStroke()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    .line 187
    iget-object p2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 189
    iget-object p2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->innerStrokePath:Landroid/graphics/Path;

    iget-object p3, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 190
    iget-object p2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerStrokePath:Landroid/graphics/Path;

    iget-object p3, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public getOuterRadii()[F
    .locals 1

    .line 69
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    return-object v0
.end method

.method public getPath(Landroid/graphics/Rect;)Landroid/graphics/Path;
    .locals 3

    .line 123
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsBack:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 124
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    return-object p1

    .line 127
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsBack:Landroid/graphics/Rect;

    if-nez v0, :cond_1

    .line 128
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsBack:Landroid/graphics/Rect;

    .line 130
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsBack:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 132
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    if-nez p1, :cond_2

    .line 133
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    .line 135
    :cond_2
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 137
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->rectF:Landroid/graphics/RectF;

    if-nez p1, :cond_3

    .line 138
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->rectF:Landroid/graphics/RectF;

    .line 140
    :cond_3
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->rectF:Landroid/graphics/RectF;

    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->boundsBack:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 142
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    iget-object v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->rectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->outerRadii:[F

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 144
    iget-object p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->path:Landroid/graphics/Path;

    return-object p1
.end method

.method public getStrokeColor()I
    .locals 1

    .line 74
    iget v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeColor:I

    return v0
.end method

.method public getStrokeWidth()I
    .locals 1

    .line 88
    iget v0, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeWidth:I

    return v0
.end method

.method public onUpdateShaderMatrix(Landroid/graphics/Matrix;Landroid/graphics/Rect;IILme/panpf/sketch/request/ShapeSize;Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public setStroke(II)Lme/panpf/sketch/shaper/RoundRectImageShaper;
    .locals 0

    .line 80
    iput p1, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeColor:I

    .line 81
    iput p2, p0, Lme/panpf/sketch/shaper/RoundRectImageShaper;->strokeWidth:I

    .line 82
    invoke-direct {p0}, Lme/panpf/sketch/shaper/RoundRectImageShaper;->updatePaint()V

    return-object p0
.end method
