.class public Lme/panpf/sketch/decode/ImageSizeCalculator;
.super Ljava/lang/Object;
.source "ImageSizeCalculator.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "ImageSizeCalculator"


# instance fields
.field private openGLMaxTextureSize:I

.field private targetSizeScale:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->openGLMaxTextureSize:I

    const v0, 0x3f8ccccd    # 1.1f

    .line 42
    iput v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->targetSizeScale:F

    return-void
.end method

.method private static getHeight(Lme/panpf/sketch/SketchView;ZZZ)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 73
    :cond_0
    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 75
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eqz p3, :cond_1

    if-lez v0, :cond_1

    .line 76
    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingTop()I

    move-result p3

    sub-int p3, v0, p3

    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr p3, v2

    if-lez p3, :cond_1

    .line 77
    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingTop()I

    move-result p1

    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingBottom()I

    move-result p0

    add-int/2addr p1, p0

    sub-int/2addr v0, p1

    return v0

    :cond_1
    if-gtz v0, :cond_2

    if-eqz p1, :cond_2

    .line 82
    const-string p1, "mMaxHeight"

    invoke-static {p0, p1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getViewFieldValue(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    :cond_2
    if-gtz v0, :cond_3

    if-eqz p2, :cond_3

    if-eqz v1, :cond_3

    .line 84
    iget p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 p1, -0x2

    if-ne p0, p1, :cond_3

    const/4 v0, -0x1

    :cond_3
    return v0
.end method

.method private static getViewFieldValue(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    .line 93
    :try_start_0
    const-class v1, Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v1, 0x1

    .line 94
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_0

    const p1, 0x7fffffff

    if-ge p0, p1, :cond_0

    move v0, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 100
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return v0
.end method

.method private static getWidth(Lme/panpf/sketch/SketchView;ZZZ)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 50
    :cond_0
    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 52
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eqz p3, :cond_1

    if-lez v0, :cond_1

    .line 53
    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingLeft()I

    move-result p3

    sub-int p3, v0, p3

    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingRight()I

    move-result v2

    sub-int/2addr p3, v2

    if-lez p3, :cond_1

    .line 54
    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingLeft()I

    move-result p1

    invoke-interface {p0}, Lme/panpf/sketch/SketchView;->getPaddingRight()I

    move-result p0

    add-int/2addr p1, p0

    sub-int/2addr v0, p1

    return v0

    :cond_1
    if-gtz v0, :cond_2

    if-eqz p1, :cond_2

    .line 59
    const-string p1, "mMaxWidth"

    invoke-static {p0, p1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getViewFieldValue(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    :cond_2
    if-gtz v0, :cond_3

    if-eqz p2, :cond_3

    if-eqz v1, :cond_3

    .line 61
    iget p0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 p1, -0x2

    if-ne p0, p1, :cond_3

    const/4 v0, -0x1

    :cond_3
    return v0
.end method


# virtual methods
.method public calculateImageFixedSize(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/FixedSize;
    .locals 4

    .line 171
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 172
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_3

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gtz v1, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getPaddingLeft()I

    move-result v2

    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    sub-int/2addr v1, v2

    .line 177
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getPaddingTop()I

    move-result v2

    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getPaddingBottom()I

    move-result p1

    add-int/2addr v2, p1

    sub-int/2addr v0, v2

    .line 180
    invoke-virtual {p0}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getOpenGLMaxTextureSize()I

    move-result p1

    if-gt v1, p1, :cond_1

    if-le v0, p1, :cond_2

    :cond_1
    int-to-float v1, v1

    int-to-float p1, p1

    div-float v2, v1, p1

    int-to-float v0, v0

    div-float p1, v0, p1

    .line 182
    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr v1, p1

    float-to-int v1, v1

    div-float/2addr v0, p1

    float-to-int v0, v0

    .line 187
    :cond_2
    new-instance p1, Lme/panpf/sketch/request/FixedSize;

    invoke-direct {p1, v1, v0}, Lme/panpf/sketch/request/FixedSize;-><init>(II)V

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public calculateImageMaxSize(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/MaxSize;
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 131
    invoke-static {p1, v0, v0, v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getWidth(Lme/panpf/sketch/SketchView;ZZZ)I

    move-result v2

    .line 132
    invoke-static {p1, v0, v0, v1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getHeight(Lme/panpf/sketch/SketchView;ZZZ)I

    move-result v0

    if-gtz v2, :cond_0

    if-gtz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 139
    :cond_0
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 140
    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 141
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p1, p1

    mul-float/2addr p1, v3

    float-to-int p1, p1

    if-gt v2, v1, :cond_1

    if-le v0, p1, :cond_3

    :cond_1
    int-to-float v2, v2

    int-to-float v1, v1

    div-float v1, v2, v1

    int-to-float v0, v0

    int-to-float p1, p1

    div-float p1, v0, p1

    cmpl-float v3, v1, p1

    if-lez v3, :cond_2

    goto :goto_0

    :cond_2
    move v1, p1

    :goto_0
    div-float/2addr v2, v1

    float-to-int v2, v2

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 150
    :cond_3
    new-instance p1, Lme/panpf/sketch/request/MaxSize;

    invoke-direct {p1, v2, v0}, Lme/panpf/sketch/request/MaxSize;-><init>(II)V

    return-object p1
.end method

.method public calculateInSampleSize(IIIIZ)I
    .locals 4

    int-to-float p3, p3

    .line 201
    iget v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->targetSizeScale:F

    mul-float/2addr p3, v0

    float-to-int p3, p3

    int-to-float p4, p4

    mul-float/2addr p4, v0

    float-to-int p4, p4

    .line 205
    invoke-virtual {p0}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getOpenGLMaxTextureSize()I

    move-result v0

    if-le p3, v0, :cond_0

    move p3, v0

    :cond_0
    if-le p4, v0, :cond_1

    move p4, v0

    :cond_1
    const/4 v1, 0x1

    if-gtz p3, :cond_2

    if-gtz p4, :cond_2

    return v1

    :cond_2
    if-lt p3, p1, :cond_3

    if-lt p4, p2, :cond_3

    return v1

    :cond_3
    if-gtz p3, :cond_4

    :goto_0
    int-to-float p1, v1

    .line 227
    invoke-static {p2, p1}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result p1

    if-le p1, p4, :cond_8

    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_4
    if-gtz p4, :cond_5

    :goto_1
    int-to-float p2, v1

    .line 232
    invoke-static {p1, p2}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result p2

    if-le p2, p3, :cond_8

    mul-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_5
    mul-int/2addr p3, p4

    int-to-long p3, p3

    :goto_2
    int-to-float v2, v1

    .line 238
    invoke-static {p1, v2}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result v3

    invoke-static {p2, v2}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result v2

    mul-int/2addr v3, v2

    int-to-long v2, v3

    cmp-long v2, v2, p3

    if-lez v2, :cond_6

    mul-int/lit8 v1, v1, 0x2

    goto :goto_2

    :cond_6
    :goto_3
    int-to-float p3, v1

    .line 243
    invoke-static {p1, p3}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result p4

    if-gt p4, v0, :cond_9

    invoke-static {p2, p3}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result p3

    if-le p3, v0, :cond_7

    goto :goto_4

    :cond_7
    if-eqz p5, :cond_8

    const/4 p1, 0x2

    if-ne v1, p1, :cond_8

    const/4 v1, 0x4

    :cond_8
    return v1

    :cond_9
    :goto_4
    mul-int/lit8 v1, v1, 0x2

    goto :goto_3
.end method

.method public canUseReadModeByHeight(II)Z
    .locals 0

    mul-int/lit8 p1, p1, 0x2

    if-le p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public canUseReadModeByWidth(II)Z
    .locals 0

    mul-int/lit8 p2, p2, 0x3

    if-le p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public canUseSmallerThumbnails(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/ImageType;)Z
    .locals 1

    .line 287
    instance-of v0, p1, Lme/panpf/sketch/request/DisplayRequest;

    if-eqz v0, :cond_0

    check-cast p1, Lme/panpf/sketch/request/DisplayRequest;

    .line 288
    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayRequest;->getViewInfo()Lme/panpf/sketch/request/ViewInfo;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/ViewInfo;->isUseSmallerThumbnails()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 289
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 290
    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->formatSupportBitmapRegionDecoder(Lme/panpf/sketch/decode/ImageType;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public canUseThumbnailMode(IIII)Z
    .locals 1

    const/4 v0, 0x0

    if-le p3, p1, :cond_0

    if-le p4, p2, :cond_0

    return v0

    :cond_0
    int-to-float p3, p3

    int-to-float p4, p4

    div-float/2addr p3, p4

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 280
    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 p3, 0x3fc00000    # 1.5f

    mul-float/2addr p1, p3

    cmpl-float p1, p2, p1

    if-lez p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public getDefaultImageMaxSize(Landroid/content/Context;)Lme/panpf/sketch/request/MaxSize;
    .locals 2

    .line 160
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 161
    new-instance v0, Lme/panpf/sketch/request/MaxSize;

    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {v0, v1, p1}, Lme/panpf/sketch/request/MaxSize;-><init>(II)V

    return-object v0
.end method

.method public getOpenGLMaxTextureSize()I
    .locals 2

    .line 110
    iget v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->openGLMaxTextureSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 111
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->getOpenGLMaxTextureSize()I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->openGLMaxTextureSize:I

    .line 113
    :cond_0
    iget v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->openGLMaxTextureSize:I

    return v0
.end method

.method public getTargetSizeScale()F
    .locals 1

    .line 295
    iget v0, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->targetSizeScale:F

    return v0
.end method

.method public setOpenGLMaxTextureSize(I)V
    .locals 0

    .line 121
    iput p1, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->openGLMaxTextureSize:I

    return-void
.end method

.method public setTargetSizeScale(F)V
    .locals 0

    .line 305
    iput p1, p0, Lme/panpf/sketch/decode/ImageSizeCalculator;->targetSizeScale:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 311
    const-string v0, "ImageSizeCalculator"

    return-object v0
.end method
