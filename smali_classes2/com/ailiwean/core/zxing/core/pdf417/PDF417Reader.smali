.class public final Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;
.super Ljava/lang/Object;
.source "PDF417Reader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;
.implements Lcom/ailiwean/core/zxing/core/multi/MultipleBarcodeReader;


# static fields
.field private static final EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/Result;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 47
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/Result;

    sput-object v0, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/Result;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Z)[Lcom/ailiwean/core/zxing/core/Result;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;Z)[",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    invoke-static {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/pdf417/detector/Detector;->detect(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Z)Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;

    move-result-object p0

    .line 89
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;->getPoints()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    .line 90
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;->getBits()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v1

    const/4 v2, 0x4

    aget-object v2, p2, v2

    const/4 v3, 0x5

    aget-object v3, p2, v3

    const/4 v4, 0x6

    aget-object v4, p2, v4

    const/4 v5, 0x7

    aget-object v5, p2, v5

    .line 91
    invoke-static {p2}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMinCodewordWidth([Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v6

    invoke-static {p2}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMaxCodewordWidth([Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v7

    .line 90
    invoke-static/range {v1 .. v7}, Lcom/ailiwean/core/zxing/core/pdf417/decoder/PDF417ScanningDecoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;II)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object v1

    .line 92
    new-instance v2, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getRawBytes()[B

    move-result-object v4

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->PDF_417:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-direct {v2, v3, v4, p2, v5}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[B[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;)V

    .line 93
    sget-object p2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getECLevel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p2, v3}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 94
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getOther()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ailiwean/core/zxing/core/pdf417/PDF417ResultMetadata;

    if-eqz p2, :cond_0

    .line 96
    sget-object v1, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->PDF417_EXTRA_METADATA:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v2, v1, p2}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    .line 98
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 100
    :cond_1
    sget-object p0, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->EMPTY_RESULT_ARRAY:[Lcom/ailiwean/core/zxing/core/Result;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/ailiwean/core/zxing/core/Result;

    return-object p0
.end method

.method private static getMaxCodewordWidth([Lcom/ailiwean/core/zxing/core/ResultPoint;)I
    .locals 4

    const/4 v0, 0x0

    .line 118
    aget-object v0, p0, v0

    const/4 v1, 0x4

    aget-object v1, p0, v1

    .line 119
    invoke-static {v0, v1}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMaxWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v0

    const/4 v1, 0x6

    aget-object v1, p0, v1

    const/4 v2, 0x2

    aget-object v2, p0, v2

    invoke-static {v1, v2}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMaxWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x11

    div-int/lit8 v1, v1, 0x12

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x1

    aget-object v1, p0, v1

    const/4 v2, 0x5

    aget-object v2, p0, v2

    .line 121
    invoke-static {v1, v2}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMaxWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v1

    const/4 v2, 0x7

    aget-object v2, p0, v2

    const/4 v3, 0x3

    aget-object p0, p0, v3

    invoke-static {v2, p0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMaxWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result p0

    mul-int/lit8 p0, p0, 0x11

    div-int/lit8 p0, p0, 0x12

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 118
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static getMaxWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I
    .locals 0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result p0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-int p0, p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static getMinCodewordWidth([Lcom/ailiwean/core/zxing/core/ResultPoint;)I
    .locals 4

    const/4 v0, 0x0

    .line 126
    aget-object v0, p0, v0

    const/4 v1, 0x4

    aget-object v1, p0, v1

    .line 127
    invoke-static {v0, v1}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMinWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v0

    const/4 v1, 0x6

    aget-object v1, p0, v1

    const/4 v2, 0x2

    aget-object v2, p0, v2

    invoke-static {v1, v2}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMinWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x11

    div-int/lit8 v1, v1, 0x12

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    aget-object v1, p0, v1

    const/4 v2, 0x5

    aget-object v2, p0, v2

    .line 129
    invoke-static {v1, v2}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMinWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v1

    const/4 v2, 0x7

    aget-object v2, p0, v2

    const/4 v3, 0x3

    aget-object p0, p0, v3

    invoke-static {v2, p0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->getMinWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result p0

    mul-int/lit8 p0, p0, 0x11

    div-int/lit8 p0, p0, 0x12

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 126
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static getMinWidth(Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/ResultPoint;)I
    .locals 0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result p0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-int p0, p0

    return p0

    :cond_1
    :goto_0
    const p0, 0x7fffffff

    return p0
.end method


# virtual methods
.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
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
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    invoke-static {p1, p2, v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Z)[Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    .line 65
    array-length p2, p1

    if-eqz p2, :cond_0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    return-object p1

    .line 66
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method

.method public decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)[Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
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

    const/4 v0, 0x1

    .line 79
    :try_start_0
    invoke-static {p1, p2, v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;Z)[Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/FormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/ailiwean/core/zxing/core/ChecksumException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 81
    :catch_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method

.method public reset()V
    .locals 0

    return-void
.end method
