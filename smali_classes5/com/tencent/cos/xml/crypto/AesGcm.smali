.class Lcom/tencent/cos/xml/crypto/AesGcm;
.super Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;
.source "AesGcm.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;-><init>()V

    return-void
.end method


# virtual methods
.method createAuxillaryCipher(Ljavax/crypto/SecretKey;[BILjava/security/Provider;J)Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/NoSuchProviderException;,
            Ljavax/crypto/NoSuchPaddingException;,
            Ljava/security/InvalidAlgorithmParameterException;
        }
    .end annotation

    .line 57
    sget-object v0, Lcom/tencent/cos/xml/crypto/AesGcm;->AES_CTR:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v0, p2, p5, p6}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->adjustIV([BJ)[B

    move-result-object p2

    .line 60
    :try_start_0
    sget-object p5, Lcom/tencent/cos/xml/crypto/AesGcm;->AES_CTR:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {p5, p1, p2, p3, p4}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->createCipherLite(Ljavax/crypto/SecretKey;[BILjava/security/Provider;)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object p1
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 62
    new-instance p2, Ljava/security/InvalidKeyException;

    invoke-direct {p2, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method getBlockSizeInBytes()I
    .locals 1

    const/16 v0, 0x10

    return v0
.end method

.method getCipherAlgorithm()Ljava/lang/String;
    .locals 1

    .line 35
    const-string v0, "AES/GCM/NoPadding"

    return-object v0
.end method

.method getIVLengthInBytes()I
    .locals 1

    const/16 v0, 0xc

    return v0
.end method

.method getKeyGeneratorAlgorithm()Ljava/lang/String;
    .locals 1

    .line 34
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

    const-wide v0, 0xfffffffe0L

    return-wide v0
.end method

.method getSpecificCipherProvider()Ljava/lang/String;
    .locals 1

    .line 49
    const-string v0, "BC"

    return-object v0
.end method

.method getTagLengthInBits()I
    .locals 1

    const/16 v0, 0x80

    return v0
.end method

.method protected newCipherLite(Ljavax/crypto/Cipher;Ljavax/crypto/SecretKey;I)Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 1

    .line 69
    new-instance v0, Lcom/tencent/cos/xml/crypto/GCMCipherLite;

    invoke-direct {v0, p1, p2, p3}, Lcom/tencent/cos/xml/crypto/GCMCipherLite;-><init>(Ljavax/crypto/Cipher;Ljavax/crypto/SecretKey;I)V

    return-object v0
.end method
