.class public abstract Lcom/ailiwean/core/zxing/core/oned/OneDReader;
.super Ljava/lang/Object;
.source "OneDReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private doDecode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    move-object/from16 v0, p2

    .line 108
    invoke-virtual/range {p1 .. p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getWidth()I

    move-result v1

    .line 109
    invoke-virtual/range {p1 .. p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getHeight()I

    move-result v2

    .line 110
    new-instance v3, Lcom/ailiwean/core/zxing/core/common/BitArray;

    invoke-direct {v3, v1}, Lcom/ailiwean/core/zxing/core/common/BitArray;-><init>(I)V

    const/4 v5, 0x1

    if-eqz v0, :cond_0

    .line 112
    sget-object v6, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    if-eqz v6, :cond_1

    const/16 v7, 0x8

    goto :goto_1

    :cond_1
    const/4 v7, 0x5

    :goto_1
    shr-int v7, v2, v7

    .line 113
    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    if-eqz v6, :cond_2

    move v6, v2

    goto :goto_2

    :cond_2
    const/16 v6, 0xf

    .line 121
    :goto_2
    div-int/lit8 v8, v2, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_3
    if-ge v10, v6, :cond_b

    add-int/lit8 v13, v10, 0x1

    .line 128
    div-int/lit8 v14, v13, 0x2

    and-int/lit8 v10, v10, 0x1

    if-nez v10, :cond_3

    goto :goto_4

    :cond_3
    neg-int v14, v14

    :goto_4
    mul-int/2addr v14, v7

    add-int/2addr v14, v8

    if-ltz v14, :cond_b

    if-ge v14, v2, :cond_b

    move-object/from16 v10, p1

    .line 138
    :try_start_0
    invoke-virtual {v10, v14, v3}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackRow(ILcom/ailiwean/core/zxing/core/common/BitArray;)Lcom/ailiwean/core/zxing/core/common/BitArray;

    move-result-object v3
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_7

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_5
    const/4 v9, 0x2

    if-ge v15, v9, :cond_7

    if-ne v15, v5, :cond_4

    .line 147
    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/common/BitArray;->reverse()V

    if-eqz v0, :cond_4

    .line 152
    sget-object v9, Lcom/ailiwean/core/zxing/core/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 153
    new-instance v9, Ljava/util/EnumMap;

    const-class v4, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v9, v4}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 154
    invoke-interface {v9, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 155
    sget-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v9, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v4, p0

    move-object v0, v9

    goto :goto_6

    :cond_4
    move-object/from16 v4, p0

    .line 161
    :goto_6
    :try_start_1
    invoke-virtual {v4, v14, v3, v0}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;->decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v9
    :try_end_1
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_1 .. :try_end_1} :catch_5

    if-ne v15, v5, :cond_6

    .line 165
    :try_start_2
    sget-object v5, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ORIENTATION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;
    :try_end_2
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_2 .. :try_end_2} :catch_3

    const/16 v18, 0xb4

    move-object/from16 p2, v0

    :try_start_3
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v9, v5, v0}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 167
    invoke-virtual {v9}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 169
    new-instance v5, Lcom/ailiwean/core/zxing/core/ResultPoint;
    :try_end_3
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_3 .. :try_end_3} :catch_4

    move/from16 v18, v2

    int-to-float v2, v1

    const/16 v17, 0x0

    :try_start_4
    aget-object v19, v0, v17

    invoke-virtual/range {v19 .. v19}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v19
    :try_end_4
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_4 .. :try_end_4} :catch_0

    sub-float v19, v2, v19

    const/high16 v20, 0x3f800000    # 1.0f

    move/from16 v21, v1

    sub-float v1, v19, v20

    :try_start_5
    aget-object v19, v0, v17
    :try_end_5
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_5 .. :try_end_5} :catch_1

    move-object/from16 v22, v3

    :try_start_6
    invoke-virtual/range {v19 .. v19}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v3

    invoke-direct {v5, v1, v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    aput-object v5, v0, v17

    .line 170
    new-instance v1, Lcom/ailiwean/core/zxing/core/ResultPoint;
    :try_end_6
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_6 .. :try_end_6} :catch_2

    const/4 v5, 0x1

    :try_start_7
    aget-object v3, v0, v5

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    sub-float v2, v2, v20

    aget-object v3, v0, v5

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    aput-object v1, v0, v5
    :try_end_7
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_8

    :catch_0
    move/from16 v21, v1

    :catch_1
    move-object/from16 v22, v3

    :catch_2
    const/4 v5, 0x1

    goto :goto_a

    :cond_5
    move/from16 v21, v1

    move/from16 v18, v2

    move-object/from16 v22, v3

    const/4 v5, 0x1

    goto :goto_7

    :catch_3
    move-object/from16 p2, v0

    :catch_4
    move/from16 v21, v1

    move/from16 v18, v2

    move-object/from16 v22, v3

    const/4 v5, 0x1

    goto :goto_9

    :cond_6
    move-object/from16 p2, v0

    move/from16 v21, v1

    move/from16 v18, v2

    move-object/from16 v22, v3

    :goto_7
    const/16 v17, 0x0

    :goto_8
    move-object/from16 v16, v9

    goto :goto_a

    :catch_5
    move-object/from16 p2, v0

    move/from16 v21, v1

    move/from16 v18, v2

    move-object/from16 v22, v3

    :goto_9
    const/16 v17, 0x0

    :catch_6
    :goto_a
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p2

    move/from16 v2, v18

    move/from16 v1, v21

    move-object/from16 v3, v22

    goto/16 :goto_5

    :cond_7
    move-object/from16 v4, p0

    move/from16 v21, v1

    move/from16 v18, v2

    move-object/from16 v22, v3

    const/16 v17, 0x0

    if-eqz v12, :cond_8

    if-eqz v16, :cond_8

    .line 180
    invoke-virtual {v12}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v16 .. v16}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v12, v16

    goto :goto_b

    :cond_8
    if-eqz v16, :cond_9

    move-object/from16 v12, v16

    move/from16 v11, v17

    :cond_9
    :goto_b
    const/4 v1, 0x3

    if-le v11, v1, :cond_a

    return-object v12

    :cond_a
    move-object/from16 v3, v22

    goto :goto_c

    :catch_7
    move-object/from16 v4, p0

    move/from16 v21, v1

    move/from16 v18, v2

    const/16 v17, 0x0

    :goto_c
    move v10, v13

    move/from16 v2, v18

    move/from16 v1, v21

    goto/16 :goto_3

    :cond_b
    move-object/from16 v4, p0

    .line 191
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object v0

    throw v0
.end method

.method protected static patternMatchVariance([I[IF)F
    .locals 9

    .line 269
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, v0, :cond_0

    .line 273
    aget v5, p0, v2

    add-int/2addr v3, v5

    .line 274
    aget v5, p1, v2

    add-int/2addr v4, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/high16 v2, 0x7f800000    # Float.POSITIVE_INFINITY

    if-ge v3, v4, :cond_1

    return v2

    :cond_1
    int-to-float v3, v3

    int-to-float v4, v4

    div-float v4, v3, v4

    mul-float/2addr p2, v4

    const/4 v5, 0x0

    :goto_1
    if-ge v1, v0, :cond_4

    .line 287
    aget v6, p0, v1

    .line 288
    aget v7, p1, v1

    int-to-float v7, v7

    mul-float/2addr v7, v4

    int-to-float v6, v6

    cmpl-float v8, v6, v7

    if-lez v8, :cond_2

    sub-float/2addr v6, v7

    goto :goto_2

    :cond_2
    sub-float v6, v7, v6

    :goto_2
    cmpl-float v7, v6, p2

    if-lez v7, :cond_3

    return v2

    :cond_3
    add-float/2addr v5, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    div-float/2addr v5, v3

    return v5
.end method

.method protected static recordPattern(Lcom/ailiwean/core/zxing/core/common/BitArray;I[I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 210
    array-length v0, p2

    const/4 v1, 0x0

    .line 211
    invoke-static {p2, v1, v0, v1}, Ljava/util/Arrays;->fill([IIII)V

    .line 212
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitArray;->getSize()I

    move-result v2

    if-ge p1, v2, :cond_5

    .line 216
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/common/BitArray;->get(I)Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    :goto_0
    if-ge p1, v2, :cond_2

    .line 220
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/common/BitArray;->get(I)Z

    move-result v5

    if-eq v5, v3, :cond_0

    .line 221
    aget v5, p2, v1

    add-int/2addr v5, v4

    aput v5, p2, v1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    if-ne v1, v0, :cond_1

    goto :goto_2

    .line 226
    :cond_1
    aput v4, p2, v1

    xor-int/lit8 v3, v3, 0x1

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    if-eq v1, v0, :cond_4

    sub-int/2addr v0, v4

    if-ne v1, v0, :cond_3

    if-ne p1, v2, :cond_3

    goto :goto_3

    .line 235
    :cond_3
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    :cond_4
    :goto_3
    return-void

    .line 214
    :cond_5
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0
.end method

.method protected static recordPatternInReverse(Lcom/ailiwean/core/zxing/core/common/BitArray;I[I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 242
    array-length v0, p2

    .line 243
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/common/BitArray;->get(I)Z

    move-result v1

    :cond_0
    :goto_0
    if-lez p1, :cond_1

    if-ltz v0, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 245
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/common/BitArray;->get(I)Z

    move-result v2

    if-eq v2, v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    xor-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-gez v0, :cond_2

    add-int/lit8 p1, p1, 0x1

    .line 253
    invoke-static {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;->recordPattern(Lcom/ailiwean/core/zxing/core/common/BitArray;I[I)V

    return-void

    .line 251
    :cond_2
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 57
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;->doDecode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    if-eqz p2, :cond_2

    .line 59
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 60
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->isRotateSupported()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 61
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object p1

    .line 62
    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;->doDecode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p2

    .line 64
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/Result;->getResultMetadata()Ljava/util/Map;

    move-result-object v0

    const/16 v1, 0x10e

    if-eqz v0, :cond_0

    .line 66
    sget-object v2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ORIENTATION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    sget-object v2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ORIENTATION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 69
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v0, v1

    rem-int/lit16 v1, v0, 0x168

    .line 71
    :cond_0
    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ORIENTATION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 73
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 75
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getHeight()I

    move-result p1

    const/4 v1, 0x0

    .line 76
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 77
    new-instance v2, Lcom/ailiwean/core/zxing/core/ResultPoint;

    int-to-float v3, p1

    aget-object v4, v0, v1

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    aget-object v4, v0, v1

    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v4

    invoke-direct {v2, v3, v4}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p2

    .line 82
    :cond_2
    throw v0
.end method

.method public abstract decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/ailiwean/core/zxing/core/common/BitArray;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation
.end method

.method public reset()V
    .locals 0

    return-void
.end method
