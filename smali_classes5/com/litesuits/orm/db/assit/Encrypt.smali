.class public final Lcom/litesuits/orm/db/assit/Encrypt;
.super Ljava/lang/Object;
.source "Encrypt.java"


# static fields
.field public static hexDigits:[C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    .line 12
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/litesuits/orm/db/assit/Encrypt;->hexDigits:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEncodeBytes(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 0

    .line 60
    :try_start_0
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 61
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 62
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 64
    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 40
    :try_start_0
    const-string p1, "MD5"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 41
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 42
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 43
    array-length p1, p0

    mul-int/lit8 v0, p1, 0x2

    .line 44
    new-array v0, v0, [C

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, p1, :cond_0

    .line 47
    aget-byte v3, p0, v1

    add-int/lit8 v4, v2, 0x1

    .line 48
    sget-object v5, Lcom/litesuits/orm/db/assit/Encrypt;->hexDigits:[C

    ushr-int/lit8 v6, v3, 0x4

    and-int/lit8 v6, v6, 0xf

    aget-char v6, v5, v6

    aput-char v6, v0, v2

    add-int/lit8 v2, v2, 0x2

    and-int/lit8 v3, v3, 0xf

    .line 49
    aget-char v3, v5, v3

    aput-char v3, v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 51
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 53
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMD2EncString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 15
    const-string v0, "MD2"

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/assit/Encrypt;->getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMD5EncString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 19
    const-string v0, "MD5"

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/assit/Encrypt;->getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSHA1EncString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 23
    const-string v0, "SHA-1"

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/assit/Encrypt;->getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSHA256EncString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 27
    const-string v0, "SHA-256"

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/assit/Encrypt;->getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSHA384EncString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 31
    const-string v0, "SHA-384"

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/assit/Encrypt;->getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSHA512EncString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 35
    const-string v0, "SHA-512"

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/assit/Encrypt;->getEncodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
