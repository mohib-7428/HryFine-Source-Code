.class public final Lcom/ailiwean/core/zxing/core/aztec/AztecReader;
.super Ljava/lang/Object;
.source "AztecReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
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

    .line 53
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 10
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

    .line 62
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    .line 66
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->detect(Z)Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;

    move-result-object v2

    .line 67
    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->getPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v3
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/ailiwean/core/zxing/core/FormatException; {:try_start_0 .. :try_end_0} :catch_2

    .line 68
    :try_start_1
    new-instance v4, Lcom/ailiwean/core/zxing/core/aztec/decoder/Decoder;

    invoke-direct {v4}, Lcom/ailiwean/core/zxing/core/aztec/decoder/Decoder;-><init>()V

    invoke-virtual {v4, v2}, Lcom/ailiwean/core/zxing/core/aztec/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object v2
    :try_end_1
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/ailiwean/core/zxing/core/FormatException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v4, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v3

    goto :goto_2

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    goto :goto_1

    :catch_2
    move-exception v2

    move-object v3, v1

    :goto_0
    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    goto :goto_2

    :catch_3
    move-exception v2

    move-object v3, v1

    :goto_1
    move-object v4, v3

    move-object v3, v1

    :goto_2
    if-nez v1, :cond_2

    const/4 v1, 0x1

    .line 76
    :try_start_2
    invoke-virtual {v0, v1}, Lcom/ailiwean/core/zxing/core/aztec/detector/Detector;->detect(Z)Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->getPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v4

    .line 78
    new-instance v1, Lcom/ailiwean/core/zxing/core/aztec/decoder/Decoder;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/aztec/decoder/Decoder;-><init>()V

    invoke-virtual {v1, v0}, Lcom/ailiwean/core/zxing/core/aztec/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object v1
    :try_end_2
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lcom/ailiwean/core/zxing/core/FormatException; {:try_start_2 .. :try_end_2} :catch_4

    goto :goto_4

    :catch_4
    move-exception p1

    goto :goto_3

    :catch_5
    move-exception p1

    :goto_3
    if-nez v2, :cond_1

    if-eqz v3, :cond_0

    .line 84
    throw v3

    .line 86
    :cond_0
    throw p1

    .line 81
    :cond_1
    throw v2

    :cond_2
    :goto_4
    move-object v6, v4

    if-eqz p2, :cond_3

    .line 91
    sget-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ailiwean/core/zxing/core/ResultPointCallback;

    if-eqz p2, :cond_3

    .line 93
    array-length v0, v6

    :goto_5
    if-ge p1, v0, :cond_3

    aget-object v2, v6, p1

    .line 94
    invoke-interface {p2, v2}, Lcom/ailiwean/core/zxing/core/ResultPointCallback;->foundPossibleResultPoint(Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 99
    :cond_3
    new-instance p1, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getText()Ljava/lang/String;

    move-result-object v3

    .line 100
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getRawBytes()[B

    move-result-object v4

    .line 101
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getNumBits()I

    move-result v5

    sget-object v7, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->AZTEC:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[BI[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;J)V

    .line 106
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getByteSegments()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 108
    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->BYTE_SEGMENTS:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {p1, v0, p2}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 110
    :cond_4
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getECLevel()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 112
    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {p1, v0, p2}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    :cond_5
    return-object p1
.end method

.method public reset()V
    .locals 0

    return-void
.end method
