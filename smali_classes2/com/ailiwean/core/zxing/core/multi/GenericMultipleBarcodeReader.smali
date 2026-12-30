.class public final Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;
.super Ljava/lang/Object;
.source "GenericMultipleBarcodeReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/multi/MultipleBarcodeReader;


# static fields
.field static final EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/Result;

.field private static final MAX_DEPTH:I = 0x4

.field private static final MIN_DIMENSION_TO_RECUR:I = 0x64


# instance fields
.field private final delegate:Lcom/ailiwean/core/zxing/core/Reader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 50
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/Result;

    sput-object v0, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/Result;

    return-void
.end method

.method public constructor <init>(Lcom/ailiwean/core/zxing/core/Reader;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    return-void
.end method

.method private doDecodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;",
            "Ljava/util/List<",
            "Lcom/ailiwean/core/zxing/core/Result;",
            ">;III)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    const/4 v1, 0x4

    if-le v10, v1, :cond_0

    return-void

    :cond_0
    move-object/from16 v11, p0

    .line 86
    :try_start_0
    iget-object v1, v11, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    move-object/from16 v12, p2

    invoke-interface {v1, v0, v12}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ailiwean/core/zxing/core/Result;

    .line 92
    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v13, p3

    goto :goto_0

    .line 98
    :cond_2
    invoke-static {v1, v8, v9}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->translateResultPoints(Lcom/ailiwean/core/zxing/core/Result;II)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v2

    move-object/from16 v13, p3

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    :goto_0
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 101
    array-length v2, v1

    if-nez v2, :cond_3

    goto/16 :goto_4

    .line 104
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getWidth()I

    move-result v14

    .line 105
    invoke-virtual/range {p1 .. p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getHeight()I

    move-result v15

    int-to-float v2, v14

    int-to-float v3, v15

    .line 110
    array-length v4, v1

    const/4 v5, 0x0

    move v6, v3

    move v3, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v4, :cond_9

    aget-object v17, v1, v7

    if-nez v17, :cond_4

    goto :goto_2

    .line 114
    :cond_4
    invoke-virtual/range {v17 .. v17}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v18

    .line 115
    invoke-virtual/range {v17 .. v17}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v17

    cmpg-float v19, v18, v2

    if-gez v19, :cond_5

    move/from16 v2, v18

    :cond_5
    cmpg-float v19, v17, v6

    if-gez v19, :cond_6

    move/from16 v6, v17

    :cond_6
    cmpl-float v19, v18, v5

    if-lez v19, :cond_7

    move/from16 v5, v18

    :cond_7
    cmpl-float v18, v17, v3

    if-lez v18, :cond_8

    move/from16 v3, v17

    :cond_8
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_9
    const/high16 v17, 0x42c80000    # 100.0f

    cmpl-float v1, v2, v17

    if-lez v1, :cond_a

    float-to-int v1, v2

    const/4 v7, 0x0

    .line 132
    invoke-virtual {v0, v7, v7, v1, v15}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v2

    add-int/lit8 v16, v10, 0x1

    move-object/from16 v1, p0

    move v4, v3

    move-object/from16 v3, p2

    move v11, v4

    move-object/from16 v4, p3

    move v12, v5

    move/from16 v5, p4

    move v13, v6

    move/from16 v6, p5

    move v9, v7

    move/from16 v7, v16

    invoke-direct/range {v1 .. v7}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V

    goto :goto_3

    :cond_a
    move v11, v3

    move v12, v5

    move v13, v6

    const/4 v9, 0x0

    :goto_3
    cmpl-float v1, v13, v17

    if-lez v1, :cond_b

    float-to-int v1, v13

    .line 139
    invoke-virtual {v0, v9, v9, v14, v1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v2

    add-int/lit8 v7, v10, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V

    :cond_b
    add-int/lit8 v1, v14, -0x64

    int-to-float v1, v1

    cmpg-float v1, v12, v1

    if-gez v1, :cond_c

    float-to-int v1, v12

    sub-int v2, v14, v1

    .line 146
    invoke-virtual {v0, v1, v9, v2, v15}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v2

    add-int v5, v8, v1

    add-int/lit8 v7, v10, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V

    :cond_c
    add-int/lit8 v1, v15, -0x64

    int-to-float v1, v1

    cmpg-float v1, v11, v1

    if-gez v1, :cond_d

    float-to-int v1, v11

    sub-int/2addr v15, v1

    .line 153
    invoke-virtual {v0, v9, v1, v14, v15}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v2

    add-int v5, p5, v1

    add-int/lit8 v6, v10, 0x1

    move-object/from16 v0, p0

    move-object v1, v2

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V

    :catch_0
    :cond_d
    :goto_4
    return-void
.end method

.method private static translateResultPoints(Lcom/ailiwean/core/zxing/core/Result;II)Lcom/ailiwean/core/zxing/core/Result;
    .locals 10

    .line 161
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p0

    .line 165
    :cond_0
    array-length v1, v0

    new-array v6, v1, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    const/4 v1, 0x0

    .line 166
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 167
    aget-object v2, v0, v1

    if-eqz v2, :cond_1

    .line 169
    new-instance v3, Lcom/ailiwean/core/zxing/core/ResultPoint;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v4

    int-to-float v5, p1

    add-float/2addr v4, v5

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v2

    int-to-float v5, p2

    add-float/2addr v2, v5

    invoke-direct {v3, v4, v2}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    aput-object v3, v6, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 172
    :cond_2
    new-instance p1, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v3

    .line 173
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getRawBytes()[B

    move-result-object v4

    .line 174
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getNumBits()I

    move-result v5

    .line 176
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move-result-object v7

    .line 177
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getTimestamp()J

    move-result-wide v8

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[BI[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;J)V

    .line 178
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getResultMetadata()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/ailiwean/core/zxing/core/Result;->putAllMetadata(Ljava/util/Map;)V

    return-object p1
.end method


# virtual methods
.method public decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)[Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/Result;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)[",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 66
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, v7

    .line 67
    invoke-direct/range {v0 .. v6}, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V

    .line 68
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 71
    sget-object p1, Lcom/ailiwean/core/zxing/core/multi/GenericMultipleBarcodeReader;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/Result;

    invoke-interface {v7, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ailiwean/core/zxing/core/Result;

    return-object p1

    .line 69
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method
