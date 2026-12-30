.class public final Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;
.super Ljava/lang/Object;
.source "Detector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;
    }
.end annotation


# static fields
.field private static final EXPECTED_CORNER_BITS:[I


# instance fields
.field private compact:Z

.field private final image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

.field private nbCenterLayers:I

.field private nbDataBlocks:I

.field private nbLayers:I

.field private shift:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x83b

    const/16 v1, 0x707

    const/16 v2, 0xee0

    const/16 v3, 0x1dc

    .line 40
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->EXPECTED_CORNER_BITS:[I

    return-void
.end method

.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-void
.end method

.method private static distance(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)F
    .locals 2

    .line 563
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v1

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p1

    invoke-static {v0, p0, v1, p1}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->distance(FFFF)F

    move-result p0

    return p0
.end method

.method private static distance(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)F
    .locals 2

    .line 559
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p1

    invoke-static {v0, p0, v1, p1}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->distance(IIII)F

    move-result p0

    return p0
.end method

.method private static expandSquare([Lcom/ailiwean/core/zxing/core/ResultPoint;II)[Lcom/ailiwean/core/zxing/core/ResultPoint;
    .locals 10

    int-to-float p2, p2

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p1, v0

    div-float/2addr p2, p1

    const/4 p1, 0x0

    .line 530
    aget-object v1, p0, p1

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v1

    const/4 v2, 0x2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    sub-float/2addr v1, v3

    .line 531
    aget-object v3, p0, p1

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v3

    aget-object v4, p0, v2

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    .line 532
    aget-object v4, p0, p1

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v4

    aget-object v5, p0, v2

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v0

    .line 533
    aget-object v5, p0, p1

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v5

    aget-object v6, p0, v2

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v0

    .line 535
    new-instance v6, Lcom/ailiwean/core/zxing/core/ResultPoint;

    mul-float/2addr v1, p2

    add-float v7, v4, v1

    mul-float/2addr v3, p2

    add-float v8, v5, v3

    invoke-direct {v6, v7, v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    .line 536
    new-instance v7, Lcom/ailiwean/core/zxing/core/ResultPoint;

    sub-float/2addr v4, v1

    sub-float/2addr v5, v3

    invoke-direct {v7, v4, v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    const/4 v1, 0x1

    .line 538
    aget-object v3, p0, v1

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    const/4 v4, 0x3

    aget-object v5, p0, v4

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v5

    sub-float/2addr v3, v5

    .line 539
    aget-object v5, p0, v1

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v5

    aget-object v8, p0, v4

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v8

    sub-float/2addr v5, v8

    .line 540
    aget-object v8, p0, v1

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v8

    aget-object v9, p0, v4

    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v9

    add-float/2addr v8, v9

    div-float/2addr v8, v0

    .line 541
    aget-object v9, p0, v1

    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v9

    aget-object p0, p0, v4

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p0

    add-float/2addr v9, p0

    div-float/2addr v9, v0

    .line 542
    new-instance p0, Lcom/ailiwean/core/zxing/core/ResultPoint;

    mul-float/2addr v3, p2

    add-float v0, v8, v3

    mul-float/2addr p2, v5

    add-float v5, v9, p2

    invoke-direct {p0, v0, v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    .line 543
    new-instance v0, Lcom/ailiwean/core/zxing/core/ResultPoint;

    sub-float/2addr v8, v3

    sub-float/2addr v9, p2

    invoke-direct {v0, v8, v9}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    const/4 p2, 0x4

    .line 545
    new-array p2, p2, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    aput-object v6, p2, p1

    aput-object p0, p2, v1

    aput-object v7, p2, v2

    aput-object v0, p2, v4

    return-object p2
.end method

.method private extractParameters([Lcom/ailiwean/core/zxing/core/ResultPoint;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 108
    aget-object v1, p1, v0

    invoke-direct {p0, v1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(Lcom/ailiwean/core/zxing/core/ResultPoint;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    aget-object v2, p1, v1

    invoke-direct {p0, v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(Lcom/ailiwean/core/zxing/core/ResultPoint;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x2

    aget-object v3, p1, v2

    .line 109
    invoke-direct {p0, v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(Lcom/ailiwean/core/zxing/core/ResultPoint;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x3

    aget-object v4, p1, v3

    invoke-direct {p0, v4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(Lcom/ailiwean/core/zxing/core/ResultPoint;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 112
    iget v4, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    mul-int/2addr v4, v2

    .line 114
    aget-object v5, p1, v0

    aget-object v6, p1, v1

    .line 115
    invoke-direct {p0, v5, v6, v4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->sampleLine(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;I)I

    move-result v5

    aget-object v6, p1, v1

    aget-object v7, p1, v2

    .line 116
    invoke-direct {p0, v6, v7, v4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->sampleLine(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;I)I

    move-result v6

    aget-object v2, p1, v2

    aget-object v7, p1, v3

    .line 117
    invoke-direct {p0, v2, v7, v4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->sampleLine(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;I)I

    move-result v2

    aget-object v3, p1, v3

    aget-object p1, p1, v0

    .line 118
    invoke-direct {p0, v3, p1, v4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->sampleLine(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;I)I

    move-result p1

    filled-new-array {v5, v6, v2, p1}, [I

    move-result-object p1

    .line 125
    invoke-static {p1, v4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getRotation([II)I

    move-result v2

    iput v2, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->shift:I

    const-wide/16 v2, 0x0

    :goto_0
    const/4 v4, 0x4

    if-ge v0, v4, :cond_1

    .line 130
    iget v5, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->shift:I

    add-int/2addr v5, v0

    rem-int/2addr v5, v4

    aget v4, p1, v5

    .line 131
    iget-boolean v5, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->compact:Z

    if-eqz v5, :cond_0

    const/4 v5, 0x7

    shl-long/2addr v2, v5

    shr-int/lit8 v4, v4, 0x1

    and-int/lit8 v4, v4, 0x7f

    int-to-long v4, v4

    goto :goto_1

    :cond_0
    const/16 v5, 0xa

    shl-long/2addr v2, v5

    shr-int/lit8 v5, v4, 0x2

    and-int/lit16 v5, v5, 0x3e0

    shr-int/lit8 v4, v4, 0x1

    and-int/lit8 v4, v4, 0x1f

    add-int/2addr v5, v4

    int-to-long v4, v5

    :goto_1
    add-long/2addr v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 144
    :cond_1
    iget-boolean p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->compact:Z

    invoke-static {v2, v3, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getCorrectedParameterData(JZ)I

    move-result p1

    .line 146
    iget-boolean v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->compact:Z

    if-eqz v0, :cond_2

    shr-int/lit8 v0, p1, 0x6

    add-int/2addr v0, v1

    .line 148
    iput v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbLayers:I

    and-int/lit8 p1, p1, 0x3f

    add-int/2addr p1, v1

    .line 149
    iput p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbDataBlocks:I

    goto :goto_2

    :cond_2
    shr-int/lit8 v0, p1, 0xb

    add-int/2addr v0, v1

    .line 152
    iput v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbLayers:I

    and-int/lit16 p1, p1, 0x7ff

    add-int/2addr p1, v1

    .line 153
    iput p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbDataBlocks:I

    :goto_2
    return-void

    .line 110
    :cond_3
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method

.method private getBullsEyeCorners(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)[Lcom/ailiwean/core/zxing/core/ResultPoint;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 245
    iput v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    move-object v1, p1

    move-object v2, v1

    move-object v3, v2

    move v4, v0

    :goto_0
    iget v5, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    const/16 v6, 0x9

    const/4 v7, 0x2

    if-ge v5, v6, :cond_1

    const/4 v5, -0x1

    .line 246
    invoke-direct {p0, p1, v4, v0, v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v6

    .line 247
    invoke-direct {p0, v1, v4, v0, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v8

    .line 248
    invoke-direct {p0, v2, v4, v5, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v9

    .line 249
    invoke-direct {p0, v3, v4, v5, v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v5

    .line 255
    iget v10, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    if-le v10, v7, :cond_0

    .line 256
    invoke-static {v5, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->distance(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)F

    move-result v10

    iget v11, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    int-to-float v11, v11

    mul-float/2addr v10, v11

    invoke-static {v3, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->distance(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)F

    move-result v11

    iget v12, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    add-int/2addr v12, v7

    int-to-float v12, v12

    mul-float/2addr v11, v12

    div-float/2addr v10, v11

    float-to-double v10, v10

    const-wide/high16 v12, 0x3fe8000000000000L    # 0.75

    cmpg-double v12, v10, v12

    if-ltz v12, :cond_1

    const-wide/high16 v12, 0x3ff4000000000000L    # 1.25

    cmpl-double v10, v10, v12

    if-gtz v10, :cond_1

    .line 257
    invoke-direct {p0, v6, v8, v9, v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isWhiteOrBlackRectangle(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)Z

    move-result v10

    if-nez v10, :cond_0

    goto :goto_1

    :cond_0
    xor-int/lit8 v4, v4, 0x1

    .line 245
    iget p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    move-object v3, v5

    move-object p1, v6

    move-object v1, v8

    move-object v2, v9

    goto :goto_0

    .line 270
    :cond_1
    :goto_1
    iget v4, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    const/4 v5, 0x5

    if-eq v4, v5, :cond_3

    const/4 v6, 0x7

    if-ne v4, v6, :cond_2

    goto :goto_2

    .line 271
    :cond_2
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1

    :cond_3
    :goto_2
    const/4 v6, 0x0

    if-ne v4, v5, :cond_4

    move v4, v0

    goto :goto_3

    :cond_4
    move v4, v6

    .line 274
    :goto_3
    iput-boolean v4, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->compact:Z

    .line 278
    new-instance v4, Lcom/ailiwean/core/zxing/core/ResultPoint;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v5

    int-to-float v5, v5

    const/high16 v8, 0x3f000000    # 0.5f

    add-float/2addr v5, v8

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, v8

    invoke-direct {v4, v5, p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    .line 279
    new-instance p1, Lcom/ailiwean/core/zxing/core/ResultPoint;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v8

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v8

    invoke-direct {p1, v5, v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    .line 280
    new-instance v1, Lcom/ailiwean/core/zxing/core/ResultPoint;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v8

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v8

    invoke-direct {v1, v5, v2}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    .line 281
    new-instance v2, Lcom/ailiwean/core/zxing/core/ResultPoint;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v8

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v8

    invoke-direct {v2, v5, v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    const/4 v3, 0x4

    .line 285
    new-array v3, v3, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    aput-object v4, v3, v6

    aput-object p1, v3, v0

    aput-object v1, v3, v7

    const/4 p1, 0x3

    aput-object v2, v3, p1

    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    mul-int/lit8 v1, v0, 0x2

    sub-int/2addr v1, p1

    mul-int/2addr v0, v7

    invoke-static {v3, v1, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->expandSquare([Lcom/ailiwean/core/zxing/core/ResultPoint;II)[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object p1

    return-object p1
.end method

.method private getColor(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)I
    .locals 11

    .line 464
    invoke-static {p1, p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->distance(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)F

    move-result v0

    .line 465
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v1, v0

    .line 466
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p2

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result v2

    sub-int/2addr p2, v2

    int-to-float p2, p2

    div-float/2addr p2, v0

    .line 469
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v2

    int-to-float v2, v2

    .line 470
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result v3

    int-to-float v3, v3

    .line 472
    iget-object v4, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v5

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p1

    invoke-virtual {v4, v5, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result p1

    float-to-double v4, v0

    .line 474
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    if-ge v6, v4, :cond_1

    add-float/2addr v2, v1

    add-float/2addr v3, p2

    .line 478
    iget-object v8, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-static {v2}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v9

    invoke-static {v3}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v8

    if-eq v8, p1, :cond_0

    add-int/lit8 v7, v7, 0x1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    int-to-float p2, v7

    div-float/2addr p2, v0

    const v0, 0x3dcccccd    # 0.1f

    cmpl-float v1, p2, v0

    if-lez v1, :cond_2

    const v1, 0x3f666666    # 0.9f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_2

    return v5

    :cond_2
    cmpg-float p2, p2, v0

    const/4 v0, 0x1

    if-gtz p2, :cond_3

    move v5, v0

    :cond_3
    if-ne v5, p1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method private static getCorrectedParameterData(JZ)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x4

    if-eqz p2, :cond_0

    const/4 p2, 0x7

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/16 p2, 0xa

    move v1, v0

    :goto_0
    sub-int v2, p2, v1

    .line 208
    new-array v3, p2, [I

    add-int/lit8 p2, p2, -0x1

    :goto_1
    if-ltz p2, :cond_1

    long-to-int v4, p0

    and-int/lit8 v4, v4, 0xf

    .line 210
    aput v4, v3, p2

    shr-long/2addr p0, v0

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 214
    :cond_1
    :try_start_0
    new-instance p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;

    sget-object p1, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;->AZTEC_PARAM:Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;

    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;-><init>(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;)V

    .line 215
    invoke-virtual {p0, v3, v2}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;->decode([II)V
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x0

    move p1, p0

    :goto_2
    if-ge p0, v1, :cond_2

    shl-int/lit8 p1, p1, 0x4

    .line 222
    aget p2, v3, p0

    add-int/2addr p1, p2

    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_2
    return p1

    .line 217
    :catch_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0
.end method

.method private getDimension()I
    .locals 3

    .line 567
    iget-boolean v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->compact:Z

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    .line 568
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbLayers:I

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xb

    return v0

    .line 570
    :cond_0
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbLayers:I

    if-gt v0, v1, :cond_1

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xf

    return v0

    :cond_1
    mul-int/lit8 v2, v0, 0x4

    sub-int/2addr v0, v1

    .line 573
    div-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    add-int/lit8 v2, v2, 0xf

    return v2
.end method

.method private getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;
    .locals 2

    .line 496
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v0

    add-int/2addr v0, p3

    .line 497
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p1

    :goto_0
    add-int/2addr p1, p4

    .line 499
    invoke-direct {p0, v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(II)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v1, v0, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v1

    if-ne v1, p2, :cond_0

    add-int/2addr v0, p3

    goto :goto_0

    :cond_0
    sub-int/2addr v0, p3

    sub-int/2addr p1, p4

    .line 507
    :goto_1
    invoke-direct {p0, v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(II)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v1, v0, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v1

    if-ne v1, p2, :cond_1

    add-int/2addr v0, p3

    goto :goto_1

    :cond_1
    sub-int/2addr v0, p3

    .line 512
    :goto_2
    invoke-direct {p0, v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(II)Z

    move-result p3

    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {p3, v0, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result p3

    if-ne p3, p2, :cond_2

    add-int/2addr p1, p4

    goto :goto_2

    :cond_2
    sub-int/2addr p1, p4

    .line 517
    new-instance p2, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-direct {p2, v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    return-object p2
.end method

.method private getMatrixCenter()Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;
    .locals 12

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 305
    :try_start_0
    new-instance v5, Lcom/ailiwean/core/zxing/core/common/detector/WhiteRectangleDetector;

    iget-object v6, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-direct {v5, v6}, Lcom/ailiwean/core/zxing/core/common/detector/WhiteRectangleDetector;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/common/detector/WhiteRectangleDetector;->detect()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v5

    .line 306
    aget-object v6, v5, v4

    .line 307
    aget-object v7, v5, v3

    .line 308
    aget-object v8, v5, v1

    .line 309
    aget-object v5, v5, v0
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 315
    :catch_0
    iget-object v5, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v5

    div-int/2addr v5, v1

    .line 316
    iget-object v6, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result v6

    div-int/2addr v6, v1

    .line 317
    new-instance v7, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    add-int/lit8 v8, v5, 0x7

    add-int/lit8 v9, v6, -0x7

    invoke-direct {v7, v8, v9}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v7, v4, v3, v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v7

    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v7

    .line 318
    new-instance v10, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    add-int/lit8 v6, v6, 0x7

    invoke-direct {v10, v8, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v10, v4, v3, v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v8

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v8

    .line 319
    new-instance v10, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    add-int/lit8 v5, v5, -0x7

    invoke-direct {v10, v5, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v10, v4, v2, v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v6

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v6

    .line 320
    new-instance v10, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-direct {v10, v5, v9}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v10, v4, v2, v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v5

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v5

    move-object v11, v8

    move-object v8, v6

    move-object v6, v7

    move-object v7, v11

    .line 325
    :goto_0
    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v9

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v10

    add-float/2addr v9, v10

    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v10

    add-float/2addr v9, v10

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v10

    add-float/2addr v9, v10

    const/high16 v10, 0x40800000    # 4.0f

    div-float/2addr v9, v10

    invoke-static {v9}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v9

    .line 326
    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v6

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v5

    add-float/2addr v6, v5

    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v5

    add-float/2addr v6, v5

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v5

    add-float/2addr v6, v5

    div-float/2addr v6, v10

    invoke-static {v6}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v5

    .line 332
    :try_start_1
    new-instance v6, Lcom/ailiwean/core/zxing/core/common/detector/WhiteRectangleDetector;

    iget-object v7, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    const/16 v8, 0xf

    invoke-direct {v6, v7, v8, v9, v5}, Lcom/ailiwean/core/zxing/core/common/detector/WhiteRectangleDetector;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;III)V

    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/common/detector/WhiteRectangleDetector;->detect()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v6

    .line 333
    aget-object v7, v6, v4

    .line 334
    aget-object v8, v6, v3

    .line 335
    aget-object v1, v6, v1

    .line 336
    aget-object v0, v6, v0
    :try_end_1
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 340
    :catch_1
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    add-int/lit8 v1, v9, 0x7

    add-int/lit8 v6, v5, -0x7

    invoke-direct {v0, v1, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v0, v4, v3, v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v7

    .line 341
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    add-int/lit8 v5, v5, 0x7

    invoke-direct {v0, v1, v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v0, v4, v3, v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v8

    .line 342
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    add-int/lit8 v9, v9, -0x7

    invoke-direct {v0, v9, v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v0, v4, v2, v3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v1

    .line 343
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-direct {v0, v9, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    invoke-direct {p0, v0, v4, v2, v2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getFirstDifferent(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;ZII)Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->toResultPoint()Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v0

    .line 347
    :goto_1
    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    add-float/2addr v2, v3

    div-float/2addr v2, v10

    invoke-static {v2}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v2

    .line 348
    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v3

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v0

    add-float/2addr v3, v0

    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v0

    add-float/2addr v3, v0

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v0

    add-float/2addr v3, v0

    div-float/2addr v3, v10

    invoke-static {v3}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v0

    .line 350
    new-instance v1, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-direct {v1, v2, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    return-object v1
.end method

.method private getMatrixCornerPoints([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Lcom/ailiwean/core/zxing/core/ResultPoint;
    .locals 2

    .line 360
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getDimension()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->expandSquare([Lcom/ailiwean/core/zxing/core/ResultPoint;II)[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object p1

    return-object p1
.end method

.method private static getRotation([II)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 168
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v2, v0, :cond_0

    aget v5, p0, v2

    add-int/lit8 v4, p1, -0x2

    shr-int v4, v5, v4

    shl-int/lit8 v4, v4, 0x1

    and-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    shl-int/lit8 v3, v3, 0x3

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    and-int/lit8 p0, v3, 0x1

    shl-int/lit8 p0, p0, 0xb

    shr-int/lit8 p1, v3, 0x1

    add-int/2addr p0, p1

    :goto_1
    const/4 p1, 0x4

    if-ge v1, p1, :cond_2

    .line 181
    sget-object p1, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->EXPECTED_CORNER_BITS:[I

    aget p1, p1, v1

    xor-int/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Integer;->bitCount(I)I

    move-result p1

    if-gt p1, v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 185
    :cond_2
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0
.end method

.method private isValid(II)Z
    .locals 1

    if-ltz p1, :cond_0

    .line 549
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v0

    if-ge p1, v0, :cond_0

    if-lez p2, :cond_0

    iget-object p1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result p1

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isValid(Lcom/ailiwean/core/zxing/core/ResultPoint;)Z
    .locals 1

    .line 553
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v0

    invoke-static {v0}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v0

    .line 554
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result p1

    .line 555
    invoke-direct {p0, v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->isValid(II)Z

    move-result p1

    return p1
.end method

.method private isWhiteOrBlackRectangle(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)Z
    .locals 2

    .line 429
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p1

    add-int/lit8 p1, p1, 0x3

    invoke-direct {v0, v1, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    .line 430
    new-instance p1, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p2

    add-int/lit8 p2, p2, -0x3

    invoke-direct {p1, v1, p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    .line 431
    new-instance p2, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-virtual {p3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v1

    add-int/lit8 v1, v1, 0x3

    invoke-virtual {p3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p3

    add-int/lit8 p3, p3, -0x3

    invoke-direct {p2, v1, p3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    .line 432
    new-instance p3, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    invoke-virtual {p4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getX()I

    move-result v1

    add-int/lit8 v1, v1, 0x3

    invoke-virtual {p4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;->getY()I

    move-result p4

    add-int/lit8 p4, p4, 0x3

    invoke-direct {p3, v1, p4}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;-><init>(II)V

    .line 434
    invoke-direct {p0, p3, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getColor(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)I

    move-result p4

    const/4 v1, 0x0

    if-nez p4, :cond_0

    return v1

    .line 440
    :cond_0
    invoke-direct {p0, v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getColor(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)I

    move-result v0

    if-eq v0, p4, :cond_1

    return v1

    .line 446
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getColor(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)I

    move-result p1

    if-eq p1, p4, :cond_2

    return v1

    .line 452
    :cond_2
    invoke-direct {p0, p2, p3}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getColor(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)I

    move-result p1

    if-ne p1, p4, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private sampleGrid(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    move-object/from16 v1, p1

    .line 374
    invoke-static {}, Lcom/ailiwean/core/zxing/core/common/GridSampler;->getInstance()Lcom/ailiwean/core/zxing/core/common/GridSampler;

    move-result-object v0

    .line 375
    invoke-direct/range {p0 .. p0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getDimension()I

    move-result v4

    move v3, v4

    move v2, v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v4, v5

    move-object/from16 v15, p0

    .line 377
    iget v8, v15, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbCenterLayers:I

    int-to-float v4, v8

    sub-float v5, v6, v4

    move v7, v5

    move v4, v5

    move v10, v5

    int-to-float v8, v8

    add-float/2addr v6, v8

    move v8, v6

    move v9, v6

    move v11, v6

    .line 387
    invoke-virtual/range {p2 .. p2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v12

    invoke-virtual/range {p2 .. p2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v13

    .line 388
    invoke-virtual/range {p3 .. p3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v14

    invoke-virtual/range {p3 .. p3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v16

    move/from16 v15, v16

    .line 389
    invoke-virtual/range {p4 .. p4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v16

    invoke-virtual/range {p4 .. p4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v17

    .line 390
    invoke-virtual/range {p5 .. p5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v18

    invoke-virtual/range {p5 .. p5}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v19

    .line 380
    invoke-virtual/range {v0 .. v19}, Lcom/ailiwean/core/zxing/core/common/GridSampler;->sampleGrid(Lcom/ailiwean/core/zxing/core/common/BitMatrix;IIFFFFFFFFFFFFFFFF)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v0

    return-object v0
.end method

.method private sampleLine(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;I)I
    .locals 7

    .line 404
    invoke-static {p1, p2}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->distance(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)F

    move-result v0

    int-to-float v1, p3

    div-float v1, v0, v1

    .line 406
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v2

    .line 407
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v3

    .line 408
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v4

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v4, v1

    div-float/2addr v4, v0

    .line 409
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p2

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    mul-float/2addr v1, p2

    div-float/2addr v1, v0

    const/4 p1, 0x0

    move p2, p1

    :goto_0
    if-ge p1, p3, :cond_1

    .line 411
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    int-to-float v5, p1

    mul-float v6, v5, v4

    add-float/2addr v6, v2

    invoke-static {v6}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v6

    mul-float/2addr v5, v1

    add-float/2addr v5, v3

    invoke-static {v5}, Lcom/ailiwean/core/zxing/core/common/detector/MathUtils;->round(F)I

    move-result v5

    invoke-virtual {v0, v6, v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v0

    if-eqz v0, :cond_0

    sub-int v0, p3, p1

    const/4 v5, 0x1

    sub-int/2addr v0, v5

    shl-int v0, v5, v0

    or-int/2addr p2, v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method


# virtual methods
.method public detect()Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->detect(Z)Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;

    move-result-object v0

    return-object v0
.end method

.method public detect(Z)Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getMatrixCenter()Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;

    move-result-object v0

    .line 77
    invoke-direct {p0, v0}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getBullsEyeCorners(Lcom/ailiwean/core/zxing/core/aztec/detector/Detector$Point;)[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v6

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 80
    aget-object v1, v6, v0

    const/4 v2, 0x2

    .line 81
    aget-object v3, v6, v2

    aput-object v3, v6, v0

    .line 82
    aput-object v1, v6, v2

    .line 86
    :cond_0
    invoke-direct {p0, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->extractParameters([Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    .line 89
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->shift:I

    rem-int/lit8 v2, v0, 0x4

    aget-object v2, v6, v2

    add-int/lit8 v3, v0, 0x1

    rem-int/lit8 v3, v3, 0x4

    aget-object v3, v6, v3

    add-int/lit8 v4, v0, 0x2

    rem-int/lit8 v4, v4, 0x4

    aget-object v4, v6, v4

    add-int/lit8 v0, v0, 0x3

    rem-int/lit8 v0, v0, 0x4

    aget-object v5, v6, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->sampleGrid(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v8

    .line 96
    invoke-direct {p0, v6}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->getMatrixCornerPoints([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v9

    .line 98
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;

    iget-boolean v10, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->compact:Z

    iget v11, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbDataBlocks:I

    iget v12, p0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->nbLayers:I

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;[Lcom/ailiwean/core/zxing/core/ResultPoint;ZII)V

    return-object v0
.end method
