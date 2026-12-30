.class public Lme/panpf/sketch/process/MaskImageProcessor;
.super Lme/panpf/sketch/process/WrappedImageProcessor;
.source "MaskImageProcessor.java"


# instance fields
.field private maskColor:I

.field private paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0}, Lme/panpf/sketch/process/MaskImageProcessor;-><init>(ILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(ILme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 0

    .line 30
    invoke-direct {p0, p2}, Lme/panpf/sketch/process/WrappedImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    .line 31
    iput p1, p0, Lme/panpf/sketch/process/MaskImageProcessor;->maskColor:I

    return-void
.end method


# virtual methods
.method public getMaskColor()I
    .locals 1

    .line 98
    iget v0, p0, Lme/panpf/sketch/process/MaskImageProcessor;->maskColor:I

    return v0
.end method

.method public onGetKey()Ljava/lang/String;
    .locals 2

    .line 109
    iget v0, p0, Lme/panpf/sketch/process/MaskImageProcessor;->maskColor:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Mask"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 9

    .line 46
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p3

    if-eqz p3, :cond_0

    return-object p2

    .line 50
    :cond_0
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    .line 52
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p3

    if-nez p3, :cond_2

    if-eqz p4, :cond_1

    .line 54
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_1
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 59
    :cond_2
    :goto_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result p4

    if-eqz p4, :cond_3

    const/4 p1, 0x0

    move p3, p1

    move-object p1, p2

    goto :goto_1

    .line 62
    :cond_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-interface {p1, p4, v0, p3}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p3, 0x1

    .line 66
    :goto_1
    new-instance p4, Landroid/graphics/Canvas;

    invoke-direct {p4, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz p3, :cond_4

    .line 69
    invoke-virtual {p4, p2, v8, v8, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 72
    :cond_4
    iget-object p3, p0, Lme/panpf/sketch/process/MaskImageProcessor;->paint:Landroid/graphics/Paint;

    if-nez p3, :cond_5

    .line 73
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lme/panpf/sketch/process/MaskImageProcessor;->paint:Landroid/graphics/Paint;

    .line 74
    iget v0, p0, Lme/panpf/sketch/process/MaskImageProcessor;->maskColor:I

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    :cond_5
    iget-object p3, p0, Lme/panpf/sketch/process/MaskImageProcessor;->paint:Landroid/graphics/Paint;

    invoke-virtual {p3, v7}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 81
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    int-to-float v3, p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    int-to-float v4, p3

    iget-object v5, p0, Lme/panpf/sketch/process/MaskImageProcessor;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v6, 0x1f

    move-object v0, p4

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result p3

    .line 83
    invoke-virtual {p4, p2, v8, v8, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 85
    iget-object v0, p0, Lme/panpf/sketch/process/MaskImageProcessor;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 86
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float v4, p2

    iget-object v5, p0, Lme/panpf/sketch/process/MaskImageProcessor;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 88
    invoke-virtual {p4, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-object p1
.end method

.method public onToString()Ljava/lang/String;
    .locals 2

    .line 104
    iget v0, p0, Lme/panpf/sketch/process/MaskImageProcessor;->maskColor:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "MaskImageProcessor"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
