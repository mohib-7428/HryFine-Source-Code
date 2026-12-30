.class public Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;
.super Ljava/lang/Object;
.source "MultipartUploadCryptoContext.java"


# instance fields
.field private final bucketName:Ljava/lang/String;

.field private final cekMaterial:Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

.field private hasFinalPartBeenSeen:Z

.field private final key:Ljava/lang/String;

.field private materialsDescription:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private partNumber:I

.field private volatile partUploadInProgress:Z


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->bucketName:Ljava/lang/String;

    .line 55
    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->key:Ljava/lang/String;

    .line 56
    iput-object p3, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->cekMaterial:Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    return-void
.end method


# virtual methods
.method beginPartUpload(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    const-string v0, "Parts are required to be uploaded in series (partNumber="

    const/4 v1, 0x1

    if-lt p1, v1, :cond_3

    .line 121
    iget-boolean v2, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partUploadInProgress:Z

    if-nez v2, :cond_2

    .line 124
    monitor-enter p0

    .line 125
    :try_start_0
    iget-boolean v2, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partUploadInProgress:Z

    if-nez v2, :cond_1

    .line 128
    iget v2, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partNumber:I

    sub-int v2, p1, v2

    if-gt v2, v1, :cond_0

    .line 129
    iput p1, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partNumber:I

    .line 130
    iput-boolean v1, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partUploadInProgress:Z

    .line 136
    monitor-exit p0

    return-void

    .line 132
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partNumber:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nextPartNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    .line 126
    :cond_1
    const-string p1, "Parts are required to be uploaded in series"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    :catchall_0
    move-exception p1

    .line 136
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 122
    :cond_2
    const-string p1, "Parts are required to be uploaded in series"

    invoke-static {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->internalException(Ljava/lang/String;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    throw p1

    .line 120
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "part number must be at least 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method endPartUpload()V
    .locals 1

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->partUploadInProgress:Z

    return-void
.end method

.method public final getBucketName()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->bucketName:Ljava/lang/String;

    return-object v0
.end method

.method public getCipherLite()Lcom/tencent/cos/xml/crypto/CipherLite;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->cekMaterial:Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;->getCipherLite()Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v0

    return-object v0
.end method

.method getContentCryptoMaterial()Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->cekMaterial:Lcom/tencent/cos/xml/crypto/ContentCryptoMaterial;

    return-object v0
.end method

.method public final getKey()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->key:Ljava/lang/String;

    return-object v0
.end method

.method public final getMaterialsDescription()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->materialsDescription:Ljava/util/Map;

    return-object v0
.end method

.method public final hasFinalPartBeenSeen()Z
    .locals 1

    .line 68
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->hasFinalPartBeenSeen:Z

    return v0
.end method

.method public final setHasFinalPartBeenSeen(Z)V
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->hasFinalPartBeenSeen:Z

    return-void
.end method

.method public final setMaterialsDescription(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 87
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/MultipartUploadCryptoContext;->materialsDescription:Ljava/util/Map;

    return-void
.end method
