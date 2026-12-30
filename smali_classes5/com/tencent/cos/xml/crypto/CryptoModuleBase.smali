.class public abstract Lcom/tencent/cos/xml/crypto/CryptoModuleBase;
.super Ljava/lang/Object;
.source "CryptoModuleBase.java"

# interfaces
.implements Lcom/tencent/cos/xml/crypto/CryptoModule;


# static fields
.field protected static final DEFAULT_BUFFER_SIZE:I = 0x800

.field private static final IS_MULTI_PART:Z = true


# instance fields
.field protected final contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

.field protected final cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

.field protected final cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

.field protected final kekMaterialsProvider:Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;

.field protected final kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

.field protected final multipartUploadContexts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 81
    invoke-static {p2}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    .line 102
    iput-object p3, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kekMaterialsProvider:Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;

    .line 103
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 104
    invoke-static {}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->from()Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    .line 105
    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->getContentCryptoScheme()Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    const/4 p1, 0x0

    .line 106
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    return-void
.end method

.method protected constructor <init>(Lcom/tencent/cos/xml/crypto/QCLOUDKMS;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    .line 81
    invoke-static {p3}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p3

    iput-object p3, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    .line 90
    iput-object p4, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kekMaterialsProvider:Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;

    .line 91
    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 92
    invoke-static {}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->from()Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    move-result-object p2

    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    .line 93
    invoke-virtual {p2}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->getContentCryptoScheme()Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    move-result-object p2

    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    .line 94
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    return-void
.end method

.method private buildContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/EncryptionMaterials;Ljava/security/Provider;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 391
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getIVLengthInBytes()I

    move-result v0

    new-array v2, v0, [B

    .line 392
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->getSecureRandom()Ljava/security/SecureRandom;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 394
    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/EncryptionMaterials;->isKMSEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 396
    invoke-static {p1, p3}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->mergeMaterialDescriptions(Lcom/tencent/cos/xml/crypto/EncryptionMaterials;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object p3

    .line 398
    new-instance v0, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyRequest;

    invoke-direct {v0}, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyRequest;-><init>()V

    .line 400
    :try_start_0
    invoke-static {p3}, Lcom/tencent/cos/xml/crypto/JSONUtils;->toJsonString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyRequest;->setEncryptionContext(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 404
    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/EncryptionMaterials;->getCustomerMasterKeyId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyRequest;->setKeyId(Ljava/lang/String;)V

    .line 405
    iget-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getKeySpec()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyRequest;->setKeySpec(Ljava/lang/String;)V

    .line 407
    iget-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    invoke-interface {p1, v0}, Lcom/tencent/cos/xml/crypto/QCLOUDKMS;->generateDataKey(Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyRequest;)Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyResponse;

    move-result-object p1

    .line 409
    invoke-virtual {p1}, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyResponse;->getPlaintext()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/s3/Base64;->decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 410
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    iget-object v3, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    .line 411
    invoke-virtual {v3}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getKeyGeneratorAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 413
    invoke-virtual {p1}, Lcom/tencentcloudapi/kms/v20190118/models/GenerateDataKeyResponse;->getCiphertextBlob()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 414
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    new-instance v3, Lcom/tencent/cos/xml/crypto/KMSSecuredCEK;

    invoke-direct {v3, p1, p3}, Lcom/tencent/cos/xml/crypto/KMSSecuredCEK;-><init>([BLjava/util/Map;)V

    invoke-static {v1, v2, v0, p2, v3}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->wrap(Ljavax/crypto/SecretKey;[BLcom/tencent/cos/xml/crypto/ContentCryptoScheme;Ljava/security/Provider;Lcom/tencent/cos/xml/crypto/SecuredCEK;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object p1

    return-object p1

    .line 402
    :catch_0
    const-string p1, "generate datakey request set encryption context got json processing exception"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    .line 418
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->generateCEK(Lcom/tencent/cos/xml/crypto/EncryptionMaterials;Ljava/security/Provider;)Ljavax/crypto/SecretKey;

    move-result-object v1

    iget-object v4, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    iget-object v6, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    move-object v3, p1

    move-object v5, p2

    move-object v7, p3

    invoke-static/range {v1 .. v7}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->create(Ljavax/crypto/SecretKey;[BLcom/tencent/cos/xml/crypto/EncryptionMaterials;Lcom/tencent/cos/xml/crypto/COSCryptoScheme;Ljava/security/Provider;Lcom/tencent/cos/xml/crypto/QCLOUDKMS;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object p1

    return-object p1
.end method

.method static getAdjustedCryptoRange(Lcom/tencent/cos/xml/common/Range;)Lcom/tencent/cos/xml/common/Range;
    .locals 6

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 622
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/common/Range;->getStart()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->getCipherBlockLowerBound(J)J

    move-result-wide v0

    .line 623
    invoke-virtual {p0}, Lcom/tencent/cos/xml/common/Range;->getEnd()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    goto :goto_0

    .line 624
    :cond_1
    invoke-virtual {p0}, Lcom/tencent/cos/xml/common/Range;->getEnd()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->getCipherBlockUpperBound(J)J

    move-result-wide v4

    .line 625
    :goto_0
    new-instance p0, Lcom/tencent/cos/xml/common/Range;

    invoke-direct {p0, v0, v1, v4, v5}, Lcom/tencent/cos/xml/common/Range;-><init>(JJ)V

    return-object p0
.end method

.method static getAdjustedCryptoRange([J)[J
    .locals 6

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 630
    aget-wide v1, p0, v0

    const/4 v3, 0x1

    aget-wide v4, p0, v3

    cmp-long v4, v1, v4

    if-lez v4, :cond_0

    goto :goto_0

    .line 634
    :cond_0
    invoke-static {v1, v2}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->getCipherBlockLowerBound(J)J

    move-result-wide v1

    .line 635
    aget-wide v4, p0, v3

    invoke-static {v4, v5}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->getCipherBlockUpperBound(J)J

    move-result-wide v4

    const/4 p0, 0x2

    new-array p0, p0, [J

    aput-wide v1, p0, v0

    aput-wide v4, p0, v3

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getCipherBlockLowerBound(J)J
    .locals 4

    const-wide/16 v0, 0x10

    .line 641
    rem-long v2, p0, v0

    sub-long/2addr p0, v2

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    move-wide p0, v0

    :cond_0
    return-wide p0
.end method

.method private static getCipherBlockUpperBound(J)J
    .locals 4

    const-wide/16 v0, 0x10

    .line 653
    rem-long v2, p0, v0

    sub-long v2, v0, v2

    add-long/2addr p0, v2

    add-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    const-wide p0, 0x7fffffffffffffffL

    :cond_0
    return-wide p0
.end method

.method private newCOSCipherLiteInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;J)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 554
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->openInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/io/InputStream;

    move-result-object p1

    const-wide/16 v0, -0x1

    cmp-long v0, p3, v0

    if-lez v0, :cond_0

    .line 562
    new-instance v0, Lcom/tencent/cos/xml/crypto/LengthCheckInputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p3, p4, v1}, Lcom/tencent/cos/xml/crypto/LengthCheckInputStream;-><init>(Ljava/io/InputStream;JZ)V

    move-object p1, v0

    .line 564
    :cond_0
    invoke-virtual {p2}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->getCipherLite()Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object p2

    .line 566
    invoke-virtual {p2}, Lcom/tencent/cos/xml/crypto/CipherLite;->markSupported()Z

    move-result p3

    const/16 p4, 0x800

    if-eqz p3, :cond_1

    .line 567
    new-instance p3, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    invoke-direct {p3, p1, p2, p4}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V

    return-object p3

    .line 569
    :cond_1
    new-instance p3, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;

    invoke-direct {p3, p1, p2, p4}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p3

    :catch_0
    move-exception p1

    .line 572
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to create cipher input stream: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method private newContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;Ljava/security/Provider;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 378
    invoke-interface {p1}, Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;->getEncryptionMaterials()Lcom/tencent/cos/xml/crypto/EncryptionMaterials;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 382
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->buildContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/EncryptionMaterials;Ljava/security/Provider;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object p1

    return-object p1

    .line 380
    :cond_0
    const-string p1, "No material available from the encryption material provider"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method private newContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;Ljava/util/Map;Ljava/security/Provider;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/security/Provider;",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            ")",
            "Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 361
    invoke-interface {p1, p2}, Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;->getEncryptionMaterials(Ljava/util/Map;)Lcom/tencent/cos/xml/crypto/EncryptionMaterials;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 365
    :cond_0
    invoke-direct {p0, p1, p3, p4}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->buildContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/EncryptionMaterials;Ljava/security/Provider;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object p1

    return-object p1
.end method

.method private openInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 465
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object v0

    .line 466
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object p1

    if-eqz v0, :cond_0

    .line 470
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 471
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 472
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method


# virtual methods
.method protected final cipherInitMultipartUploadRequest(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;
    .locals 5

    .line 527
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->getMetadata()Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p1

    .line 532
    :cond_0
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->getContentMD5()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 533
    const-string/jumbo v1, "x-cos-meta-client-side-encryption-unencrypted-content-md5"

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->getContentMD5()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->addUserMetadata(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    .line 537
    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->setContentMD5(Ljava/lang/String;)V

    .line 539
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->getContentLength()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2

    .line 541
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->getContentLength()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    .line 540
    const-string/jumbo v2, "x-cos-meta-client-side-encryption-unencrypted-content-length"

    invoke-virtual {v0, v2, v1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->addUserMetadata(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    invoke-virtual {v0, v3, v4}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->setContentLength(J)V

    .line 545
    :cond_2
    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;)V

    return-object p1
.end method

.method abstract cipherLiteForNextPart(Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;)Lcom/tencent/cos/xml/crypto/CipherLite;
.end method

.method protected abstract ciphertextLength(J)J
.end method

.method public completeMultipartUploadSecurely(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 318
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->getUploadId()Ljava/lang/String;

    move-result-object v0

    .line 319
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    if-eqz v1, :cond_1

    .line 321
    invoke-virtual {v1}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->hasFinalPartBeenSeen()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 322
    :cond_0
    const-string p1, "Unable to complete an encrypted multipart upload without being told which part was the last.  Without knowing which part was the last, the encrypted data in COS is incomplete and corrupt."

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    .line 326
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v1, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->completeMultiUpload(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    move-result-object p1

    .line 327
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method abstract computeLastPartSize(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)J
.end method

.method protected final createContentCryptoMaterial(Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 348
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->kekMaterialsProvider:Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->newContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;Ljava/security/Provider;Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object p1

    return-object p1
.end method

.method protected final generateCEK(Lcom/tencent/cos/xml/crypto/EncryptionMaterials;Ljava/security/Provider;)Ljavax/crypto/SecretKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 428
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getKeyGeneratorAlgorithm()Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_0

    .line 431
    :try_start_0
    invoke-static {v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object p2

    goto :goto_0

    .line 432
    :cond_0
    invoke-static {v0, p2}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/KeyGenerator;

    move-result-object p2

    .line 433
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getKeyLengthInBits()I

    move-result v0

    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    .line 434
    invoke-virtual {v1}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->getSecureRandom()Ljava/security/SecureRandom;

    move-result-object v1

    .line 433
    invoke-virtual {p2, v0, v1}, Ljavax/crypto/KeyGenerator;->init(ILjava/security/SecureRandom;)V

    .line 437
    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/EncryptionMaterials;->getKeyPair()Ljava/security/KeyPair;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 439
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    .line 440
    invoke-virtual {v1}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->getKeyWrapScheme()Lcom/tencent/cos/xml/crypto/COSKeyWrapScheme;

    move-result-object v1

    invoke-virtual {p1}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/tencent/cos/xml/crypto/COSKeyWrapScheme;->getKeyWrapAlgorithm(Ljava/security/Key;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    .line 442
    invoke-virtual {p2}, Ljavax/crypto/KeyGenerator;->getProvider()Ljava/security/Provider;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    .line 443
    :cond_1
    invoke-virtual {p1}, Ljava/security/Provider;->getName()Ljava/lang/String;

    move-result-object p1

    .line 444
    :goto_1
    const-string v1, "BC"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_2

    :cond_2
    move p1, v0

    .line 447
    :goto_2
    invoke-virtual {p2}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v1

    if-eqz p1, :cond_6

    .line 448
    invoke-interface {v1}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object p1

    aget-byte p1, p1, v0

    if-eqz p1, :cond_3

    goto :goto_4

    :cond_3
    move p1, v0

    :goto_3
    const/16 v1, 0xa

    if-ge p1, v1, :cond_5

    .line 451
    invoke-virtual {p2}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v1

    .line 452
    invoke-interface {v1}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object v2

    aget-byte v2, v2, v0

    if-eqz v2, :cond_4

    return-object v1

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 456
    :cond_5
    const-string p1, "Failed to generate secret key"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    :goto_4
    return-object v1

    :catch_0
    move-exception p1

    .line 458
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unable to generate envelope symmetric key:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 459
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 458
    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public final getCOSCryptoScheme()Lcom/tencent/cos/xml/crypto/COSCryptoScheme;
    .locals 1

    .line 613
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cryptoScheme:Lcom/tencent/cos/xml/crypto/COSCryptoScheme;

    return-object v0
.end method

.method public getCryptoContext(Ljava/lang/String;)Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    return-object p1
.end method

.method public hasMultipartUploadContext(Ljava/lang/String;)Z
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public initMultipartUploadSecurely(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 139
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cipherInitMultipartUploadRequest(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    .line 140
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->createContentCryptoMaterial(Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object v0

    .line 142
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->getMetadata()Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object v1

    if-nez v1, :cond_0

    .line 144
    new-instance v1, Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    invoke-direct {v1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;-><init>()V

    .line 147
    :cond_0
    invoke-virtual {p0, v1, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->updateMetadataWithContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/ObjectMetadata;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object v1

    .line 146
    invoke-virtual {p1, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;)V

    .line 149
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v1, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->initMultipartUpload(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;

    move-result-object v1

    .line 150
    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->newUploadContext(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    move-result-object p1

    .line 151
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    iget-object v2, v1, Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;->initMultipartUpload:Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;

    iget-object v2, v2, Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;->uploadId:Ljava/lang/String;

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public newCOSCipherLiteInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/CipherLite;)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 581
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->openInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/io/InputStream;

    move-result-object p1

    .line 582
    invoke-virtual {p2}, Lcom/tencent/cos/xml/crypto/CipherLite;->markSupported()Z

    move-result v0

    const/16 v1, 0x800

    if-eqz v0, :cond_0

    .line 583
    new-instance v0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    invoke-direct {v0, p1, p2, v1}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V

    return-object v0

    .line 585
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;

    invoke-direct {v0, p1, p2, v1}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 588
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unable to create cipher input stream: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public final newMultipartCOSCipherInputStream(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/crypto/CipherLite;)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 290
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getSrcPath()Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getUri()Landroid/net/Uri;

    move-result-object v1

    .line 296
    :try_start_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 297
    new-instance v1, Lcom/tencent/cos/xml/crypto/ResettableInputStream;

    invoke-direct {v1, v0}, Lcom/tencent/cos/xml/crypto/ResettableInputStream;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 298
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 299
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move-object v3, v1

    .line 302
    new-instance v0, Lcom/tencent/cos/xml/crypto/InputSubstream;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getFileOffset()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getFileContentLength()J

    move-result-wide v6

    .line 303
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->isLastPart()Z

    move-result v8

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/tencent/cos/xml/crypto/InputSubstream;-><init>(Ljava/io/InputStream;JJZ)V

    .line 304
    invoke-virtual {p2}, Lcom/tencent/cos/xml/crypto/CipherLite;->markSupported()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 305
    new-instance v1, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    .line 306
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->isLastPart()Z

    move-result v9

    const/16 v7, 0x800

    const/4 v8, 0x1

    move-object v4, v1

    move-object v5, v0

    move-object v6, p2

    invoke-direct/range {v4 .. v9}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V

    goto :goto_1

    .line 307
    :cond_2
    new-instance v1, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;

    .line 308
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->isLastPart()Z

    move-result v9

    const/16 v7, 0x800

    const/4 v8, 0x1

    move-object v4, v1

    move-object v5, v0

    move-object v6, p2

    invoke-direct/range {v4 .. v9}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-object v1

    :catch_0
    move-exception p1

    .line 310
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unable to create cipher input stream: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method abstract newUploadContext(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;
.end method

.method protected final plaintextLength(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/ObjectMetadata;)J
    .locals 1

    .line 598
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object p2

    .line 599
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object p1

    .line 601
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 602
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    return-wide p1

    :cond_0
    if-eqz p1, :cond_1

    .line 604
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 606
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/util/QCloudUtils;->getUriContentLength(Landroid/net/Uri;Landroid/content/ContentResolver;)J

    move-result-wide p1

    return-wide p1

    :cond_1
    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method public putObjectSecurely(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/object/PutObjectResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 121
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->createContentCryptoMaterial(Lcom/tencent/cos/xml/model/CosXmlRequest;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object v0

    .line 123
    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->wrapWithCipher(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    move-result-object v1

    .line 125
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getMetadata()Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->updateMetadataWithContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/ObjectMetadata;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;)V

    .line 127
    iget-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {p1, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->putObject(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/object/PutObjectResult;

    move-result-object p1

    return-object p1
.end method

.method protected final updateMetadataWithContentCryptoMaterial(Lcom/tencent/cos/xml/crypto/ObjectMetadata;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/crypto/ObjectMetadata;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 334
    new-instance p1, Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    invoke-direct {p1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;-><init>()V

    .line 336
    :cond_0
    :try_start_0
    invoke-virtual {p2, p1}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->toObjectMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;)Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 338
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public uploadPartAsyncSecurely(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 11

    const-string v0, "No client-side information available on upload ID "

    const-string v1, "Invalid part size: part sizes for encrypted multipart uploads must be multiples of the cipher block size ("

    .line 235
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->isLastPart()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 237
    :try_start_0
    iget-object v5, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v5}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getBlockSizeInBytes()I

    move-result v5

    .line 238
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getUploadId()Ljava/lang/String;

    move-result-object v6

    .line 239
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getFileLength()J

    move-result-wide v7

    int-to-long v9, v5

    .line 240
    rem-long/2addr v7, v9

    const-wide/16 v9, 0x0

    cmp-long v7, v9, v7

    if-nez v7, :cond_0

    move v7, v3

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    if-nez v2, :cond_2

    if-eqz v7, :cond_1

    goto :goto_1

    .line 242
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") with the exception of the last part."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0

    .line 247
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_6

    .line 254
    :try_start_1
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getPartNumber()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->beginPartUpload(I)V

    .line 255
    invoke-virtual {p0, v1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cipherLiteForNextPart(Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v0

    .line 257
    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->newMultipartCOSCipherInputStream(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/crypto/CipherLite;)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    move-result-object v0

    .line 260
    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setInputStream(Ljava/io/InputStream;)V

    .line 263
    invoke-virtual {p1, v4}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setSrcPath(Ljava/lang/String;)V

    .line 264
    invoke-virtual {p1, v9, v10}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setFileOffset(J)V

    if-eqz v2, :cond_5

    .line 269
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->computeLastPartSize(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v0, v5, v7

    if-lez v0, :cond_3

    .line 271
    invoke-virtual {p1, v5, v6}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setFileContentLength(J)V

    .line 272
    :cond_3
    invoke-virtual {v1}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->hasFinalPartBeenSeen()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    .line 273
    :cond_4
    const-string v0, "This part was specified as the last part in a multipart upload, but a previous part was already marked as the last part.  Only the last part of the upload should be marked as the last part."

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0

    .line 278
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->uploadPartAsync(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    :try_end_1
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_7

    .line 282
    :goto_3
    invoke-virtual {v1}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->endPartUpload()V

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_4

    .line 249
    :cond_6
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    throw v0
    :try_end_2
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_0
    move-exception p1

    goto :goto_6

    :catch_1
    move-exception v0

    move-object v1, v4

    .line 280
    :goto_4
    :try_start_3
    invoke-interface {p2, p1, v0, v4}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_7

    goto :goto_3

    :cond_7
    :goto_5
    if-eqz v2, :cond_8

    if-eqz v1, :cond_8

    .line 285
    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->setHasFinalPartBeenSeen(Z)V

    :cond_8
    return-void

    :catchall_1
    move-exception p1

    move-object v4, v1

    :goto_6
    if-eqz v4, :cond_9

    .line 282
    invoke-virtual {v4}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->endPartUpload()V

    .line 283
    :cond_9
    throw p1
.end method

.method public uploadPartSecurely(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getBlockSizeInBytes()I

    move-result v0

    .line 180
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->isLastPart()Z

    move-result v1

    .line 181
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getUploadId()Ljava/lang/String;

    move-result-object v2

    .line 182
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getFileLength()J

    move-result-wide v3

    int-to-long v5, v0

    .line 183
    rem-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v3, v5, v3

    const/4 v4, 0x1

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-nez v1, :cond_2

    if-eqz v3, :cond_1

    goto :goto_1

    .line 185
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Invalid part size: part sizes for encrypted multipart uploads must be multiples of the cipher block size ("

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") with the exception of the last part."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    .line 190
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->multipartUploadContexts:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    if-eqz v0, :cond_7

    .line 197
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getPartNumber()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->beginPartUpload(I)V

    .line 198
    invoke-virtual {p0, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cipherLiteForNextPart(Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;)Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v2

    .line 201
    :try_start_0
    invoke-virtual {p0, p1, v2}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->newMultipartCOSCipherInputStream(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/crypto/CipherLite;)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    move-result-object v2

    .line 204
    invoke-virtual {p1, v2}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setInputStream(Ljava/io/InputStream;)V

    const/4 v2, 0x0

    .line 207
    invoke-virtual {p1, v2}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setSrcPath(Ljava/lang/String;)V

    .line 208
    invoke-virtual {p1, v5, v6}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setFileOffset(J)V

    if-eqz v1, :cond_5

    .line 213
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->computeLastPartSize(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)J

    move-result-wide v2

    const-wide/16 v5, -0x1

    cmp-long v5, v2, v5

    if-lez v5, :cond_3

    .line 215
    invoke-virtual {p1, v2, v3}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setFileContentLength(J)V

    .line 216
    :cond_3
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->hasFinalPartBeenSeen()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    .line 217
    :cond_4
    const-string p1, "This part was specified as the last part in a multipart upload, but a previous part was already marked as the last part.  Only the last part of the upload should be marked as the last part."

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    .line 223
    :cond_5
    :goto_2
    iget-object v2, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->uploadPart(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->endPartUpload()V

    if-eqz v1, :cond_6

    .line 228
    invoke-virtual {v0, v4}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->setHasFinalPartBeenSeen(Z)V

    :cond_6
    return-object p1

    :catchall_0
    move-exception p1

    .line 225
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->endPartUpload()V

    .line 226
    throw p1

    .line 192
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No client-side information available on upload ID "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method protected final wrapWithCipher(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/model/object/PutObjectRequest;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 484
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getMetadata()Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    move-result-object v0

    if-nez v0, :cond_0

    .line 486
    new-instance v0, Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    invoke-direct {v0}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;-><init>()V

    .line 490
    :cond_0
    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->getContentMD5()Ljava/lang/String;

    move-result-object v1

    .line 491
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_1

    .line 493
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->openInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/io/InputStream;

    move-result-object v2

    if-eqz v2, :cond_1

    const-wide/16 v5, -0x1

    .line 495
    invoke-static {v2, v3, v4, v5, v6}, Lcom/tencent/cos/xml/utils/DigestUtils;->getCOSMd5(Ljava/io/InputStream;JJ)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 498
    const-string v5, "CryptoModuleBase"

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    .line 502
    const-string/jumbo v2, "x-cos-meta-client-side-encryption-unencrypted-content-md5"

    invoke-virtual {v0, v2, v1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->addUserMetadata(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v1, 0x0

    .line 506
    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->setContentMD5(Ljava/lang/String;)V

    .line 510
    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->plaintextLength(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/ObjectMetadata;)J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-ltz v2, :cond_3

    .line 512
    const-string/jumbo v2, "x-cos-meta-client-side-encryption-unencrypted-content-length"

    .line 513
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    .line 512
    invoke-virtual {v0, v2, v3}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->addUserMetadata(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    invoke-virtual {p0, v5, v6}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->ciphertextLength(J)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;->setContentLength(J)V

    .line 517
    :cond_3
    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;)V

    .line 518
    invoke-direct {p0, p1, p2, v5, v6}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->newCOSCipherLiteInputStream(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;J)Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setInputStream(Ljava/io/InputStream;)V

    .line 521
    invoke-virtual {p1, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setSrcPath(Ljava/lang/String;)V

    return-object p1
.end method
