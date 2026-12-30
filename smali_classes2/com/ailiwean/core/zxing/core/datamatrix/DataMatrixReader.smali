.class public final Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;
.super Ljava/lang/Object;
.source "DataMatrixReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# static fields
.field private static final NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;


# instance fields
.field private final decoder:Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 46
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    sput-object v0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->decoder:Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;

    return-void
.end method

.method private static extractPureBits(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getTopLeftOnBit()[I

    move-result-object v0

    .line 104
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getBottomRightOnBit()[I

    move-result-object v1

    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 109
    invoke-static {v0, p0}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->moduleSize([ILcom/ailiwean/core/zxing/core/common/BitMatrix;)I

    move-result v2

    const/4 v3, 0x1

    .line 111
    aget v4, v0, v3

    .line 112
    aget v5, v1, v3

    const/4 v6, 0x0

    .line 113
    aget v0, v0, v6

    .line 114
    aget v1, v1, v6

    sub-int/2addr v1, v0

    add-int/2addr v1, v3

    .line 116
    div-int/2addr v1, v2

    sub-int/2addr v5, v4

    add-int/2addr v5, v3

    .line 117
    div-int/2addr v5, v2

    if-lez v1, :cond_3

    if-lez v5, :cond_3

    .line 125
    div-int/lit8 v3, v2, 0x2

    add-int/2addr v4, v3

    add-int/2addr v0, v3

    .line 130
    new-instance v3, Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-direct {v3, v1, v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;-><init>(II)V

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_2

    mul-int v8, v7, v2

    add-int/2addr v8, v4

    move v9, v6

    :goto_1
    if-ge v9, v1, :cond_1

    mul-int v10, v9, v2

    add-int/2addr v10, v0

    .line 134
    invoke-virtual {p0, v10, v8}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 135
    invoke-virtual {v3, v9, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->set(II)V

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    return-object v3

    .line 119
    :cond_3
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    .line 106
    :cond_4
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0
.end method

.method private static moduleSize([ILcom/ailiwean/core/zxing/core/common/BitMatrix;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 143
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    .line 144
    aget v2, p0, v1

    const/4 v3, 0x1

    .line 145
    aget v3, p0, v3

    :goto_0
    if-ge v2, v0, :cond_0

    .line 146
    invoke-virtual {p1, v2, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    if-eq v2, v0, :cond_2

    .line 153
    aget p0, p0, v1

    sub-int/2addr v2, p0

    if-eqz v2, :cond_1

    return v2

    .line 155
    :cond_1
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    .line 150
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
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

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
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 68
    sget-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->PURE_BARCODE:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 69
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->extractPureBits(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    .line 70
    iget-object p2, p0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->decoder:Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;

    invoke-virtual {p2, p1}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p1

    .line 71
    sget-object p2, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    goto :goto_0

    .line 73
    :cond_0
    new-instance p2, Lcom/ailiwean/core/zxing/core/datamatrix/detector/Detector;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ailiwean/core/zxing/core/datamatrix/detector/Detector;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/datamatrix/detector/Detector;->detect()Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    move-result-object p1

    .line 74
    iget-object p2, p0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;->decoder:Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->getBits()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p2

    .line 75
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->getPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object p1

    move-object v4, p2

    move-object p2, p1

    move-object p1, v4

    .line 77
    :goto_0
    new-instance v0, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getRawBytes()[B

    move-result-object v2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->DATA_MATRIX:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-direct {v0, v1, v2, p2, v3}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[B[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;)V

    .line 79
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getByteSegments()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 81
    sget-object v1, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->BYTE_SEGMENTS:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v0, v1, p2}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 83
    :cond_1
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getECLevel()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 85
    sget-object p2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v0, p2, p1}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    :cond_2
    return-object v0
.end method

.method public reset()V
    .locals 0

    return-void
.end method
