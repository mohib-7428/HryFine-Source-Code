.class final Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;
.super Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder;
.source "MultiFinderPatternFinder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;
    }
.end annotation


# static fields
.field private static final DIFF_MODSIZE_CUTOFF:F = 0.5f

.field private static final DIFF_MODSIZE_CUTOFF_PERCENT:F = 0.05f

.field private static final EMPTY_FP_2D_ARRAY:[[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

.field private static final EMPTY_FP_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

.field private static final EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

.field private static final MAX_MODULE_COUNT_PER_EDGE:F = 180.0f

.field private static final MIN_MODULE_COUNT_PER_EDGE:F = 9.0f


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    .line 52
    new-array v1, v0, [Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    sput-object v1, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    .line 53
    new-array v1, v0, [Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    sput-object v1, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 54
    new-array v0, v0, [[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    sput-object v0, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_2D_ARRAY:[[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    return-void
.end method

.method constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPointCallback;)V
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPointCallback;)V

    return-void
.end method

.method private selectMultipleBestPatterns()[[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 101
    invoke-virtual/range {p0 .. p0}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->getPossibleCenters()Ljava/util/List;

    move-result-object v0

    .line 102
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_e

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    .line 113
    new-array v1, v4, [[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    sget-object v2, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    aput-object v0, v1, v3

    return-object v1

    .line 117
    :cond_0
    new-instance v5, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;-><init>(Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder$1;)V

    invoke-static {v0, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 134
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v6, v3

    :goto_0
    add-int/lit8 v7, v1, -0x2

    if-ge v6, v7, :cond_c

    .line 137
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    if-nez v7, :cond_1

    goto/16 :goto_5

    :cond_1
    add-int/lit8 v8, v6, 0x1

    :goto_1
    add-int/lit8 v9, v1, -0x1

    if-ge v8, v9, :cond_b

    .line 143
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    if-nez v9, :cond_2

    goto/16 :goto_4

    .line 149
    :cond_2
    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v10

    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v11

    sub-float/2addr v10, v11

    .line 150
    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v11

    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    div-float/2addr v10, v11

    .line 151
    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v11

    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v12

    sub-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/high16 v12, 0x3f000000    # 0.5f

    cmpl-float v11, v11, v12

    const v13, 0x3d4ccccd    # 0.05f

    if-lez v11, :cond_3

    cmpl-float v10, v10, v13

    if-ltz v10, :cond_3

    goto/16 :goto_5

    :cond_3
    add-int/lit8 v10, v8, 0x1

    :goto_2
    if-ge v10, v1, :cond_a

    .line 159
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    if-nez v11, :cond_4

    goto/16 :goto_3

    .line 165
    :cond_4
    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v14

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v15

    sub-float/2addr v14, v15

    .line 166
    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v15

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v4

    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    div-float/2addr v14, v4

    .line 167
    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v4

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v15

    sub-float/2addr v4, v15

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, v12

    if-lez v4, :cond_5

    cmpl-float v4, v14, v13

    if-ltz v4, :cond_5

    goto/16 :goto_4

    .line 174
    :cond_5
    new-array v4, v2, [Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    aput-object v7, v4, v3

    const/4 v14, 0x1

    aput-object v9, v4, v14

    const/4 v15, 0x2

    aput-object v11, v4, v15

    .line 175
    invoke-static {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->orderBestPatterns([Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    .line 178
    new-instance v11, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    invoke-direct {v11, v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;-><init>([Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)V

    .line 179
    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->getTopLeft()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object v15

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->getBottomLeft()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object v2

    invoke-static {v15, v2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->distance(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)F

    move-result v2

    .line 180
    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->getTopRight()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object v15

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->getBottomLeft()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object v3

    invoke-static {v15, v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->distance(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)F

    move-result v3

    .line 181
    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->getTopLeft()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object v15

    invoke-virtual {v11}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->getTopRight()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object v11

    invoke-static {v15, v11}, Lcom/ailiwean/core/zxing/core/ResultPoint;->distance(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)F

    move-result v11

    add-float v15, v2, v11

    .line 184
    invoke-virtual {v7}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v16

    const/high16 v17, 0x40000000    # 2.0f

    mul-float v16, v16, v17

    div-float v15, v15, v16

    const/high16 v16, 0x43340000    # 180.0f

    cmpl-float v16, v15, v16

    if-gtz v16, :cond_9

    const/high16 v16, 0x41100000    # 9.0f

    cmpg-float v15, v15, v16

    if-gez v15, :cond_6

    goto :goto_3

    :cond_6
    sub-float v15, v2, v11

    .line 191
    invoke-static {v2, v11}, Ljava/lang/Math;->min(FF)F

    move-result v16

    div-float v15, v15, v16

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    const v16, 0x3dcccccd    # 0.1f

    cmpl-float v15, v15, v16

    if-ltz v15, :cond_7

    goto :goto_3

    :cond_7
    float-to-double v12, v2

    mul-double/2addr v12, v12

    float-to-double v14, v11

    mul-double/2addr v14, v14

    add-double/2addr v12, v14

    .line 197
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v11, v11

    sub-float v12, v3, v11

    .line 199
    invoke-static {v3, v11}, Ljava/lang/Math;->min(FF)F

    move-result v3

    div-float/2addr v12, v3

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v16

    if-ltz v3, :cond_8

    goto :goto_3

    .line 206
    :cond_8
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_3
    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    const v13, 0x3d4ccccd    # 0.05f

    goto/16 :goto_2

    :cond_a
    :goto_4
    add-int/lit8 v8, v8, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto/16 :goto_1

    :cond_b
    :goto_5
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto/16 :goto_0

    .line 211
    :cond_c
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 212
    sget-object v0, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_2D_ARRAY:[[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    invoke-interface {v5, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    return-object v0

    .line 216
    :cond_d
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object v0

    throw v0

    .line 106
    :cond_e
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public findMulti(Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)[",
            "Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 220
    sget-object v2, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 221
    :goto_0
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->getImage()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v2

    .line 222
    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result v3

    .line 223
    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v4

    mul-int/lit8 v5, v3, 0x3

    .line 231
    div-int/lit16 v5, v5, 0x184

    const/4 v6, 0x3

    if-lt v5, v6, :cond_1

    if-eqz p1, :cond_2

    :cond_1
    move v5, v6

    :cond_2
    const/4 p1, 0x5

    .line 236
    new-array p1, p1, [I

    add-int/lit8 v7, v5, -0x1

    :goto_1
    if-ge v7, v3, :cond_a

    .line 239
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->doClearCounts([I)V

    move v8, v0

    move v9, v8

    :goto_2
    if-ge v8, v4, :cond_8

    .line 242
    invoke-virtual {v2, v8, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v10

    if-eqz v10, :cond_4

    and-int/lit8 v10, v9, 0x1

    if-ne v10, v1, :cond_3

    add-int/lit8 v9, v9, 0x1

    .line 247
    :cond_3
    aget v10, p1, v9

    add-int/2addr v10, v1

    aput v10, p1, v9

    goto :goto_3

    :cond_4
    and-int/lit8 v10, v9, 0x1

    if-nez v10, :cond_7

    const/4 v10, 0x4

    if-ne v9, v10, :cond_6

    .line 251
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->foundPatternCross([I)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {p0, p1, v7, v8}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->handlePossibleCenter([III)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 254
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->doClearCounts([I)V

    move v9, v0

    goto :goto_3

    .line 256
    :cond_5
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->doShiftCounts2([I)V

    move v9, v6

    goto :goto_3

    :cond_6
    add-int/lit8 v9, v9, 0x1

    .line 260
    aget v10, p1, v9

    add-int/2addr v10, v1

    aput v10, p1, v9

    goto :goto_3

    .line 263
    :cond_7
    aget v10, p1, v9

    add-int/2addr v10, v1

    aput v10, p1, v9

    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 268
    :cond_8
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->foundPatternCross([I)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 269
    invoke-virtual {p0, p1, v7, v4}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->handlePossibleCenter([III)Z

    :cond_9
    add-int/2addr v7, v5

    goto :goto_1

    .line 272
    :cond_a
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->selectMultipleBestPatterns()[[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object p1

    .line 273
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 274
    array-length v2, p1

    :goto_4
    if-ge v0, v2, :cond_b

    aget-object v3, p1, v0

    .line 275
    invoke-static {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->orderBestPatterns([Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    .line 276
    new-instance v4, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    invoke-direct {v4, v3}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;-><init>([Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 279
    :cond_b
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 280
    sget-object p1, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    return-object p1

    .line 282
    :cond_c
    sget-object p1, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    invoke-interface {v1, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    return-object p1
.end method
