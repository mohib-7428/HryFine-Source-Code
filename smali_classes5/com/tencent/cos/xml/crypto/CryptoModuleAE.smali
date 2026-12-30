.class public Lcom/tencent/cos/xml/crypto/CryptoModuleAE;
.super Lcom/tencent/cos/xml/crypto/CryptoModuleBase;
.source "CryptoModuleAE.java"


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;-><init>(Lcom/tencent/cos/xml/crypto/QCLOUDKMS;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V

    return-void
.end method

.method public constructor <init>(Lcom/tencent/cos/xml/crypto/QCLOUDKMS;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;-><init>(Lcom/tencent/cos/xml/crypto/QCLOUDKMS;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V

    return-void
.end method

.method private assertParameterNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    return-void

    .line 129
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method final cipherLiteForNextPart(Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;)Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 0

    .line 109
    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->getCipherLite()Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object p1

    return-object p1
.end method

.method protected final ciphertextLength(J)J
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getTagLengthInBits()I

    move-result v0

    div-int/lit8 v0, v0, 0x8

    int-to-long v0, v0

    add-long/2addr p1, v0

    return-wide p1
.end method

.method final computeLastPartSize(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)J
    .locals 4

    .line 114
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->getFileLength()J

    move-result-wide v0

    iget-object p1, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;->contentCryptoScheme:Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/ContentCryptoScheme;->getTagLengthInBits()I

    move-result p1

    div-int/lit8 p1, p1, 0x8

    int-to-long v2, p1

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getObjectSecurely(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/model/object/GetObjectResult;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;->cos:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getObject(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/model/object/GetObjectResult;

    move-result-object v0

    .line 67
    new-instance v1, Lcom/tencent/cos/xml/crypto/ObjectMetadata;

    iget-object v2, v0, Lcom/tencent/cos/xml/model/object/GetObjectResult;->headers:Ljava/util/Map;

    invoke-direct {v1, v2}, Lcom/tencent/cos/xml/crypto/ObjectMetadata;-><init>(Ljava/util/Map;)V

    .line 69
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getRange()Lcom/tencent/cos/xml/common/Range;

    move-result-object v2

    .line 72
    :try_start_0
    iget-object v3, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;->kekMaterialsProvider:Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    move-object v4, v2

    goto :goto_1

    .line 76
    :cond_0
    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/Range;->getStart()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/Range;->getEnd()J

    move-result-wide v6

    const/4 v2, 0x2

    new-array v2, v2, [J

    const/4 v8, 0x0

    aput-wide v4, v2, v8

    const/4 v4, 0x1

    aput-wide v6, v2, v4

    goto :goto_0

    :goto_1
    iget-object v6, p0, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, v3

    move-object v3, v5

    move v5, v7

    .line 73
    invoke-static/range {v1 .. v6}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->fromObjectMetadata(Lcom/tencent/cos/xml/crypto/ObjectMetadata;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsAccessor;Ljava/security/Provider;[JZLcom/tencent/cos/xml/crypto/QCLOUDKMS;)Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    move-result-object v1

    .line 78
    invoke-virtual {v1}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->getCipherLite()Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v1

    .line 79
    new-instance v2, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getDownloadPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, v1}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;)V

    .line 82
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getDownloadPath()Ljava/lang/String;

    move-result-object p1

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".decrypt"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 84
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, -0x1

    move-object v3, v8

    .line 85
    invoke-static/range {v2 .. v7}, Lcom/tencent/cos/xml/utils/FileUtils;->saveInputStreamToTmpFile(Ljava/io/InputStream;Ljava/io/File;JJ)V

    .line 86
    invoke-static {p1}, Lcom/tencent/cos/xml/utils/FileUtils;->deleteFileIfExist(Ljava/lang/String;)Z

    .line 87
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-object v0

    .line 88
    :cond_1
    const-string p1, "decrypt file failed."

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 92
    :goto_2
    const-string v0, "CryptoModuleAE"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 93
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method protected isStrict()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method final newUploadContext(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;
    .locals 2

    .line 103
    new-instance v0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->getBucket()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->getCosPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1, p2}, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)V

    return-object v0
.end method
