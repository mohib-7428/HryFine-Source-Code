.class public final Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;
.super Ljava/lang/Object;
.source "MaxiCodeReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# static fields
.field private static final MATRIX_HEIGHT:I = 0x21

.field private static final MATRIX_WIDTH:I = 0x1e

.field private static final NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;


# instance fields
.field private final decoder:Lcom/ailiwean/core/zxing/core/maxicode/decoder/Decoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 40
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    sput-object v0, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;->NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/ailiwean/core/zxing/core/maxicode/decoder/Decoder;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/maxicode/decoder/Decoder;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;->decoder:Lcom/ailiwean/core/zxing/core/maxicode/decoder/Decoder;

    return-void
.end method

.method private static extractPureBits(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->getEnclosingRectangle()[I

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    .line 93
    aget v2, v0, v1

    const/4 v3, 0x1

    .line 94
    aget v3, v0, v3

    const/4 v4, 0x2

    .line 95
    aget v5, v0, v4

    const/4 v6, 0x3

    .line 96
    aget v0, v0, v6

    .line 99
    new-instance v6, Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    const/16 v7, 0x1e

    const/16 v8, 0x21

    invoke-direct {v6, v7, v8}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;-><init>(II)V

    move v9, v1

    :goto_0
    if-ge v9, v8, :cond_2

    mul-int v10, v9, v0

    .line 101
    div-int/lit8 v11, v0, 0x2

    add-int/2addr v10, v11

    div-int/2addr v10, v8

    add-int/2addr v10, v3

    move v11, v1

    :goto_1
    if-ge v11, v7, :cond_1

    mul-int v12, v11, v5

    .line 103
    div-int/lit8 v13, v5, 0x2

    add-int/2addr v12, v13

    and-int/lit8 v13, v9, 0x1

    mul-int/2addr v13, v5

    div-int/2addr v13, v4

    add-int/2addr v12, v13

    div-int/2addr v12, v7

    add-int/2addr v12, v2

    .line 104
    invoke-virtual {p0, v12, v10}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->get(II)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 105
    invoke-virtual {v6, v11, v9}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->set(II)V

    :cond_0
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    return-object v6

    .line 90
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

    .line 56
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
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
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 64
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;->extractPureBits(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    .line 65
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;->decoder:Lcom/ailiwean/core/zxing/core/maxicode/decoder/Decoder;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/maxicode/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p1

    .line 66
    new-instance p2, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getRawBytes()[B

    move-result-object v1

    sget-object v2, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;->NO_POINTS:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->MAXICODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-direct {p2, v0, v1, v2, v3}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[B[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;)V

    .line 68
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/common/DecoderResult;->getECLevel()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 70
    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {p2, v0, p1}, Lcom/ailiwean/core/zxing/core/Result;->putMetadata(Lcom/ailiwean/core/zxing/core/ResultMetadataType;Ljava/lang/Object;)V

    :cond_0
    return-object p2
.end method

.method public reset()V
    .locals 0

    return-void
.end method
