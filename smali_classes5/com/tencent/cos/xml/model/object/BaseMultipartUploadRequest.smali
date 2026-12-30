.class public abstract Lcom/tencent/cos/xml/model/object/BaseMultipartUploadRequest;
.super Lcom/tencent/cos/xml/model/object/UploadRequest;
.source "BaseMultipartUploadRequest.java"


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/UploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getSTSCredentialScope(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[Lcom/tencent/qcloud/core/auth/STSCredentialScope;
    .locals 11

    const/4 v0, 0x5

    .line 39
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "name/cos:InitiateMultipartUpload"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "name/cos:ListParts"

    aput-object v4, v1, v2

    const/4 v2, 0x2

    const-string v4, "name/cos:UploadPart"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "name/cos:CompleteMultipartUpload"

    aput-object v4, v1, v2

    const/4 v2, 0x4

    const-string v4, "name/cos:AbortMultipartUpload"

    aput-object v4, v1, v2

    .line 46
    new-array v2, v0, [Lcom/tencent/qcloud/core/auth/STSCredentialScope;

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_0

    .line 48
    aget-object v5, v1, v3

    add-int/lit8 v6, v4, 0x1

    .line 49
    new-instance v7, Lcom/tencent/qcloud/core/auth/STSCredentialScope;

    iget-object v8, p0, Lcom/tencent/cos/xml/model/object/BaseMultipartUploadRequest;->bucket:Ljava/lang/String;

    invoke-virtual {p1, v8}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getBucket(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 50
    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/object/BaseMultipartUploadRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v5, v8, v9, v10}, Lcom/tencent/qcloud/core/auth/STSCredentialScope;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v7, v2, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_0

    :cond_0
    return-object v2
.end method
