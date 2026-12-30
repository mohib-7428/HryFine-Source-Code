.class public final Lcom/ailiwean/core/zxing/core/oned/UPCAReader;
.super Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;
.source "UPCAReader.java"


# instance fields
.field private final ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;-><init>()V

    .line 38
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/EAN13Reader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/EAN13Reader;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;

    return-void
.end method

.method private static maybeReturnResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-ne v1, v2, :cond_1

    .line 80
    new-instance v1, Lcom/ailiwean/core/zxing/core/Result;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4, v2, v3}, Lcom/ailiwean/core/zxing/core/Result;-><init>(Ljava/lang/String;[B[Lcom/ailiwean/core/zxing/core/ResultPoint;Lcom/ailiwean/core/zxing/core/BarcodeFormat;)V

    .line 81
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getResultMetadata()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/Result;->getResultMetadata()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/ailiwean/core/zxing/core/Result;->putAllMetadata(Ljava/util/Map;)V

    :cond_0
    return-object v1

    .line 86
    :cond_1
    invoke-static {}, Lcom/ailiwean/core/zxing/core/FormatException;->getFormatInstance()Lcom/ailiwean/core/zxing/core/FormatException;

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

    .line 57
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->maybeReturnResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/Result;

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
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->maybeReturnResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method protected decodeMiddle(Lcom/ailiwean/core/zxing/core/common/BitArray;[ILjava/lang/StringBuilder;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;->decodeMiddle(Lcom/ailiwean/core/zxing/core/common/BitArray;[ILjava/lang/StringBuilder;)I

    move-result p1

    return p1
.end method

.method public decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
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
            Lcom/ailiwean/core/zxing/core/FormatException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;->decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->maybeReturnResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;[ILjava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/ailiwean/core/zxing/core/common/BitArray;",
            "[I",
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

    .line 46
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->ean13Reader:Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;->decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;[ILjava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/oned/UPCAReader;->maybeReturnResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;
    .locals 1

    .line 68
    sget-object v0, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    return-object v0
.end method
