.class public Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SketchShapeBitmapDrawable.java"

# interfaces
.implements Lme/panpf/sketch/drawable/SketchRefDrawable;


# static fields
.field private static final DEFAULT_PAINT_FLAGS:I = 0x6


# instance fields
.field private bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field private bitmapShader:Landroid/graphics/BitmapShader;

.field private paint:Landroid/graphics/Paint;

.field private refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

.field private resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

.field private shapeSize:Lme/panpf/sketch/request/ShapeSize;

.field private shaper:Lme/panpf/sketch/shaper/ImageShaper;

.field private sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

.field private srcRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;)V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, p1, p2, p3, v0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 60
    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 61
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    if-nez p3, :cond_2

    if-eqz p4, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "shapeSize is null and shapeImage is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 69
    :cond_2
    :goto_0
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    .line 71
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    .line 72
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getResizeCalculator()Lme/panpf/sketch/decode/ResizeCalculator;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

    .line 74
    invoke-virtual {p0, p3}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->setShapeSize(Lme/panpf/sketch/request/ShapeSize;)V

    .line 75
    invoke-virtual {p0, p4}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->setShaper(Lme/panpf/sketch/shaper/ImageShaper;)V

    .line 77
    instance-of p1, p2, Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz p1, :cond_3

    .line 78
    move-object p1, p2

    check-cast p1, Lme/panpf/sketch/drawable/SketchRefDrawable;

    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    .line 81
    :cond_3
    instance-of p1, p2, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz p1, :cond_4

    .line 82
    check-cast p2, Lme/panpf/sketch/drawable/SketchDrawable;

    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    :cond_4
    return-void

    .line 62
    :cond_5
    :goto_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    if-nez v0, :cond_6

    const-string p2, "bitmap is null"

    goto :goto_2

    :cond_6
    const-string p2, "bitmap recycled"

    :goto_2
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/shaper/ImageShaper;)V
    .locals 1

    const/4 v0, 0x0

    .line 93
    invoke-direct {p0, p1, p2, v0, p3}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 98
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 99
    iget-object v1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 100
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 104
    :cond_0
    iget-object v2, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    if-eqz v3, :cond_1

    .line 105
    iget-object v1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-interface {v2, p1, v1, v0}, Lme/panpf/sketch/shaper/ImageShaper;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Rect;)V

    goto :goto_1

    .line 107
    :cond_1
    iget-object v2, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 123
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    return v0
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 278
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getBitmapConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getBitmapDrawable()Landroid/graphics/drawable/BitmapDrawable;
    .locals 1

    .line 205
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    return-object v0
.end method

.method public getByteCount()I
    .locals 1

    .line 273
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getByteCount()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getColorFilter()Landroid/graphics/ColorFilter;
    .locals 1

    .line 137
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v0

    return-object v0
.end method

.method public getExifOrientation()I
    .locals 1

    .line 268
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 283
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 288
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getInfo()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 118
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/request/ShapeSize;->getHeight()I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicHeight()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 113
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/request/ShapeSize;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicWidth()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 243
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 263
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getMimeType()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getOpacity()I
    .locals 2

    .line 160
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    const/16 v1, 0xff

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, -0x3

    :goto_1
    return v0
.end method

.method public getOriginHeight()I
    .locals 1

    .line 258
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 253
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getShapeSize()Lme/panpf/sketch/request/ShapeSize;
    .locals 1

    .line 210
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    return-object v0
.end method

.method public getShaper()Lme/panpf/sketch/shaper/ImageShaper;
    .locals 1

    .line 220
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->sketchDrawable:Lme/panpf/sketch/drawable/SketchDrawable;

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

    .line 307
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lme/panpf/sketch/drawable/SketchRefDrawable;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 17

    move-object/from16 v0, p0

    .line 166
    invoke-super/range {p0 .. p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 168
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v8

    .line 169
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v9

    .line 170
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    .line 171
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    if-eqz v8, :cond_3

    if-eqz v9, :cond_3

    if-eqz v13, :cond_3

    if-nez v14, :cond_0

    goto :goto_1

    :cond_0
    int-to-float v1, v13

    int-to-float v2, v14

    div-float/2addr v1, v2

    int-to-float v2, v8

    int-to-float v3, v9

    div-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-nez v1, :cond_1

    .line 176
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v13, v14}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_2

    .line 178
    :cond_1
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lme/panpf/sketch/request/ShapeSize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    goto :goto_0

    :cond_2
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_0
    move-object v6, v1

    .line 179
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->resizeCalculator:Lme/panpf/sketch/decode/ResizeCalculator;

    const/4 v7, 0x1

    move v2, v13

    move v3, v14

    move v4, v8

    move v5, v9

    invoke-virtual/range {v1 .. v7}, Lme/panpf/sketch/decode/ResizeCalculator;->calculator(IIIILandroid/widget/ImageView$ScaleType;Z)Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    move-result-object v1

    .line 180
    iget-object v2, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    iget-object v1, v1, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_2

    .line 174
    :cond_3
    :goto_1
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->setEmpty()V

    .line 183
    :goto_2
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    if-eqz v1, :cond_5

    int-to-float v1, v8

    int-to-float v2, v13

    div-float/2addr v1, v2

    int-to-float v2, v9

    int-to-float v3, v14

    div-float/2addr v2, v3

    .line 188
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 189
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 190
    invoke-virtual {v3, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 193
    iget-object v2, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 194
    iget-object v2, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    neg-int v2, v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget-object v4, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    neg-int v4, v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 197
    :cond_4
    iget-object v10, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    iget-object v15, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->srcRect:Landroid/graphics/Rect;

    move-object v11, v3

    move-object/from16 v12, p1

    move-object/from16 v16, v1

    invoke-interface/range {v10 .. v16}, Lme/panpf/sketch/shaper/ImageShaper;->onUpdateShaderMatrix(Landroid/graphics/Matrix;Landroid/graphics/Rect;IILme/panpf/sketch/request/ShapeSize;Landroid/graphics/Rect;)V

    .line 198
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v1, v3}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 199
    iget-object v1, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_5
    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    .line 128
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 130
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 131
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->invalidateSelf()V

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 142
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 143
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->invalidateSelf()V

    return-void
.end method

.method public setDither(Z)V
    .locals 1

    .line 148
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 149
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->invalidateSelf()V

    return-void
.end method

.method public setFilterBitmap(Z)V
    .locals 1

    .line 154
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 155
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->invalidateSelf()V

    return-void
.end method

.method public setIsDisplayed(Ljava/lang/String;Z)V
    .locals 1

    .line 293
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_0

    .line 294
    invoke-interface {v0, p1, p2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsDisplayed(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public setIsWaitingUse(Ljava/lang/String;Z)V
    .locals 1

    .line 300
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->refDrawable:Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v0, :cond_0

    .line 301
    invoke-interface {v0, p1, p2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsWaitingUse(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public setShapeSize(Lme/panpf/sketch/request/ShapeSize;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    .line 215
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->invalidateSelf()V

    return-void
.end method

.method public setShaper(Lme/panpf/sketch/shaper/ImageShaper;)V
    .locals 3

    .line 224
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-eqz p1, :cond_0

    .line 227
    iget-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    if-nez p1, :cond_1

    .line 228
    new-instance p1, Landroid/graphics/BitmapShader;

    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, v0, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    .line 229
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_0

    .line 232
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 233
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->bitmapShader:Landroid/graphics/BitmapShader;

    .line 234
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 238
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->invalidateSelf()V

    return-void
.end method
