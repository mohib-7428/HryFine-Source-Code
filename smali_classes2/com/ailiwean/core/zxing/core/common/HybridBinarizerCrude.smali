.class public final Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;
.super Lcom/ailiwean/core/zxing/core/common/GlobalHistogramBinarizer;
.source "HybridBinarizerCrude.java"


# instance fields
.field private final BLOCK_SIZE:I

.field private final BLOCK_SIZE_MASK:I

.field private final BLOCK_SIZE_POWER:I

.field private final MINIMUM_DIMENSION:I

.field private matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V
    .locals 1

    .line 53
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/common/GlobalHistogramBinarizer;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    .line 45
    invoke-static {}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->getRandom()I

    move-result p1

    iput p1, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE_POWER:I

    const/4 v0, 0x1

    shl-int p1, v0, p1

    .line 46
    iput p1, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE:I

    add-int/lit8 v0, p1, -0x1

    .line 47
    iput v0, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE_MASK:I

    mul-int/lit8 p1, p1, 0x5

    .line 48
    iput p1, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->MINIMUM_DIMENSION:I

    return-void
.end method

.method private static calculateBlackPoints([BIIIIII)[[I
    .locals 17

    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p5

    sub-int v3, p4, v2

    sub-int v4, p3, v2

    const/4 v5, 0x2

    .line 187
    new-array v6, v5, [I

    const/4 v7, 0x1

    aput v0, v6, v7

    const/4 v8, 0x0

    aput v1, v6, v8

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    move v9, v8

    :goto_0
    if-ge v9, v1, :cond_b

    shl-int v10, v9, p6

    if-le v10, v3, :cond_0

    move v10, v3

    :cond_0
    move v11, v8

    :goto_1
    if-ge v11, v0, :cond_a

    shl-int v12, v11, p6

    if-le v12, v4, :cond_1

    move v12, v4

    :cond_1
    mul-int v13, v10, p3

    add-int/2addr v13, v12

    const/16 v12, 0xff

    move v14, v8

    move v15, v14

    move/from16 v16, v15

    move v8, v12

    :goto_2
    if-ge v14, v2, :cond_7

    move/from16 v7, v16

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v2, :cond_4

    add-int v16, v13, v5

    .line 204
    aget-byte v0, p0, v16

    and-int/2addr v0, v12

    add-int/2addr v15, v0

    if-ge v0, v8, :cond_2

    move v8, v0

    :cond_2
    if-le v0, v7, :cond_3

    move v7, v0

    :cond_3
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, p1

    goto :goto_3

    :cond_4
    sub-int v0, v7, v8

    const/16 v5, 0x18

    if-le v0, v5, :cond_6

    :cond_5
    add-int/lit8 v14, v14, 0x1

    add-int v13, v13, p3

    if-ge v14, v2, :cond_6

    const/4 v0, 0x0

    :goto_4
    if-ge v0, v2, :cond_5

    add-int v5, v13, v0

    .line 219
    aget-byte v5, p0, v5

    and-int/2addr v5, v12

    add-int/2addr v15, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_6
    const/4 v0, 0x1

    add-int/2addr v14, v0

    add-int v13, v13, p3

    move/from16 v16, v7

    move v7, v0

    move/from16 v0, p1

    goto :goto_2

    :cond_7
    move v0, v7

    mul-int/lit8 v5, p6, 0x2

    shr-int v5, v15, v5

    sub-int v7, v16, v8

    const/16 v12, 0x18

    if-gt v7, v12, :cond_8

    .line 234
    div-int/lit8 v5, v8, 0x2

    if-lez v9, :cond_8

    if-lez v11, :cond_8

    add-int/lit8 v7, v9, -0x1

    .line 244
    aget-object v7, v6, v7

    aget v12, v7, v11

    aget-object v13, v6, v9

    add-int/lit8 v14, v11, -0x1

    aget v13, v13, v14

    const/4 v15, 0x2

    mul-int/2addr v13, v15

    add-int/2addr v12, v13

    aget v7, v7, v14

    add-int/2addr v12, v7

    div-int/lit8 v7, v12, 0x4

    if-ge v8, v7, :cond_9

    move v5, v7

    goto :goto_5

    :cond_8
    const/4 v15, 0x2

    .line 251
    :cond_9
    :goto_5
    aget-object v7, v6, v9

    aput v5, v7, v11

    add-int/lit8 v11, v11, 0x1

    move v7, v0

    move v5, v15

    const/4 v8, 0x0

    move/from16 v0, p1

    goto/16 :goto_1

    :cond_a
    move v15, v5

    move v0, v7

    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    move/from16 v0, p1

    goto/16 :goto_0

    :cond_b
    return-object v6
.end method

.method private static calculateThresholdForBlock([BIIII[[ILcom/ailiwean/core/zxing/core/common/BitMatrix;II)V
    .locals 17

    move/from16 v0, p1

    move/from16 v1, p2

    sub-int v9, p4, p7

    sub-int v10, p3, p7

    const/4 v11, 0x0

    move v12, v11

    :goto_0
    if-ge v12, v1, :cond_4

    shl-int v2, v12, p8

    if-le v2, v9, :cond_0

    move v13, v9

    goto :goto_1

    :cond_0
    move v13, v2

    :goto_1
    add-int/lit8 v2, v1, -0x3

    .line 131
    invoke-static {v12, v2}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->cap(II)I

    move-result v14

    move v15, v11

    :goto_2
    if-ge v15, v0, :cond_3

    shl-int v2, v15, p8

    if-le v2, v10, :cond_1

    move v3, v10

    goto :goto_3

    :cond_1
    move v3, v2

    :goto_3
    add-int/lit8 v2, v0, -0x3

    .line 137
    invoke-static {v15, v2}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->cap(II)I

    move-result v2

    const/4 v4, -0x2

    move v5, v11

    :goto_4
    const/4 v6, 0x2

    if-gt v4, v6, :cond_2

    add-int v7, v14, v4

    .line 140
    aget-object v7, p5, v7

    add-int/lit8 v8, v2, -0x2

    .line 141
    aget v8, v7, v8

    add-int/lit8 v16, v2, -0x1

    aget v16, v7, v16

    add-int v8, v8, v16

    aget v16, v7, v2

    add-int v8, v8, v16

    add-int/lit8 v16, v2, 0x1

    aget v16, v7, v16

    add-int v8, v8, v16

    add-int/2addr v6, v2

    aget v6, v7, v6

    add-int/2addr v8, v6

    add-int/2addr v5, v8

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 143
    :cond_2
    div-int/lit8 v5, v5, 0x19

    move-object/from16 v2, p0

    move v4, v13

    move/from16 v6, p3

    move/from16 v7, p7

    move-object/from16 v8, p6

    .line 144
    invoke-static/range {v2 .. v8}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->thresholdBlock([BIIIIILcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private static cap(II)I
    .locals 1

    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private static getRandom()I
    .locals 4

    .line 60
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const/4 v2, 0x7

    int-to-double v2, v2

    mul-double/2addr v0, v2

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static thresholdBlock([BIIIIILcom/ailiwean/core/zxing/core/common/BitMatrix;)V
    .locals 6

    mul-int v0, p2, p4

    add-int/2addr v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p5, :cond_2

    move v3, v1

    :goto_1
    if-ge v3, p5, :cond_1

    add-int v4, v0, v3

    .line 166
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    if-gt v4, p3, :cond_0

    add-int v4, p1, v3

    add-int v5, p2, v2

    .line 167
    invoke-virtual {p6, v4, v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->set(II)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    add-int/2addr v0, p4

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method protected creatBitMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getWidth()I

    move-result v8

    .line 83
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getHeight()I

    move-result v9

    .line 84
    iget v1, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->MINIMUM_DIMENSION:I

    if-lt v8, v1, :cond_2

    if-lt v9, v1, :cond_2

    .line 85
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getMatrix()[B

    move-result-object v0

    .line 86
    iget v7, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE_POWER:I

    shr-int v1, v8, v7

    .line 87
    iget v2, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE_MASK:I

    and-int v3, v8, v2

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    move v10, v1

    shr-int v1, v9, v7

    and-int/2addr v2, v9

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    move v11, v1

    .line 94
    iget v6, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE:I

    move-object v1, v0

    move v2, v10

    move v3, v11

    move v4, v8

    move v5, v9

    invoke-static/range {v1 .. v7}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->calculateBlackPoints([BIIIIII)[[I

    move-result-object v6

    .line 96
    new-instance v12, Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-direct {v12, v8, v9}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;-><init>(II)V

    .line 97
    iget v13, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE:I

    iget v14, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->BLOCK_SIZE_POWER:I

    move-object v7, v12

    move v8, v13

    move v9, v14

    invoke-static/range {v1 .. v9}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->calculateThresholdForBlock([BIIII[[ILcom/ailiwean/core/zxing/core/common/BitMatrix;II)V

    .line 98
    iput-object v12, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v12

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public createBinarizer(Lcom/ailiwean/core/zxing/core/LuminanceSource;)Lcom/ailiwean/core/zxing/core/Binarizer;
    .locals 1

    .line 107
    new-instance v0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method

.method public getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->bitMatrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    if-nez v0, :cond_1

    .line 71
    monitor-enter p0

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->bitMatrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    if-nez v0, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->creatBitMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v0

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->bitMatrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 74
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 76
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;->bitMatrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v0
.end method
