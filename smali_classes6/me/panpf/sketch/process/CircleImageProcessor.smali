.class public Lme/panpf/sketch/process/CircleImageProcessor;
.super Lme/panpf/sketch/process/WrappedImageProcessor;
.source "CircleImageProcessor.java"


# static fields
.field private static instance:Lme/panpf/sketch/process/CircleImageProcessor;


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, v0}, Lme/panpf/sketch/process/CircleImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lme/panpf/sketch/process/WrappedImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public static getInstance()Lme/panpf/sketch/process/CircleImageProcessor;
    .locals 2

    .line 50
    sget-object v0, Lme/panpf/sketch/process/CircleImageProcessor;->instance:Lme/panpf/sketch/process/CircleImageProcessor;

    if-nez v0, :cond_1

    .line 51
    const-class v0, Lme/panpf/sketch/process/CircleImageProcessor;

    monitor-enter v0

    .line 52
    :try_start_0
    sget-object v1, Lme/panpf/sketch/process/CircleImageProcessor;->instance:Lme/panpf/sketch/process/CircleImageProcessor;

    if-nez v1, :cond_0

    .line 53
    new-instance v1, Lme/panpf/sketch/process/CircleImageProcessor;

    invoke-direct {v1}, Lme/panpf/sketch/process/CircleImageProcessor;-><init>()V

    sput-object v1, Lme/panpf/sketch/process/CircleImageProcessor;->instance:Lme/panpf/sketch/process/CircleImageProcessor;

    .line 55
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 57
    :cond_1
    :goto_0
    sget-object v0, Lme/panpf/sketch/process/CircleImageProcessor;->instance:Lme/panpf/sketch/process/CircleImageProcessor;

    return-object v0
.end method


# virtual methods
.method protected isInterceptResize()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onGetKey()Ljava/lang/String;
    .locals 1

    .line 114
    const-string v0, "Circle"

    return-object v0
.end method

.method public onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 9

    .line 68
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    :cond_0
    if-eqz p3, :cond_1

    .line 72
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    :goto_0
    if-eqz p3, :cond_2

    .line 73
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v1

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    :goto_1
    if-ge v0, v1, :cond_3

    move v6, v0

    goto :goto_2

    :cond_3
    move v6, v1

    :goto_2
    if-eqz p3, :cond_4

    .line 75
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    goto :goto_3

    :cond_4
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_3
    move-object v7, v0

    .line 77
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getResizeCalculator()Lme/panpf/sketch/decode/ResizeCalculator;

    move-result-object v2

    .line 78
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_5

    .line 79
    invoke-virtual {p3}, Lme/panpf/sketch/request/Resize;->getMode()Lme/panpf/sketch/request/Resize$Mode;

    move-result-object p3

    sget-object v5, Lme/panpf/sketch/request/Resize$Mode;->EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;

    if-ne p3, v5, :cond_5

    move v8, v0

    goto :goto_4

    :cond_5
    move v8, v1

    :goto_4
    move v5, v6

    .line 78
    invoke-virtual/range {v2 .. v8}, Lme/panpf/sketch/decode/ResizeCalculator;->calculator(IIIILandroid/widget/ImageView$ScaleType;Z)Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    move-result-object p3

    if-nez p3, :cond_6

    return-object p2

    :cond_6
    if-eqz p4, :cond_7

    .line 84
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    goto :goto_5

    :cond_7
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 85
    :goto_5
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    .line 87
    iget v2, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    iget v3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    invoke-interface {p1, v2, v3, p4}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 89
    new-instance p4, Landroid/graphics/Canvas;

    invoke-direct {p4, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 90
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 91
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 92
    invoke-virtual {p4, v1, v1, v1, v1}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    const/high16 v0, -0x10000

    .line 93
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    iget v0, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    iget v4, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    if-ge v3, v4, :cond_8

    iget v3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    goto :goto_6

    :cond_8
    iget v3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    :goto_6
    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    invoke-virtual {p4, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 100
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 101
    iget-object v0, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    iget-object p3, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->destRect:Landroid/graphics/Rect;

    invoke-virtual {p4, p2, v0, p3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object p1
.end method

.method public onToString()Ljava/lang/String;
    .locals 1

    .line 109
    const-string v0, "CircleImageProcessor"

    return-object v0
.end method
