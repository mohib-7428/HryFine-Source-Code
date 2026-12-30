.class public Lcom/tencent/cos/xml/crypto/COSDirectImpl;
.super Ljava/lang/Object;
.source "COSDirectImpl.java"

# interfaces
.implements Lcom/tencent/cos/xml/crypto/COSDirect;


# instance fields
.field private cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

.field private cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/crypto/CryptoModuleBase;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 34
    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    return-void
.end method


# virtual methods
.method public cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    :cond_0
    return-void
.end method

.method public cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {v0, p1, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    :cond_0
    return-void
.end method

.method public completeMultipartUpload(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->isTransferSecurely()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->completeMultipartUploadSecurely(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    move-result-object p1

    return-object p1

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_1

    .line 62
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->completeMultiUpload(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    move-result-object p1

    return-object p1

    .line 64
    :cond_1
    const-string p1, "Api implementation not found"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public getCosService()Lcom/tencent/cos/xml/CosXmlSimpleService;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    return-object v0
.end method

.method public getCryptoModule()Lcom/tencent/cos/xml/crypto/CryptoModuleBase;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    return-object v0
.end method

.method public getObject(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/model/object/GetObjectResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->isTransferSecurely()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->getObjectSecurely(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/model/object/GetObjectResult;

    move-result-object p1

    return-object p1

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_1

    .line 52
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getObject(Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/model/object/GetObjectResult;

    move-result-object p1

    return-object p1

    .line 54
    :cond_1
    const-string p1, "Api implementation not found"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public headObject(Lcom/tencent/cos/xml/model/object/HeadObjectRequest;)Lcom/tencent/cos/xml/model/object/HeadObjectResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->headObject(Lcom/tencent/cos/xml/model/object/HeadObjectRequest;)Lcom/tencent/cos/xml/model/object/HeadObjectResult;

    move-result-object p1

    return-object p1
.end method

.method public initMultipartUpload(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->isTransferSecurely()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->initMultipartUploadSecurely(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;

    move-result-object p1

    return-object p1

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_1

    .line 72
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->initMultipartUpload(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadResult;

    move-result-object p1

    return-object p1

    .line 74
    :cond_1
    const-string p1, "Api implementation not found"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public isTransferSecurely()Z
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public putObject(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/object/PutObjectResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->isTransferSecurely()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->putObjectSecurely(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/object/PutObjectResult;

    move-result-object p1

    return-object p1

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_1

    .line 42
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->putObject(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Lcom/tencent/cos/xml/model/object/PutObjectResult;

    move-result-object p1

    return-object p1

    .line 44
    :cond_1
    const-string p1, "Api implementation not found"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public uploadPart(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;,
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->isTransferSecurely()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->uploadPartSecurely(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;

    move-result-object p1

    return-object p1

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_1

    .line 82
    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->uploadPart(Lcom/tencent/cos/xml/model/object/UploadPartRequest;)Lcom/tencent/cos/xml/model/object/UploadPartResult;

    move-result-object p1

    return-object p1

    .line 84
    :cond_1
    const-string p1, "Api implementation not found"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1
.end method

.method public uploadPartAsync(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 2

    .line 90
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->isTransferSecurely()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cryptoModule:Lcom/tencent/cos/xml/crypto/CryptoModuleBase;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/cos/xml/crypto/CryptoModuleBase;->uploadPartAsyncSecurely(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/COSDirectImpl;->cosService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz v0, :cond_1

    .line 93
    invoke-virtual {v0, p1, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->uploadPartAsync(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    goto :goto_0

    .line 95
    :cond_1
    const-string v0, "Api implementation not found"

    invoke-static {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p2, p1, v0, v1}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    :goto_0
    return-void
.end method
