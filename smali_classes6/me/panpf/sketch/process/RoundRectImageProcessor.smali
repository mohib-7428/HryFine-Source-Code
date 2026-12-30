.class public Lme/panpf/sketch/process/RoundRectImageProcessor;
.super Lme/panpf/sketch/process/WrappedImageProcessor;
.source "RoundRectImageProcessor.java"


# instance fields
.field private cornerRadius:[F


# direct methods
.method public constructor <init>(F)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p1

    move v3, p1

    move v4, p1

    .line 89
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/process/RoundRectImageProcessor;-><init>(FFFFLme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 70
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/process/RoundRectImageProcessor;-><init>(FFFFLme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(FFFFLme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 1

    .line 54
    invoke-direct {p0, p5}, Lme/panpf/sketch/process/WrappedImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    const/16 p5, 0x8

    .line 55
    new-array p5, p5, [F

    const/4 v0, 0x0

    aput p1, p5, v0

    const/4 v0, 0x1

    aput p1, p5, v0

    const/4 p1, 0x2

    aput p2, p5, p1

    const/4 p1, 0x3

    aput p2, p5, p1

    const/4 p1, 0x4

    aput p3, p5, p1

    const/4 p1, 0x5

    aput p3, p5, p1

    const/4 p1, 0x6

    aput p4, p5, p1

    const/4 p1, 0x7

    aput p4, p5, p1

    iput-object p5, p0, Lme/panpf/sketch/process/RoundRectImageProcessor;->cornerRadius:[F

    return-void
.end method

.method public constructor <init>(FLme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 6

    move-object v0, p0

    move v1, p1

    move v2, p1

    move v3, p1

    move v4, p1

    move-object v5, p2

    .line 80
    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/process/RoundRectImageProcessor;-><init>(FFFFLme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method


# virtual methods
.method public getCornerRadius()[F
    .locals 1

    .line 139
    iget-object v0, p0, Lme/panpf/sketch/process/RoundRectImageProcessor;->cornerRadius:[F

    return-object v0
.end method

.method protected isInterceptResize()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onGetKey()Ljava/lang/String;
    .locals 2

    .line 150
    iget-object v0, p0, Lme/panpf/sketch/process/RoundRectImageProcessor;->cornerRadius:[F

    invoke-static {v0}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v0

    const-string v1, "RoundRect"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 9

    .line 100
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    .line 104
    :cond_0
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getResizeCalculator()Lme/panpf/sketch/decode/ResizeCalculator;

    move-result-object v1

    .line 105
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-eqz p3, :cond_1

    .line 106
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    :goto_0
    move v4, v0

    if-eqz p3, :cond_2

    .line 107
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    :goto_1
    move v5, v0

    if-eqz p3, :cond_3

    .line 108
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    move-object v6, v0

    const/4 v0, 0x1

    const/4 v8, 0x0

    if-eqz p3, :cond_4

    .line 109
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getMode()Lme/panpf/sketch/request/Resize$Mode;

    move-result-object p3

    sget-object v7, Lme/panpf/sketch/request/Resize$Mode;->EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;

    if-ne p3, v7, :cond_4

    move v7, v0

    goto :goto_3

    :cond_4
    move v7, v8

    .line 105
    :goto_3
    invoke-virtual/range {v1 .. v7}, Lme/panpf/sketch/decode/ResizeCalculator;->calculator(IIIILandroid/widget/ImageView$ScaleType;Z)Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    move-result-object p3

    if-nez p3, :cond_5

    return-object p2

    :cond_5
    if-eqz p4, :cond_6

    .line 114
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    goto :goto_4

    :cond_6
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 115
    :goto_4
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    .line 117
    iget v1, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    iget v2, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    invoke-interface {p1, v1, v2, p4}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 119
    new-instance p4, Landroid/graphics/Canvas;

    invoke-direct {p4, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 120
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 121
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 122
    invoke-virtual {p4, v8, v8, v8, v8}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    const/high16 v0, -0x10000

    .line 123
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 127
    new-instance v2, Landroid/graphics/RectF;

    iget v3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    int-to-float v3, v3

    iget v4, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lme/panpf/sketch/process/RoundRectImageProcessor;->cornerRadius:[F

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 128
    invoke-virtual {p4, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 131
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 132
    iget-object v0, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    iget-object p3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->destRect:Landroid/graphics/Rect;

    invoke-virtual {p4, p2, v0, p3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object p1
.end method

.method public onToString()Ljava/lang/String;
    .locals 2

    .line 145
    iget-object v0, p0, Lme/panpf/sketch/process/RoundRectImageProcessor;->cornerRadius:[F

    invoke-static {v0}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v0

    const-string v1, "RoundRectImageProcessor"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
