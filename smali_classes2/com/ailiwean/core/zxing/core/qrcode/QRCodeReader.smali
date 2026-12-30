.class public Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;
.super Ljava/lang/Object;
.source "QRCodeReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# static fields
.field private static final NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;


# instance fields
.field private final decoder:Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 48
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    sput-object v0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->decoder:Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;

    return-void
.end method

.method private static extractPureBits(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getTopLeftOnBit()[I

    move-result-object v0

    .line 141
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getBottomRightOnBit()[I

    move-result-object v1

    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    .line 146
    invoke-static {v0, p0}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->moduleSize([ILcom/ailiwean/core/zxing/core/common/BitMatrix;)F

    move-result v2

    const/4 v3, 0x1

    .line 148
    aget v4, v0, v3

    .line 149
    aget v5, v1, v3

    const/4 v6, 0x0

    .line 150
    aget v0, v0, v6

    .line 151
    aget v1, v1, v6

    if-ge v0, v1, :cond_b

    if-ge v4, v5, :cond_b

    sub-int v7, v5, v4

    sub-int v8, v1, v0

    if-eq v7, v8, :cond_1

    add-int v1, v0, v7

    .line 162
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v8

    if-ge v1, v8, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    :cond_1
    :goto_0
    sub-int v8, v1, v0

    add-int/2addr v8, v3

    int-to-float v8, v8

    div-float/2addr v8, v2

    .line 168
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    add-int/2addr v7, v3

    int-to-float v3, v7

    div-float/2addr v3, v2

    .line 169
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-lez v8, :cond_a

    if-lez v3, :cond_a

    if-ne v3, v8, :cond_9

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v2, v7

    float-to-int v7, v7

    add-int/2addr v4, v7

    add-int/2addr v0, v7

    add-int/lit8 v9, v8, -0x1

    int-to-float v9, v9

    mul-float/2addr v9, v2

    float-to-int v9, v9

    add-int/2addr v9, v0

    sub-int/2addr v9, v1

    if-lez v9, :cond_3

    if-gt v9, v7, :cond_2

    sub-int/2addr v0, v9

    goto :goto_1

    .line 192
    :cond_2
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    :cond_3
    :goto_1
    add-int/lit8 v1, v3, -0x1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    float-to-int v1, v1

    add-int/2addr v1, v4

    sub-int/2addr v1, v5

    if-lez v1, :cond_5

    if-gt v1, v7, :cond_4

    sub-int/2addr v4, v1

    goto :goto_2

    .line 201
    :cond_4
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    .line 207
    :cond_5
    :goto_2
    new-instance v1, Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    invoke-direct {v1, v8, v3}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;-><init>(II)V

    move v5, v6

    :goto_3
    if-ge v5, v3, :cond_8

    int-to-float v7, v5

    mul-float/2addr v7, v2

    float-to-int v7, v7

    add-int/2addr v7, v4

    move v9, v6

    :goto_4
    if-ge v9, v8, :cond_7

    int-to-float v10, v9

    mul-float/2addr v10, v2

    float-to-int v10, v10

    add-int/2addr v10, v0

    .line 211
    invoke-virtual {p0, v10, v7}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 212
    invoke-virtual {v1, v9, v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->set(II)V

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_8
    return-object v1

    .line 175
    :cond_9
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    .line 171
    :cond_a
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    .line 155
    :cond_b
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0

    .line 143
    :cond_c
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p0

    throw p0
.end method

.method private static moduleSize([ILcom/ailiwean/core/zxing/core/common/BitMatrix;)F
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 221
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getHeight()I

    move-result v0

    .line 222
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getWidth()I

    move-result v1

    const/4 v2, 0x0

    .line 223
    aget v3, p0, v2

    const/4 v4, 0x1

    .line 224
    aget v5, p0, v4

    move v6, v2

    :goto_0
    if-ge v3, v1, :cond_2

    if-ge v5, v0, :cond_2

    .line 228
    invoke-virtual {p1, v3, v5}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v7

    if-eq v4, v7, :cond_1

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x5

    if-ne v6, v7, :cond_0

    goto :goto_1

    :cond_0
    xor-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eq v3, v1, :cond_3

    if-eq v5, v0, :cond_3

    .line 240
    aget p0, p0, v2

    sub-int/2addr v3, p0

    int-to-float p0, v3

    const/high16 p1, 0x40e00000    # 7.0f

    div-float/2addr p0, p1

    return p0

    .line 238
    :cond_3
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

    .line 66
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public final decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 4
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
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 74
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->PURE_BARCODE:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 77
    :try_start_0
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->extractPureBits(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->decoder:Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p1

    .line 82
    sget-object p2, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    goto :goto_1

    :catch_0
    return-object v0

    .line 86
    :cond_0
    :try_start_1
    new-instance v1, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    invoke-virtual {v1, p2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector;->detect(Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    move-result-object p1
    :try_end_1
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 88
    :catch_1
    sget-boolean v1, Lcom/ailiwean/core/Config;->isSupportBlackEdge:Z

    if-eqz v1, :cond_5

    .line 90
    :try_start_2
    new-instance v1, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector2;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector2;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    invoke-virtual {v1, p2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector2;->detect(Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    move-result-object p1
    :try_end_2
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_2 .. :try_end_2} :catch_3

    .line 97
    :goto_0
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->getPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v1

    .line 99
    :try_start_3
    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->decoder:Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->getBits()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-virtual {v2, p1, p2}, Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-object p2, v1

    .line 105
    :goto_1
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getOther()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/ailiwean/core/zxing/core/qrcode/decoder/QRCodeDecoderMetaData;

    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getOther()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/zxing/core/qrcode/decoder/QRCodeDecoderMetaData;

    invoke-virtual {v0, p2}, Lcom/ailiwean/core/zxing/core/qrcode/decoder/QRCodeDecoderMetaData;->applyMirroredCorrection([Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    .line 109
    :cond_1
    new-instance v0, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getRawBytes()[B

    move-result-object v2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-direct {v0, v1, v2, p2, v3}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[B[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;)V

    .line 110
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getByteSegments()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 112
    sget-object v1, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->BYTE_SEGMENTS:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v0, v1, p2}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 114
    :cond_2
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getECLevel()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 116
    sget-object v1, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v0, v1, p2}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 118
    :cond_3
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->hasStructuredAppend()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 119
    sget-object p2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 120
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getStructuredAppendSequenceNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 119
    invoke-virtual {v0, p2, v1}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 121
    sget-object p2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->STRUCTURED_APPEND_PARITY:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 122
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getStructuredAppendParity()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 121
    invoke-virtual {v0, p2, p1}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    :cond_4
    return-object v0

    .line 101
    :catch_2
    new-instance p1, Lcom/ailiwean/core/zxing/core/Result;

    invoke-direct {p1, v0, v0, v1, v0}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[B[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;)V

    return-object p1

    .line 92
    :catch_3
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1

    .line 95
    :cond_5
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method

.method protected final getDecoder()Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;->decoder:Lcom/ailiwean/core/zxing/core/qrcode/decoder/Decoder;

    return-object v0
.end method

.method public reset()V
    .locals 0

    return-void
.end method
