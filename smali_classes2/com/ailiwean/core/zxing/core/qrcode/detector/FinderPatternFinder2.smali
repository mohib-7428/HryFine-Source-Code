.class Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;
.super Ljava/lang/Object;
.source "FinderPatternFinder2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;
    }
.end annotation


# static fields
.field private static final CENTER_QUORUM:I = 0x2

.field protected static final MAX_MODULES:I = 0x61

.field protected static final MIN_SKIP:I = 0x3

.field private static final moduleComparator:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;


# instance fields
.field private final clearStateCount:[I

.field private final crossCheckStateCount:[I

.field private hasSkipped:Z

.field private final image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

.field private final possibleCenters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;",
            ">;"
        }
    .end annotation
.end field

.field private final resultPointCallback:Lcom/ailiwean/core/zxing/core/ResultPointCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;-><init>(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$1;)V

    sput-object v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->moduleComparator:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;

    return-void
.end method

.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPointCallback;)V

    return-void
.end method

.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPointCallback;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 50
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    const/4 p1, 0x5

    .line 51
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->crossCheckStateCount:[I

    .line 52
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearStateCount:[I

    .line 53
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->resultPointCallback:Lcom/ailiwean/core/zxing/core/ResultPointCallback;

    return-void
.end method

.method private static centerFromEnd([II)F
    .locals 1

    const/4 v0, 0x4

    .line 189
    aget v0, p0, v0

    sub-int/2addr p1, v0

    const/4 v0, 0x3

    aget v0, p0, v0

    sub-int/2addr p1, v0

    int-to-float p1, p1

    const/4 v0, 0x2

    aget p0, p0, v0

    int-to-float p0, p0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    sub-float/2addr p1, p0

    return p1
.end method

.method private clearBlackEdgeCount([I)[I
    .locals 4

    .line 160
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doClearCopy([I)V

    .line 161
    iget-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearStateCount:[I

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x4

    aget v3, p1, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    aput v1, p1, v2

    aput v1, p1, v0

    .line 162
    iget-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearStateCount:[I

    return-object p1
.end method

.method private crossCheckDiagonal(II)Z
    .locals 10

    .line 285
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->getCrossCheckStateCount()[I

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-lt p1, v2, :cond_0

    if-lt p2, v2, :cond_0

    .line 289
    iget-object v5, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    sub-int v6, p2, v2

    sub-int v7, p1, v2

    invoke-virtual {v5, v6, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 290
    aget v5, v0, v3

    add-int/2addr v5, v4

    aput v5, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 293
    :cond_0
    aget v5, v0, v3

    if-nez v5, :cond_1

    return v1

    :cond_1
    :goto_1
    if-lt p1, v2, :cond_2

    if-lt p2, v2, :cond_2

    .line 298
    iget-object v5, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    sub-int v6, p2, v2

    sub-int v7, p1, v2

    invoke-virtual {v5, v6, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v5

    if-nez v5, :cond_2

    .line 299
    aget v5, v0, v4

    add-int/2addr v5, v4

    aput v5, v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 302
    :cond_2
    aget v5, v0, v4

    if-nez v5, :cond_3

    return v1

    :cond_3
    :goto_2
    if-lt p1, v2, :cond_4

    if-lt p2, v2, :cond_4

    .line 307
    iget-object v5, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    sub-int v6, p2, v2

    sub-int v7, p1, v2

    invoke-virtual {v5, v6, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 308
    aget v5, v0, v1

    add-int/2addr v5, v4

    aput v5, v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 311
    :cond_4
    aget v2, v0, v1

    if-nez v2, :cond_5

    return v1

    .line 315
    :cond_5
    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result v2

    .line 316
    iget-object v5, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v5

    move v6, v4

    :goto_3
    add-int v7, p1, v6

    if-ge v7, v2, :cond_6

    add-int v8, p2, v6

    if-ge v8, v5, :cond_6

    .line 320
    iget-object v9, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v9, v8, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 321
    aget v7, v0, v3

    add-int/2addr v7, v4

    aput v7, v0, v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    add-int v3, p1, v6

    const/4 v7, 0x3

    if-ge v3, v2, :cond_7

    add-int v8, p2, v6

    if-ge v8, v5, :cond_7

    .line 325
    iget-object v9, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v9, v8, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v3

    if-nez v3, :cond_7

    .line 326
    aget v3, v0, v7

    add-int/2addr v3, v4

    aput v3, v0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 329
    :cond_7
    aget v3, v0, v7

    if-nez v3, :cond_8

    return v1

    :cond_8
    :goto_5
    add-int v3, p1, v6

    const/4 v7, 0x4

    if-ge v3, v2, :cond_9

    add-int v8, p2, v6

    if-ge v8, v5, :cond_9

    .line 333
    iget-object v9, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v9, v8, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 334
    aget v3, v0, v7

    add-int/2addr v3, v4

    aput v3, v0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 338
    :cond_9
    aget p1, v0, v7

    if-eqz p1, :cond_a

    aget p2, v0, v1

    if-eqz p2, :cond_a

    .line 339
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    aput p1, v0, v7

    aput p1, v0, v1

    .line 344
    :cond_a
    aget p1, v0, v7

    if-nez p1, :cond_b

    return v1

    .line 348
    :cond_b
    invoke-static {v0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->foundPatternDiagonal([I)Z

    move-result p1

    return p1
.end method

.method private crossCheckHorizontal(IIII)F
    .locals 10

    .line 455
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 457
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v1

    .line 458
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->getCrossCheckStateCount()[I

    move-result-object v2

    move v3, p1

    :goto_0
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ltz v3, :cond_0

    .line 461
    invoke-virtual {v0, v3, p2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 462
    aget v6, v2, v4

    add-int/2addr v6, v5

    aput v6, v2, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    const/high16 v6, 0x7fc00000    # Float.NaN

    if-gez v3, :cond_1

    return v6

    :cond_1
    :goto_1
    if-ltz v3, :cond_2

    .line 469
    invoke-virtual {v0, v3, p2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v7

    if-nez v7, :cond_2

    aget v7, v2, v5

    if-gt v7, p3, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 470
    aput v7, v2, v5

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_2
    if-ltz v3, :cond_e

    .line 473
    aget v7, v2, v5

    if-le v7, p3, :cond_3

    goto/16 :goto_6

    :cond_3
    :goto_2
    const/4 v7, 0x0

    if-ltz v3, :cond_4

    .line 478
    invoke-virtual {v0, v3, p2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 479
    aget v8, v2, v7

    add-int/2addr v8, v5

    aput v8, v2, v7

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_4
    add-int/2addr p1, v5

    :goto_3
    if-ge p1, v1, :cond_5

    .line 484
    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 485
    aget v3, v2, v4

    add-int/2addr v3, v5

    aput v3, v2, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_5
    if-ne p1, v1, :cond_6

    return v6

    :cond_6
    :goto_4
    const/4 v3, 0x3

    if-ge p1, v1, :cond_7

    .line 493
    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v8

    if-nez v8, :cond_7

    aget v8, v2, v3

    if-ge v8, p3, :cond_7

    add-int/lit8 v8, v8, 0x1

    .line 494
    aput v8, v2, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_7
    if-eq p1, v1, :cond_e

    .line 497
    aget v8, v2, v3

    if-lt v8, p3, :cond_8

    goto :goto_6

    :cond_8
    :goto_5
    const/4 v8, 0x4

    if-ge p1, v1, :cond_9

    .line 502
    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 503
    aget v9, v2, v8

    add-int/2addr v9, v5

    aput v9, v2, v8

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 507
    :cond_9
    aget p2, v2, v7

    if-eqz p2, :cond_b

    aget v0, v2, v8

    if-eqz v0, :cond_b

    if-ge p2, v0, :cond_a

    sub-int v1, v0, p2

    sub-int/2addr p1, v1

    .line 511
    :cond_a
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    aput p2, v2, v8

    aput p2, v2, v7

    .line 514
    :cond_b
    aget p2, v2, v8

    if-lt p2, p3, :cond_c

    return v6

    .line 520
    :cond_c
    aget p3, v2, v7

    aget v0, v2, v5

    add-int/2addr p3, v0

    aget v0, v2, v4

    add-int/2addr p3, v0

    aget v0, v2, v3

    add-int/2addr p3, v0

    add-int/2addr p3, p2

    sub-int/2addr p3, p4

    .line 522
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p2

    mul-int/lit8 p2, p2, 0x5

    if-lt p2, p4, :cond_d

    return v6

    .line 526
    :cond_d
    invoke-static {v2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->foundPatternCross([I)Z

    move-result p2

    if-eqz p2, :cond_e

    invoke-static {v2, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->centerFromEnd([II)F

    move-result v6

    :cond_e
    :goto_6
    return v6
.end method

.method private crossCheckVertical(IIII)F
    .locals 10

    .line 364
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 366
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result v1

    .line 367
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->getCrossCheckStateCount()[I

    move-result-object v2

    move v3, p1

    :goto_0
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ltz v3, :cond_0

    .line 371
    invoke-virtual {v0, p2, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 372
    aget v6, v2, v4

    add-int/2addr v6, v5

    aput v6, v2, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    const/high16 v6, 0x7fc00000    # Float.NaN

    if-gez v3, :cond_1

    return v6

    :cond_1
    :goto_1
    if-ltz v3, :cond_2

    .line 380
    invoke-virtual {v0, p2, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v7

    if-nez v7, :cond_2

    aget v7, v2, v5

    if-gt v7, p3, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 381
    aput v7, v2, v5

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_2
    if-ltz v3, :cond_e

    .line 385
    aget v7, v2, v5

    if-le v7, p3, :cond_3

    goto/16 :goto_6

    :cond_3
    :goto_2
    const/4 v7, 0x0

    if-ltz v3, :cond_4

    .line 390
    invoke-virtual {v0, p2, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 391
    aget v8, v2, v7

    add-int/2addr v8, v5

    aput v8, v2, v7

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_4
    add-int/2addr p1, v5

    :goto_3
    if-ge p1, v1, :cond_5

    .line 401
    invoke-virtual {v0, p2, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 402
    aget v3, v2, v4

    add-int/2addr v3, v5

    aput v3, v2, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_5
    if-ne p1, v1, :cond_6

    return v6

    :cond_6
    :goto_4
    const/4 v3, 0x3

    if-ge p1, v1, :cond_7

    .line 411
    invoke-virtual {v0, p2, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v8

    if-nez v8, :cond_7

    aget v8, v2, v3

    if-ge v8, p3, :cond_7

    add-int/lit8 v8, v8, 0x1

    .line 412
    aput v8, v2, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_7
    if-eq p1, v1, :cond_e

    .line 415
    aget v8, v2, v3

    if-lt v8, p3, :cond_8

    goto :goto_6

    :cond_8
    :goto_5
    const/4 v8, 0x4

    if-ge p1, v1, :cond_9

    .line 420
    invoke-virtual {v0, p2, p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 421
    aget v9, v2, v8

    add-int/2addr v9, v5

    aput v9, v2, v8

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 425
    :cond_9
    aget p2, v2, v7

    if-eqz p2, :cond_b

    aget v0, v2, v8

    if-eqz v0, :cond_b

    if-ge p2, v0, :cond_a

    sub-int v1, v0, p2

    sub-int/2addr p1, v1

    .line 430
    :cond_a
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    aput p2, v2, v8

    aput p2, v2, v7

    .line 433
    :cond_b
    aget p2, v2, v8

    if-lt p2, p3, :cond_c

    return v6

    .line 439
    :cond_c
    aget p3, v2, v7

    aget v0, v2, v5

    add-int/2addr p3, v0

    aget v0, v2, v4

    add-int/2addr p3, v0

    aget v0, v2, v3

    add-int/2addr p3, v0

    add-int/2addr p3, p2

    sub-int/2addr p3, p4

    .line 441
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p2

    mul-int/lit8 p2, p2, 0x5

    mul-int/2addr p4, v4

    if-lt p2, p4, :cond_d

    return v6

    .line 445
    :cond_d
    invoke-static {v2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->foundPatternCross([I)Z

    move-result p2

    if-eqz p2, :cond_e

    invoke-static {v2, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->centerFromEnd([II)F

    move-result v6

    :cond_e
    :goto_6
    return v6
.end method

.method private doClearCopy([I)V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearStateCount:[I

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method protected static doClearCounts([I)V
    .locals 1

    const/4 v0, 0x0

    .line 264
    invoke-static {p0, v0}, Ljava/util/Arrays;->fill([II)V

    return-void
.end method

.method protected static doShiftCounts2([I)V
    .locals 6

    const/4 v0, 0x2

    .line 268
    aget v1, p0, v0

    const/4 v2, 0x0

    aput v1, p0, v2

    const/4 v1, 0x3

    .line 269
    aget v3, p0, v1

    const/4 v4, 0x1

    aput v3, p0, v4

    const/4 v3, 0x4

    .line 270
    aget v5, p0, v3

    aput v5, p0, v0

    .line 271
    aput v4, p0, v1

    .line 272
    aput v2, p0, v3

    return-void
.end method

.method private findRowSkip()I
    .locals 7

    .line 600
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    return v1

    .line 605
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 606
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getCount()I

    move-result v5

    const/4 v6, 0x2

    if-lt v5, v6, :cond_1

    if-nez v3, :cond_2

    move-object v3, v4

    goto :goto_0

    .line 615
    :cond_2
    iput-boolean v2, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->hasSkipped:Z

    .line 616
    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v0

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 617
    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v1

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    div-int/2addr v0, v6

    return v0

    :cond_3
    return v1
.end method

.method protected static foundPatternCross([I)Z
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    if-ge v1, v3, :cond_1

    .line 199
    aget v3, p0, v1

    if-nez v3, :cond_0

    return v0

    :cond_0
    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0xe

    if-ge v2, v1, :cond_2

    return v0

    :cond_2
    int-to-float v1, v2

    const/high16 v2, 0x40e00000    # 7.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    .line 212
    aget v3, p0, v0

    int-to-float v3, v3

    sub-float v3, v1, v3

    .line 213
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v2

    if-gez v3, :cond_3

    const/4 v3, 0x1

    aget v4, p0, v3

    int-to-float v4, v4

    sub-float v4, v1, v4

    .line 214
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gez v4, :cond_3

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v5, v1, v4

    const/4 v6, 0x2

    aget v6, p0, v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 215
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    mul-float/2addr v4, v2

    cmpg-float v4, v5, v4

    if-gez v4, :cond_3

    const/4 v4, 0x3

    aget v4, p0, v4

    int-to-float v4, v4

    sub-float v4, v1, v4

    .line 216
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gez v4, :cond_3

    const/4 v4, 0x4

    aget p0, p0, v4

    int-to-float p0, p0

    sub-float/2addr v1, p0

    .line 217
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v2

    if-gez p0, :cond_3

    move v0, v3

    :cond_3
    return v0
.end method

.method protected static foundPatternDiagonal([I)Z
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    if-ge v1, v3, :cond_1

    .line 228
    aget v3, p0, v1

    if-nez v3, :cond_0

    return v0

    :cond_0
    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0xe

    if-ge v2, v1, :cond_2

    return v0

    :cond_2
    int-to-float v1, v2

    const/high16 v2, 0x40e00000    # 7.0f

    div-float/2addr v1, v2

    const v2, 0x3faa9fbe    # 1.333f

    div-float v2, v1, v2

    .line 240
    aget v3, p0, v0

    int-to-float v3, v3

    sub-float v3, v1, v3

    .line 241
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v2

    if-gez v3, :cond_3

    const/4 v3, 0x1

    aget v4, p0, v3

    int-to-float v4, v4

    sub-float v4, v1, v4

    .line 242
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gez v4, :cond_3

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v5, v1, v4

    const/4 v6, 0x2

    aget v6, p0, v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 243
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    mul-float/2addr v4, v2

    cmpg-float v4, v5, v4

    if-gez v4, :cond_3

    const/4 v4, 0x3

    aget v4, p0, v4

    int-to-float v4, v4

    sub-float v4, v1, v4

    .line 244
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gez v4, :cond_3

    const/4 v4, 0x4

    aget p0, p0, v4

    int-to-float p0, p0

    sub-float/2addr v1, p0

    .line 245
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v2

    if-gez p0, :cond_3

    move v0, v3

    :cond_3
    return v0
.end method

.method private getBlackEdgeOffset([I)I
    .locals 4

    const/4 v0, 0x0

    .line 176
    aget v1, p1, v0

    int-to-float v2, v1

    const/4 v3, 0x4

    aget p1, p1, v3

    int-to-float v3, p1

    div-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_0

    int-to-float v2, v1

    int-to-float v3, p1

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    :cond_0
    if-le p1, v1, :cond_1

    sub-int/2addr p1, v1

    return p1

    :cond_1
    return v0
.end method

.method private getCrossCheckStateCount()[I
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->crossCheckStateCount:[I

    invoke-static {v0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doClearCounts([I)V

    .line 250
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->crossCheckStateCount:[I

    return-object v0
.end method

.method private haveMultiplyConfirmedCenters()Z
    .locals 9

    .line 632
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 633
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    move v5, v3

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 634
    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getCount()I

    move-result v7

    const/4 v8, 0x2

    if-lt v7, v8, :cond_0

    add-int/lit8 v4, v4, 0x1

    .line 636
    invoke-virtual {v6}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v6

    add-float/2addr v5, v6

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ge v4, v1, :cond_2

    return v2

    :cond_2
    int-to-float v0, v0

    div-float v0, v5, v0

    .line 648
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 649
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v4

    sub-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    add-float/2addr v3, v4

    goto :goto_1

    :cond_3
    const v0, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v0

    cmpg-float v0, v3, v5

    if-gtz v0, :cond_4

    const/4 v2, 0x1

    :cond_4
    return v2
.end method

.method private selectBestPatterns()[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 670
    iget-object v1, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_b

    .line 677
    iget-object v1, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    sget-object v3, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->moduleComparator:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;

    invoke-interface {v1, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 681
    new-array v1, v2, [Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    const/4 v2, 0x0

    move v5, v2

    const-wide v6, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 683
    :cond_0
    iget-object v8, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x2

    sub-int/2addr v8, v9

    if-ge v5, v8, :cond_9

    .line 684
    iget-object v8, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 685
    invoke-virtual {v8}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v10

    add-int/lit8 v5, v5, 0x1

    move v11, v5

    .line 687
    :cond_1
    iget-object v12, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    const/4 v13, 0x1

    sub-int/2addr v12, v13

    if-ge v11, v12, :cond_0

    .line 688
    iget-object v12, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 689
    invoke-static {v8, v12}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->squaredDistance(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)D

    move-result-wide v14

    add-int/lit8 v11, v11, 0x1

    move v3, v11

    .line 691
    :goto_0
    iget-object v4, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 692
    iget-object v4, v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 693
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result v16

    const v17, 0x3fb33333    # 1.4f

    mul-float v17, v17, v10

    cmpl-float v16, v16, v17

    if-lez v16, :cond_2

    goto :goto_4

    .line 700
    :cond_2
    invoke-static {v12, v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->squaredDistance(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)D

    move-result-wide v16

    .line 701
    invoke-static {v8, v4}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->squaredDistance(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)D

    move-result-wide v18

    cmpg-double v20, v14, v16

    if-gez v20, :cond_5

    cmpl-double v20, v16, v18

    if-lez v20, :cond_4

    cmpg-double v20, v14, v18

    if-gez v20, :cond_3

    move-wide/from16 v20, v14

    goto :goto_3

    :cond_3
    move-wide/from16 v20, v18

    goto :goto_1

    :cond_4
    move-wide/from16 v20, v14

    move-wide/from16 v24, v16

    move-wide/from16 v16, v18

    move-wide/from16 v18, v24

    goto :goto_3

    :cond_5
    cmpg-double v20, v16, v18

    if-gez v20, :cond_7

    cmpg-double v20, v14, v18

    if-gez v20, :cond_6

    move-wide/from16 v20, v16

    move-wide/from16 v16, v18

    :goto_1
    move-wide/from16 v18, v14

    goto :goto_3

    :cond_6
    move-wide/from16 v20, v16

    goto :goto_2

    :cond_7
    move-wide/from16 v20, v18

    move-wide/from16 v18, v16

    :goto_2
    move-wide/from16 v16, v14

    :goto_3
    const-wide/high16 v22, 0x4000000000000000L    # 2.0

    mul-double v18, v18, v22

    sub-double v18, v16, v18

    .line 741
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->abs(D)D

    move-result-wide v18

    mul-double v20, v20, v22

    sub-double v16, v16, v20

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->abs(D)D

    move-result-wide v16

    add-double v18, v18, v16

    cmpg-double v16, v18, v6

    if-gez v16, :cond_8

    .line 744
    aput-object v8, v1, v2

    .line 745
    aput-object v12, v1, v13

    .line 746
    aput-object v4, v1, v9

    move-wide/from16 v6, v18

    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_9
    const-wide v3, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpl-double v2, v6, v3

    if-eqz v2, :cond_a

    return-object v1

    .line 752
    :cond_a
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object v1

    throw v1

    .line 673
    :cond_b
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object v1

    throw v1
.end method

.method private static squaredDistance(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)D
    .locals 2

    .line 658
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    .line 659
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getY()F

    move-result p0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getY()F

    move-result p1

    sub-float/2addr p0, p1

    float-to-double p0, p0

    mul-double/2addr v0, v0

    mul-double/2addr p0, p0

    add-double/2addr v0, p0

    return-wide v0
.end method


# virtual methods
.method protected final clearCounts([I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 255
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doClearCounts([I)V

    return-void
.end method

.method final find(Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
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

    .line 65
    sget-object v2, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 66
    :goto_0
    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result v2

    .line 67
    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v3

    mul-int/lit8 v4, v2, 0x3

    .line 74
    div-int/lit16 v4, v4, 0x184

    const/4 v5, 0x3

    if-lt v4, v5, :cond_1

    if-eqz p1, :cond_2

    :cond_1
    move v4, v5

    :cond_2
    const/4 p1, 0x5

    .line 80
    new-array p1, p1, [I

    add-int/lit8 v6, v4, -0x1

    move v7, v0

    :goto_1
    if-ge v6, v2, :cond_d

    if-nez v7, :cond_d

    .line 83
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doClearCounts([I)V

    move v8, v0

    move v9, v8

    :goto_2
    if-ge v8, v3, :cond_b

    .line 86
    iget-object v10, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-virtual {v10, v8, v6}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v10

    if-eqz v10, :cond_4

    and-int/lit8 v10, v9, 0x1

    if-ne v10, v1, :cond_3

    add-int/lit8 v9, v9, 0x1

    .line 91
    :cond_3
    aget v10, p1, v9

    add-int/2addr v10, v1

    aput v10, p1, v9

    goto :goto_5

    :cond_4
    and-int/lit8 v10, v9, 0x1

    if-nez v10, :cond_a

    const/4 v10, 0x4

    if-ne v9, v10, :cond_9

    .line 96
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearBlackEdgeCount([I)[I

    move-result-object v9

    invoke-static {v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->foundPatternCross([I)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 97
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearBlackEdgeCount([I)[I

    move-result-object v9

    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->getBlackEdgeOffset([I)I

    move-result v10

    sub-int v10, v8, v10

    invoke-virtual {p0, v9, v6, v10}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->handlePossibleCenter([III)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 102
    iget-boolean v4, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->hasSkipped:Z

    const/4 v9, 0x2

    if-eqz v4, :cond_5

    .line 103
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->haveMultiplyConfirmedCenters()Z

    move-result v7

    goto :goto_3

    .line 105
    :cond_5
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->findRowSkip()I

    move-result v4

    .line 106
    aget v10, p1, v9

    if-le v4, v10, :cond_6

    sub-int/2addr v4, v10

    sub-int/2addr v4, v9

    add-int/2addr v6, v4

    add-int/lit8 v8, v3, -0x1

    .line 125
    :cond_6
    :goto_3
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doClearCounts([I)V

    move v4, v9

    move v9, v0

    goto :goto_5

    .line 119
    :cond_7
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doShiftCounts2([I)V

    goto :goto_4

    .line 127
    :cond_8
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doShiftCounts2([I)V

    :goto_4
    move v9, v5

    goto :goto_5

    :cond_9
    add-int/lit8 v9, v9, 0x1

    .line 131
    aget v10, p1, v9

    add-int/2addr v10, v1

    aput v10, p1, v9

    goto :goto_5

    .line 134
    :cond_a
    aget v10, p1, v9

    add-int/2addr v10, v1

    aput v10, p1, v9

    :goto_5
    add-int/2addr v8, v1

    goto :goto_2

    .line 138
    :cond_b
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearBlackEdgeCount([I)[I

    move-result-object v8

    invoke-static {v8}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->foundPatternCross([I)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 139
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->clearBlackEdgeCount([I)[I

    move-result-object v8

    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->getBlackEdgeOffset([I)I

    move-result v9

    sub-int v9, v3, v9

    invoke-virtual {p0, v8, v6, v9}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->handlePossibleCenter([III)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 141
    aget v4, p1, v0

    .line 142
    iget-boolean v8, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->hasSkipped:Z

    if-eqz v8, :cond_c

    .line 144
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->haveMultiplyConfirmedCenters()Z

    move-result v7

    :cond_c
    add-int/2addr v6, v4

    goto/16 :goto_1

    .line 149
    :cond_d
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->selectBestPatterns()[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object p1

    .line 150
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->orderBestPatterns([Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    .line 151
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;-><init>([Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)V

    return-object v0
.end method

.method protected final getImage()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->image:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v0
.end method

.method protected final getPossibleCenters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    return-object v0
.end method

.method protected final handlePossibleCenter([III)Z
    .locals 5

    const/4 v0, 0x0

    .line 562
    aget v1, p1, v0

    const/4 v2, 0x1

    aget v3, p1, v2

    add-int/2addr v1, v3

    const/4 v3, 0x2

    aget v4, p1, v3

    add-int/2addr v1, v4

    const/4 v4, 0x3

    aget v4, p1, v4

    add-int/2addr v1, v4

    const/4 v4, 0x4

    aget v4, p1, v4

    add-int/2addr v1, v4

    .line 564
    invoke-static {p1, p3}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->centerFromEnd([II)F

    move-result p3

    float-to-int p3, p3

    .line 565
    aget v4, p1, v3

    invoke-direct {p0, p2, p3, v4, v1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->crossCheckVertical(IIII)F

    move-result p2

    .line 566
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_3

    float-to-int v4, p2

    .line 568
    aget p1, p1, v3

    invoke-direct {p0, p3, v4, p1, v1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->crossCheckHorizontal(IIII)F

    move-result p1

    .line 569
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_3

    float-to-int p3, p1

    invoke-direct {p0, v4, p3}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->crossCheckDiagonal(II)Z

    move-result p3

    if-eqz p3, :cond_3

    int-to-float p3, v1

    const/high16 v1, 0x40e00000    # 7.0f

    div-float/2addr p3, v1

    .line 572
    :goto_0
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 573
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    .line 575
    invoke-virtual {v1, p3, p2, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->aboutEquals(FFF)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 576
    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-virtual {v1, p2, p1, p3}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->combineEstimate(FFF)Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    move-result-object p1

    invoke-interface {v3, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 582
    :cond_1
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    invoke-direct {v0, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;-><init>(FFF)V

    .line 583
    iget-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->possibleCenters:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 584
    iget-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->resultPointCallback:Lcom/ailiwean/core/zxing/core/ResultPointCallback;

    if-eqz p1, :cond_2

    .line 585
    invoke-interface {p1, v0}, Lcom/ailiwean/core/zxing/core/ResultPointCallback;->foundPossibleResultPoint(Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    :cond_2
    :goto_1
    return v2

    :cond_3
    return v0
.end method

.method protected final handlePossibleCenter([IIIZ)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 541
    invoke-virtual {p0, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->handlePossibleCenter([III)Z

    move-result p1

    return p1
.end method

.method protected final shiftCounts2([I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 260
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;->doShiftCounts2([I)V

    return-void
.end method
