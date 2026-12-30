.class public final Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;
.super Ljava/lang/Object;
.source "Decoder.java"


# instance fields
.field private final rsDecoder:Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;

    sget-object v1, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;->DATA_MATRIX_FIELD_256:Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;

    invoke-direct {v0, v1}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;-><init>(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;)V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;->rsDecoder:Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;

    return-void
.end method

.method private correctErrors([BI)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    .line 108
    array-length v0, p1

    .line 110
    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    .line 112
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 115
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;->rsDecoder:Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;

    array-length v3, p1

    sub-int/2addr v3, p2

    invoke-virtual {v0, v1, v3}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonDecoder;->decode([II)V
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    if-ge v2, p2, :cond_1

    .line 122
    aget v0, v1, v2

    int-to-byte v0, v0

    aput-byte v0, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void

    .line 117
    :catch_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/ChecksumException;->getChecksumInstance()Lcom/ailiwean/core/zxing/core/ChecksumException;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    .line 67
    new-instance v0, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/BitMatrixParser;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/BitMatrixParser;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    .line 68
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/BitMatrixParser;->getVersion()Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Version;

    move-result-object p1

    .line 71
    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/BitMatrixParser;->readCodewords()[B

    move-result-object v0

    .line 73
    invoke-static {v0, p1}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/DataBlock;->getDataBlocks([BLcom/ailiwean/core/zxing/core/datamatrix/decoder/Version;)[Lcom/ailiwean/core/zxing/core/datamatrix/decoder/DataBlock;

    move-result-object p1

    .line 77
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v4, p1, v2

    .line 78
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/DataBlock;->getNumDataCodewords()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 80
    :cond_0
    new-array v0, v3, [B

    .line 82
    array-length v2, p1

    move v3, v1

    :goto_1
    if-ge v3, v2, :cond_2

    .line 85
    aget-object v4, p1, v3

    .line 86
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/DataBlock;->getCodewords()[B

    move-result-object v5

    .line 87
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/DataBlock;->getNumDataCodewords()I

    move-result v4

    .line 88
    invoke-direct {p0, v5, v4}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;->correctErrors([BI)V

    move v6, v1

    :goto_2
    if-ge v6, v4, :cond_1

    mul-int v7, v6, v2

    add-int/2addr v7, v3

    .line 91
    aget-byte v8, v5, v6

    aput-byte v8, v0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 96
    :cond_2
    invoke-static {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/DecodedBitStreamParser;->decode([B)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p1

    return-object p1
.end method

.method public decode([[Z)Lcom/ailiwean/core/zxing/core/common/DecoderResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    .line 52
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->parse([[Z)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/datamatrix/decoder/Decoder;->decode(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)Lcom/ailiwean/core/zxing/core/common/DecoderResult;

    move-result-object p1

    return-object p1
.end method
