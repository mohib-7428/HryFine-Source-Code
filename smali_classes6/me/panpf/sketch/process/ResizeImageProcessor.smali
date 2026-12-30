.class public Lme/panpf/sketch/process/ResizeImageProcessor;
.super Ljava/lang/Object;
.source "ResizeImageProcessor.java"

# interfaces
.implements Lme/panpf/sketch/process/ImageProcessor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 1

    .line 73
    const-string v0, "Resize"

    return-object v0
.end method

.method public process(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 8

    .line 34
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    :cond_0
    if-eqz p3, :cond_6

    .line 38
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v0

    if-eqz v0, :cond_6

    .line 39
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_1

    goto :goto_2

    .line 43
    :cond_1
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getResizeCalculator()Lme/panpf/sketch/decode/ResizeCalculator;

    move-result-object v1

    .line 44
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 45
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v4

    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v5

    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v6

    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getMode()Lme/panpf/sketch/request/Resize$Mode;

    move-result-object p3

    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;

    if-ne p3, v0, :cond_2

    const/4 p3, 0x1

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    :goto_0
    move v7, p3

    .line 44
    invoke-virtual/range {v1 .. v7}, Lme/panpf/sketch/decode/ResizeCalculator;->calculator(IIIILandroid/widget/ImageView$ScaleType;Z)Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    move-result-object p3

    if-nez p3, :cond_3

    return-object p2

    .line 50
    :cond_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    if-nez v0, :cond_5

    if-eqz p4, :cond_4

    .line 52
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    goto :goto_1

    :cond_4
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_1
    move-object v0, p4

    .line 54
    :cond_5
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    .line 56
    iget p4, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    iget v1, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    invoke-interface {p1, p4, v1, v0}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 58
    new-instance p4, Landroid/graphics/Canvas;

    invoke-direct {p4, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 59
    iget-object v0, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    iget-object p3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->destRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {p4, p2, v0, p3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object p1

    :cond_6
    :goto_2
    return-object p2
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 67
    const-string v0, "ResizeImageProcessor"

    return-object v0
.end method
