.class public Lme/panpf/sketch/process/RotateImageProcessor;
.super Lme/panpf/sketch/process/WrappedImageProcessor;
.source "RotateImageProcessor.java"


# instance fields
.field private degrees:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, v0}, Lme/panpf/sketch/process/RotateImageProcessor;-><init>(ILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(ILme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 0

    .line 46
    invoke-direct {p0, p2}, Lme/panpf/sketch/process/WrappedImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    .line 47
    iput p1, p0, Lme/panpf/sketch/process/RotateImageProcessor;->degrees:I

    return-void
.end method

.method public static rotate(Landroid/graphics/Bitmap;ILme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;
    .locals 5

    .line 60
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v1, p1

    .line 61
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 64
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 65
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 66
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    float-to-int v2, v2

    .line 67
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    float-to-int v3, v3

    .line 70
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    goto :goto_0

    :cond_0
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 71
    :goto_0
    rem-int/lit8 p1, p1, 0x5a

    if-eqz p1, :cond_1

    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq v4, p1, :cond_1

    .line 72
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 75
    :cond_1
    invoke-interface {p2, v2, v3, v4}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 77
    iget p2, v1, Landroid/graphics/RectF;->left:F

    neg-float p2, p2

    iget v1, v1, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 79
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 80
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 81
    invoke-virtual {p2, p0, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-object p1
.end method


# virtual methods
.method public onGetKey()Ljava/lang/String;
    .locals 2

    .line 106
    iget v0, p0, Lme/panpf/sketch/process/RotateImageProcessor;->degrees:I

    rem-int/lit16 v1, v0, 0x168

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 110
    :cond_0
    const-string v1, "Rotate"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 0

    .line 89
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p3

    if-nez p3, :cond_1

    iget p3, p0, Lme/panpf/sketch/process/RotateImageProcessor;->degrees:I

    rem-int/lit16 p4, p3, 0x168

    if-nez p4, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/process/RotateImageProcessor;->rotate(Landroid/graphics/Bitmap;ILme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    return-object p2
.end method

.method public onToString()Ljava/lang/String;
    .locals 2

    .line 99
    iget v0, p0, Lme/panpf/sketch/process/RotateImageProcessor;->degrees:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "RotateImageProcessor"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
