.class public Lme/panpf/sketch/process/ReflectionImageProcessor;
.super Lme/panpf/sketch/process/WrappedImageProcessor;
.source "ReflectionImageProcessor.java"


# static fields
.field private static final DEFAULT_REFLECTION_SCALE:F = 0.3f

.field private static final DEFAULT_REFLECTION_SPACING:I = 0x2


# instance fields
.field private reflectionScale:F

.field private reflectionSpacing:I


# direct methods
.method public constructor <init>()V
    .locals 3

    const v0, 0x3e99999a    # 0.3f

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 81
    invoke-direct {p0, v2, v0, v1}, Lme/panpf/sketch/process/ReflectionImageProcessor;-><init>(IFLme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(IF)V
    .locals 1

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lme/panpf/sketch/process/ReflectionImageProcessor;-><init>(IFLme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method

.method public constructor <init>(IFLme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 0

    .line 53
    invoke-direct {p0, p3}, Lme/panpf/sketch/process/WrappedImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    .line 54
    iput p1, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionSpacing:I

    .line 55
    iput p2, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionScale:F

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 2

    const/4 v0, 0x2

    const v1, 0x3e99999a    # 0.3f

    .line 74
    invoke-direct {p0, v0, v1, p1}, Lme/panpf/sketch/process/ReflectionImageProcessor;-><init>(IFLme/panpf/sketch/process/WrappedImageProcessor;)V

    return-void
.end method


# virtual methods
.method public getReflectionScale()F
    .locals 1

    .line 120
    iget v0, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionScale:F

    return v0
.end method

.method public getReflectionSpacing()I
    .locals 1

    .line 124
    iget v0, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionSpacing:I

    return v0
.end method

.method public onGetKey()Ljava/lang/String;
    .locals 3

    .line 135
    iget v0, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionScale:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionSpacing:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Reflection"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(scale=%s,spacing=%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 87
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 91
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v3, v2

    .line 92
    iget v4, v0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionScale:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 93
    iget v4, v0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionSpacing:I

    add-int/2addr v4, v2

    if-eqz p4, :cond_1

    .line 95
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_1
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 96
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v6

    invoke-virtual {v6}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v6

    .line 98
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    add-int/2addr v3, v4

    invoke-interface {v6, v7, v3, v5}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 101
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 102
    invoke-virtual {v5, v1, v6, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 105
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    .line 106
    invoke-virtual {v8, v9, v10}, Landroid/graphics/Matrix;->postScale(FF)Z

    add-int/2addr v2, v4

    int-to-float v2, v2

    .line 107
    invoke-virtual {v8, v6, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 108
    invoke-virtual {v5, v1, v8, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 111
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    .line 112
    new-instance v1, Landroid/graphics/LinearGradient;

    int-to-float v7, v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v15, v2

    const v17, 0xffffff

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const v16, 0x70ffffff

    move-object v11, v1

    move v13, v7

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 113
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 114
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v8, v1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v9, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-object v3
.end method

.method public onToString()Ljava/lang/String;
    .locals 3

    .line 130
    iget v0, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionScale:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/process/ReflectionImageProcessor;->reflectionSpacing:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ReflectionImageProcessor"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(scale=%s,spacing=%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
