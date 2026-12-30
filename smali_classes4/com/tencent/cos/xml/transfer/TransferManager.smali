.class public Lcom/tencent/cos/xml/transfer/TransferManager;
.super Ljava/lang/Object;
.source "TransferManager.java"


# instance fields
.field protected cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

.field protected transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/transfer/TransferConfig;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 60
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 61
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    return-void

    .line 58
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "TransferConfig is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 55
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "CosXmlService is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public copy(Lcom/tencent/cos/xml/model/object/CopyObjectRequest;)Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;
    .locals 3

    .line 302
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/CopyObjectRequest;)V

    .line 303
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide v1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForCopy:J

    iput-wide v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->multiCopySizeDivision:J

    .line 304
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide v1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForCopy:J

    iput-wide v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    .line 305
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copy()V

    return-object v0
.end method

.method public copy(Lcom/tencent/cos/xml/model/object/CopyObjectRequest;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;
    .locals 2

    .line 310
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {v0, v1, p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/CopyObjectRequest;Ljava/lang/String;)V

    .line 311
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForCopy:J

    iput-wide p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->multiCopySizeDivision:J

    .line 312
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForCopy:J

    iput-wide p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    .line 313
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copy()V

    return-object v0
.end method

.method public copy(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;
    .locals 7

    .line 288
    new-instance v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v6

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)V

    .line 289
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForCopy:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->multiCopySizeDivision:J

    .line 290
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForCopy:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    .line 291
    invoke-virtual {v6}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copy()V

    return-object v6
.end method

.method public copy(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;)Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;
    .locals 7

    .line 325
    new-instance v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v6

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)V

    .line 326
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForCopy:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->multiCopySizeDivision:J

    .line 327
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForCopy:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    .line 328
    invoke-virtual {v6, p4}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->setOnSignatureListener(Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;)V

    .line 329
    invoke-virtual {v6}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copy()V

    return-object v6
.end method

.method public download(Landroid/content/Context;Lcom/tencent/cos/xml/model/object/GetObjectRequest;)Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;
    .locals 2

    .line 258
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {v0, p1, v1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/GetObjectRequest;)V

    .line 259
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->download()V

    return-object v0
.end method

.method public download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 233
    invoke-virtual/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/TransferManager;->download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    move-result-object p1

    return-object p1
.end method

.method public download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;
    .locals 9

    .line 246
    new-instance v8, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v3, 0x0

    move-object v0, v8

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    invoke-virtual {v8}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->download()V

    return-object v8
.end method

.method public download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;)Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;
    .locals 9

    .line 274
    new-instance v8, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v3, 0x0

    move-object v0, v8

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-virtual {v8, p6}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->setOnSignatureListener(Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;)V

    .line 276
    invoke-virtual {v8}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->download()V

    return-object v8
.end method

.method public getCosXmlService()Lcom/tencent/cos/xml/CosXmlSimpleService;
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    return-object v0
.end method

.method public upload(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 2

    .line 76
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {v0, v1, p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/PutObjectRequest;Ljava/lang/String;)V

    .line 77
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 78
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 79
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 80
    invoke-virtual {v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v0
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 8

    .line 116
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    .line 117
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 118
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 119
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 120
    invoke-virtual {v7}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v7
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 7

    .line 194
    new-instance v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v6

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 195
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 196
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 197
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 198
    invoke-virtual {v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v6
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 8

    .line 96
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 98
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 99
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 100
    invoke-virtual {v7}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v7
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 8

    .line 215
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 217
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 218
    invoke-virtual {v7, p5}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->setOnSignatureListener(Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;)V

    .line 219
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 220
    invoke-virtual {v7}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v7
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 9

    .line 158
    new-instance v8, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v8

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;Ljava/lang/String;)V

    .line 159
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v8, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 160
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v8, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 161
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v8, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 162
    invoke-virtual {v8}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v8
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 8

    .line 137
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;)V

    .line 138
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 139
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 140
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 141
    invoke-virtual {v7}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v7
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;[B)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
    .locals 7

    .line 176
    new-instance v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v2, 0x0

    move-object v0, v6

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 177
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->divisionForUpload:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    .line 178
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/TransferConfig;->sliceSizeForUpload:J

    iput-wide p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    .line 179
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/TransferManager;->transferConfig:Lcom/tencent/cos/xml/transfer/TransferConfig;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferConfig;->isForceSimpleUpload()Z

    move-result p1

    iput-boolean p1, v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    .line 180
    invoke-virtual {v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-object v6
.end method
