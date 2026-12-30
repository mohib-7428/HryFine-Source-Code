.class Lcom/tencent/cos/xml/crypto/AesCtr;
.super Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;
.source "AesCtr.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;-><init>()V

    return-void
.end method

.method private computeJ0([B)[B
    .locals 4

    .line 49
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/AesCtr;->getBlockSizeInBytes()I

    move-result v0

    .line 50
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 51
    array-length v3, p1

    invoke-static {p1, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x1

    sub-int/2addr v0, p1

    .line 52
    aput-byte p1, v1, v0

    const-wide/16 v2, 0x1

    .line 53
    invoke-static {v1, v2, v3}, Lcom/tencent/cos/xml/crypto/AesCtr;->incrementBlocks([BJ)[B

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method adjustIV([BJ)[B
    .locals 5

    .line 34
    array-length v0, p1

    const/16 v1, 0xc

    if-ne v0, v1, :cond_1

    .line 36
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/AesCtr;->getBlockSizeInBytes()I

    move-result v0

    int-to-long v1, v0

    .line 37
    div-long v3, p2, v1

    mul-long/2addr v1, v3

    cmp-long v1, v1, p2

    if-nez v1, :cond_0

    .line 44
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/AesCtr;->computeJ0([B)[B

    move-result-object p1

    .line 45
    invoke-static {p1, v3, v4}, Lcom/tencent/cos/xml/crypto/AesCtr;->incrementBlocks([BJ)[B

    move-result-object p1

    return-object p1

    .line 39
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expecting byteOffset to be multiple of 16, but got blockOffset="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", blockSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", byteOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 35
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method getBlockSizeInBytes()I
    .locals 1

    const/16 v0, 0x10

    return v0
.end method

.method getCipherAlgorithm()Ljava/lang/String;
    .locals 1

    .line 23
    const-string v0, "AES/CTR/NoPadding"

    return-object v0
.end method

.method getIVLengthInBytes()I
    .locals 1

    const/16 v0, 0x10

    return v0
.end method

.method getKeyGeneratorAlgorithm()Ljava/lang/String;
    .locals 1

    .line 26
    const-string v0, "AES"

    return-object v0
.end method

.method getKeyLengthInBits()I
    .locals 1

    const/16 v0, 0x100

    return v0
.end method

.method getMaxPlaintextSize()J
    .locals 2

    const-wide/16 v0, -0x1

    return-wide v0
.end method
