.class final Lcom/ailiwean/core/zxing/core/datamatrix/encoder/X12Encoder;
.super Lcom/ailiwean/core/zxing/core/datamatrix/encoder/C40Encoder;
.source "X12Encoder.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/C40Encoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encode(Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;)V
    .locals 4

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 31
    :cond_0
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 32
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getCurrentChar()C

    move-result v1

    .line 33
    iget v2, p1, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p1, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->pos:I

    .line 35
    invoke-virtual {p0, v1, v0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/X12Encoder;->encodeChar(CLjava/lang/StringBuilder;)I

    .line 37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 38
    rem-int/lit8 v1, v1, 0x3

    if-nez v1, :cond_0

    .line 39
    invoke-static {p1, v0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/X12Encoder;->writeNextTriplet(Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V

    .line 41
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->pos:I

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/X12Encoder;->getEncodingMode()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/HighLevelEncoder;->lookAheadTest(Ljava/lang/CharSequence;II)I

    move-result v1

    .line 42
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/X12Encoder;->getEncodingMode()I

    move-result v2

    if-eq v1, v2, :cond_0

    const/4 v1, 0x0

    .line 44
    invoke-virtual {p1, v1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V

    .line 49
    :cond_1
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/X12Encoder;->handleEOD(Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V

    return-void
.end method

.method encodeChar(CLjava/lang/StringBuilder;)I
    .locals 2

    const/16 v0, 0xd

    const/4 v1, 0x1

    if-eq p1, v0, :cond_5

    const/16 v0, 0x20

    if-eq p1, v0, :cond_4

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_3

    const/16 v0, 0x3e

    if-eq p1, v0, :cond_2

    const/16 v0, 0x30

    if-lt p1, v0, :cond_0

    const/16 v0, 0x39

    if-gt p1, v0, :cond_0

    add-int/lit8 p1, p1, -0x2c

    int-to-char p1, p1

    .line 69
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    if-lt p1, v0, :cond_1

    const/16 v0, 0x5a

    if-gt p1, v0, :cond_1

    add-int/lit8 p1, p1, -0x33

    int-to-char p1, p1

    .line 71
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 73
    :cond_1
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/HighLevelEncoder;->illegalCharacter(C)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    .line 62
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 59
    :cond_3
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    const/4 p1, 0x3

    .line 65
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    .line 56
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_0
    return v1
.end method

.method public getEncodingMode()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method handleEOD(Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    .locals 2

    .line 82
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->updateSymbolInfo()V

    .line 83
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/ailiwean/core/zxing/core/datamatrix/encoder/SymbolInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/SymbolInfo;->getDataCapacity()I

    move-result v0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getCodewordCount()I

    move-result v1

    sub-int/2addr v0, v1

    .line 84
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    .line 85
    iget v1, p1, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->pos:I

    sub-int/2addr v1, p2

    iput v1, p1, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->pos:I

    .line 86
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getRemainingCharacters()I

    move-result p2

    const/4 v1, 0x1

    if-gt p2, v1, :cond_0

    if-gt v0, v1, :cond_0

    .line 87
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getRemainingCharacters()I

    move-result p2

    if-eq p2, v0, :cond_1

    :cond_0
    const/16 p2, 0xfe

    .line 88
    invoke-virtual {p1, p2}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->writeCodeword(C)V

    .line 90
    :cond_1
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->getNewEncoding()I

    move-result p2

    if-gez p2, :cond_2

    const/4 p2, 0x0

    .line 91
    invoke-virtual {p1, p2}, Lcom/ailiwean/core/zxing/core/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V

    :cond_2
    return-void
.end method
