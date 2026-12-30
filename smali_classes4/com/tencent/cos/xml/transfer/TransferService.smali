.class public Lcom/tencent/cos/xml/transfer/TransferService;
.super Ljava/lang/Object;
.source "TransferService.java"


# instance fields
.field protected cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

.field private cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

.field private kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

.field protected transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/transfer/TransferConfig;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 62
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 63
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/TransferService;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    return-void

    .line 60
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "TransferConfig is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "CosXmlService is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/transfer/TransferConfig;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V
    .locals 2

    .line 75
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/transfer/TransferService;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/transfer/TransferConfig;)V

    .line 76
    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/tencent/cos/xml/transfer/TransferService;->newTencentCloudKMSClient(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)Lcom/tencent/cos/xml/crypto/TencentCloudKMSClient;

    move-result-object p2

    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/TransferService;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    .line 77
    new-instance p2, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TransferService;->kms:Lcom/tencent/cos/xml/crypto/QCLOUDKMS;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object v1

    invoke-direct {p2, v0, p1, v1, p3}, Lcom/tencent/cos/xml/crypto/CryptoModuleAE;-><init>(Lcom/tencent/cos/xml/crypto/QCLOUDKMS;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/cos/xml/crypto/EncryptionMaterialsProvider;)V

    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    return-void
.end method

.method private newTencentCloudKMSClient(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)Lcom/tencent/cos/xml/crypto/TencentCloudKMSClient;
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v0

    .line 82
    new-instance v1, Lcom/tencent/cos/xml/crypto/TencentCloudKMSClient;

    invoke-direct {v1, v0, p1}, Lcom/tencent/cos/xml/crypto/TencentCloudKMSClient;-><init>(Ljava/lang/String;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    return-object v1
.end method


# virtual methods
.method public download(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/transfer/COSDownloadTask;
    .locals 4

    .line 110
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSDownloadTask;

    new-instance v1, Lcom/tencent/cos/xml/crypto/COSDirectImpl;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-direct {v1, v2, v3}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/crypto/CryptoModuleBase;)V

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/transfer/COSDownloadTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/GetObjectRequest;)V

    .line 111
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSDownloadTask;->start()V

    return-object v0
.end method

.method public upload(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/transfer/COSUploadTask;
    .locals 4

    .line 94
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSUploadTask;

    new-instance v1, Lcom/tencent/cos/xml/crypto/COSDirectImpl;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/TransferService;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-direct {v1, v2, v3}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/crypto/CryptoModuleBase;)V

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask;-><init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;)V

    .line 95
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferService;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide v1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->setPartSize(J)V

    .line 96
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferService;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide v1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->setSliceSizeThreshold(J)V

    .line 97
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferService;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->forceSimpleUpload(Z)V

    .line 98
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferService;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isVerifyCRC64()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->setVerifyCRC64(Z)V

    .line 99
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSUploadTask;->start()V

    return-object v0
.end method
