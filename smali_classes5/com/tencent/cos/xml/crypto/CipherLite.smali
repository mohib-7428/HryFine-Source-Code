.class Lcom/tencent/cos/xml/crypto/CipherLite;
.super Ljava/lang/Object;
.source "CipherLite.java"


# static fields
.field static final Null:Lcom/tencent/cos/xml/crypto/CipherLite;


# instance fields
.field private final cipher:Ljavax/crypto/Cipher;

.field private final cipherMode:I

.field private final scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

.field private final secreteKey:Ljavax/crypto/SecretKey;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Lcom/tencent/cos/xml/crypto/CipherLite$1;

    invoke-direct {v0}, Lcom/tencent/cos/xml/crypto/CipherLite$1;-><init>()V

    sput-object v0, Lcom/tencent/cos/xml/crypto/CipherLite;->Null:Lcom/tencent/cos/xml/crypto/CipherLite;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljavax/crypto/NullCipher;

    invoke-direct {v0}, Ljavax/crypto/NullCipher;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    .line 75
    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    const/4 v0, -0x1

    .line 76
    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/tencent/cos/xml/crypto/CipherLite$1;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/tencent/cos/xml/crypto/CipherLite;-><init>()V

    return-void
.end method

.method constructor <init>(Ljavax/crypto/Cipher;Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;Ljavax/crypto/SecretKey;I)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    .line 82
    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    .line 83
    iput-object p3, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    .line 84
    iput p4, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    return-void
.end method


# virtual methods
.method createAuxiliary(J)Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/NoSuchProviderException;,
            Ljavax/crypto/NoSuchPaddingException;,
            Ljava/security/InvalidAlgorithmParameterException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    iget-object v2, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    iget v3, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    iget-object v4, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    .line 117
    invoke-virtual {v4}, Ljavax/crypto/Cipher;->getProvider()Ljava/security/Provider;

    move-result-object v4

    move-wide v5, p1

    .line 116
    invoke-virtual/range {v0 .. v6}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->createAuxillaryCipher(Ljavax/crypto/SecretKey;[BILjava/security/Provider;J)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object p1

    return-object p1
.end method

.method createInverse()Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 125
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    move v1, v2

    .line 131
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    iget-object v2, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    iget-object v3, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v3}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v3

    iget-object v4, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    .line 132
    invoke-virtual {v4}, Ljavax/crypto/Cipher;->getProvider()Ljava/security/Provider;

    move-result-object v4

    .line 131
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->createCipherLite(Ljavax/crypto/SecretKey;[BILjava/security/Provider;)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v0

    return-object v0

    .line 130
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method createUsingIV([B)Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    iget v2, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    iget-object v3, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    .line 101
    invoke-virtual {v3}, Ljavax/crypto/Cipher;->getProvider()Ljava/security/Provider;

    move-result-object v3

    .line 100
    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->createCipherLite(Ljavax/crypto/SecretKey;[BILjava/security/Provider;)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object p1

    return-object p1
.end method

.method doFinal()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->doFinal()[B

    move-result-object v0

    return-object v0
.end method

.method doFinal([B)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    return-object p1
.end method

.method doFinal([BII)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 266
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0, p1, p2, p3}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1

    return-object p1
.end method

.method final getBlockSize()I
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getBlockSize()I

    move-result v0

    return v0
.end method

.method final getCipher()Ljavax/crypto/Cipher;
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    return-object v0
.end method

.method final getCipherAlgorithm()Ljava/lang/String;
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final getCipherMode()I
    .locals 1

    .line 360
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    return v0
.end method

.method final getCipherProvider()Ljava/security/Provider;
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getProvider()Ljava/security/Provider;

    move-result-object v0

    return-object v0
.end method

.method final getContentCryptoScheme()Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    return-object v0
.end method

.method final getIV()[B
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v0

    return-object v0
.end method

.method getOutputSize(I)I
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->getOutputSize(I)I

    move-result p1

    return p1
.end method

.method final getSecretKeyAlgorithm()Ljava/lang/String;
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    invoke-interface {v0}, Ljavax/crypto/SecretKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method mark()J
    .locals 2

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method recreate()Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->scheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->secreteKey:Ljavax/crypto/SecretKey;

    iget-object v2, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    iget v3, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipherMode:I

    iget-object v4, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    .line 92
    invoke-virtual {v4}, Ljavax/crypto/Cipher;->getProvider()Ljava/security/Provider;

    move-result-object v4

    .line 91
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->createCipherLite(Ljavax/crypto/SecretKey;[BILjava/security/Provider;)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v0

    return-object v0
.end method

.method reset()V
    .locals 2

    .line 412
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mark/reset not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method update([BII)[B
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLite;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0, p1, p2, p3}, Ljavax/crypto/Cipher;->update([BII)[B

    move-result-object p1

    return-object p1
.end method
