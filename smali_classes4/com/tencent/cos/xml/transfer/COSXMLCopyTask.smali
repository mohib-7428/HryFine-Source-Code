.class public final Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;
.super Lcom/tencent/cos/xml/transfer/COSXMLTask;
.source "COSXMLCopyTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskRequest;,
        Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;,
        Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;,
        Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;
    }
.end annotation


# instance fields
.field private IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private SYNC_UPLOAD_PART:Ljava/lang/Object;

.field private UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

.field private clientTraceId:Ljava/lang/String;

.field private completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

.field private copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

.field private copyPartStructMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;",
            ">;"
        }
    .end annotation
.end field

.field private copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

.field private fileLength:J

.field private headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

.field private httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

.field private initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

.field private isLargeCopy:Z

.field private largeCopyStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;

.field private listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

.field protected multiCopySizeDivision:J

.field protected sliceSize:J

.field private uploadId:Ljava/lang/String;

.field private uploadPartCopyRequestList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/CopyObjectRequest;)V
    .locals 6

    .line 149
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v4

    .line 150
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getCopySource()Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    .line 149
    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)V

    .line 151
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getQueryString()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->queries:Ljava/util/Map;

    .line 152
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    .line 153
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getNoSignHeaders()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    .line 154
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    .line 155
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->isNeedMD5()Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->isNeedMd5:Z

    .line 156
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    .line 157
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/CopyObjectRequest;Ljava/lang/String;)V
    .locals 6

    .line 161
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v4

    .line 162
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getCopySource()Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    .line 161
    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)V

    .line 163
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getQueryString()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->queries:Ljava/util/Map;

    .line 164
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    .line 165
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getNoSignHeaders()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    .line 166
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    .line 167
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->isNeedMD5()Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->isNeedMd5:Z

    .line 168
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    .line 169
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    .line 170
    iput-object p3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)V
    .locals 2

    .line 139
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLTask;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->isLargeCopy:Z

    .line 89
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 91
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->SYNC_UPLOAD_PART:Ljava/lang/Object;

    .line 93
    new-instance v0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    .line 99
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$1;

    invoke-direct {v0, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$1;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->largeCopyStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;

    .line 140
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 141
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->region:Ljava/lang/String;

    .line 142
    iput-object p3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    .line 143
    iput-object p4, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    .line 144
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    .line 145
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    return-void
.end method

.method private abortMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 4

    .line 501
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 503
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 507
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v1, :cond_1

    .line 508
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    invoke-interface {v1, v0}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setSign(Ljava/lang/String;)V

    .line 510
    :cond_1
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 512
    const-string v1, "AbortMultiUploadRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 514
    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$7;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$7;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->abortMultiUploadAsync(Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadPartCopy(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    return-void
.end method

.method static synthetic access$100(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Lcom/tencent/cos/xml/model/object/ListPartsResult;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->updateSlicePart(Lcom/tencent/cos/xml/model/object/ListPartsResult;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Lcom/tencent/qcloud/core/http/HttpTaskMetrics;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Ljava/lang/Object;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->SYNC_UPLOAD_PART:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Ljava/util/concurrent/atomic/AtomicInteger;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)J
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->fileLength:J

    return-wide v0
.end method

.method static synthetic access$1502(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;J)J
    .locals 0

    .line 63
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->fileLength:J

    return-wide p1
.end method

.method static synthetic access$1602(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->isLargeCopy:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Ljava/util/Map;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Ljava/util/List;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadPartCopyRequestList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1802(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadPartCopyRequestList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1900(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->largeFileCopy(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    return-void
.end method

.method static synthetic access$200(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->reportException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->smallFileCopy()V

    return-void
.end method

.method static synthetic access$300(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Lcom/tencent/cos/xml/model/object/CopyObjectRequest;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$500(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->largeCopyStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;

    return-object p0
.end method

.method static synthetic access$600(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    return-object p0
.end method

.method static synthetic access$702(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)Lcom/tencent/cos/xml/model/object/ListPartsRequest;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    return-object p0
.end method

.method private cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V
    .locals 2

    .line 468
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    if-eqz v0, :cond_0

    .line 470
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 472
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    if-eqz v0, :cond_1

    .line 474
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 476
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    if-eqz v0, :cond_2

    .line 478
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 480
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    if-eqz v0, :cond_3

    .line 482
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 484
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadPartCopyRequestList:Ljava/util/List;

    if-eqz v0, :cond_4

    .line 485
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 486
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 487
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-virtual {p1, v1, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    goto :goto_0

    .line 490
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    if-eqz v0, :cond_5

    .line 492
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    :cond_5
    return-void
.end method

.method private clear()V
    .locals 1

    .line 529
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadPartCopyRequestList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 530
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 532
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 533
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    return-void
.end method

.method private completeMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 5

    .line 415
    new-instance v0, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    .line 417
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 418
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;

    .line 419
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget v3, v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->partNumber:I

    iget-object v1, v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->eTag:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setPartNumberAndETag(ILjava/lang/String;)V

    goto :goto_0

    .line 422
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-boolean v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->isNeedMd5:Z

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setNeedMD5(Z)V

    .line 423
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 424
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 425
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 426
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setHost(Ljava/lang/String;)V

    .line 427
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 429
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_1

    .line 430
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setSign(Ljava/lang/String;)V

    .line 432
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 434
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    const-string v1, "CompleteMultiUploadRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 436
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$6;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$6;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->completeMultiUploadAsync(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private declared-synchronized initCopyPart()V
    .locals 9

    monitor-enter p0

    .line 278
    :try_start_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->fileLength:J

    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    div-long/2addr v0, v2

    long-to-int v0, v0

    const/4 v1, 0x1

    :goto_0
    const-wide/16 v2, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-ge v1, v0, :cond_0

    .line 281
    new-instance v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;

    invoke-direct {v6, v5}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$1;)V

    .line 282
    iput-boolean v4, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->isAlreadyUpload:Z

    .line 283
    iput v1, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->partNumber:I

    add-int/lit8 v4, v1, -0x1

    int-to-long v4, v4

    .line 284
    iget-wide v7, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    mul-long/2addr v4, v7

    iput-wide v4, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->start:J

    int-to-long v4, v1

    .line 285
    iget-wide v7, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    mul-long/2addr v4, v7

    sub-long/2addr v4, v2

    iput-wide v4, v6, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->end:J

    .line 286
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 288
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;

    invoke-direct {v0, v5}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$1;)V

    .line 289
    iput-boolean v4, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->isAlreadyUpload:Z

    .line 290
    iput v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->partNumber:I

    add-int/lit8 v4, v1, -0x1

    int-to-long v4, v4

    .line 291
    iget-wide v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->sliceSize:J

    mul-long/2addr v4, v6

    iput-wide v4, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->start:J

    .line 292
    iget-wide v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->fileLength:J

    sub-long/2addr v4, v2

    iput-wide v4, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->end:J

    .line 293
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private initMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 3

    .line 236
    new-instance v0, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    .line 237
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRegion(Ljava/lang/String;)V

    .line 239
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 240
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 241
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 242
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setHost(Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 245
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setSign(Ljava/lang/String;)V

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 250
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    const-string v1, "InitMultipartUploadRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 252
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$3;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$3;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->initMultipartUploadAsync(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private largeFileCopy(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 1

    .line 225
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initCopyPart()V

    .line 226
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 228
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->initMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    goto :goto_0

    .line 231
    :cond_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    :goto_0
    return-void
.end method

.method private listMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 4

    .line 298
    new-instance v0, Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    .line 300
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 301
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 302
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 303
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setHost(Ljava/lang/String;)V

    .line 304
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 306
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setSign(Ljava/lang/String;)V

    .line 309
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 311
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    const-string v1, "ListPartsRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 313
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$4;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$4;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->listPartsAsync(Lcom/tencent/cos/xml/model/object/ListPartsRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private reportException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 131
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportCopyTaskClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Ljava/util/Map;)V

    :cond_0
    if-eqz p3, :cond_1

    .line 134
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p2, p1, p3, v0}, Lcom/tencent/cos/xml/CosTrackService;->reportCopyTaskServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlServiceException;Ljava/util/Map;)V

    :cond_1
    return-void
.end method

.method private smallFileCopy()V
    .locals 4

    .line 182
    new-instance v0, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    .line 183
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 185
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 186
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 187
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 188
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setHost(Ljava/lang/String;)V

    .line 189
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 191
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setSign(Ljava/lang/String;)V

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CopyObjectRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    const-string v1, "CopyObjectRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 198
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$2;

    invoke-direct {v2, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$2;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->internalCopyObjectAsync(Lcom/tencent/cos/xml/model/object/CopyObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private updateSlicePart(Lcom/tencent/cos/xml/model/object/ListPartsResult;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 338
    iget-object v0, p1, Lcom/tencent/cos/xml/model/object/ListPartsResult;->listParts:Lcom/tencent/cos/xml/model/tag/ListParts;

    if-eqz v0, :cond_1

    .line 339
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/ListPartsResult;->listParts:Lcom/tencent/cos/xml/model/tag/ListParts;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/tag/ListParts;->parts:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 341
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 342
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    iget-object v2, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 343
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    iget-object v2, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;

    const/4 v2, 0x1

    .line 344
    iput-boolean v2, v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->isAlreadyUpload:Z

    .line 345
    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    iput-object v0, v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->eTag:Ljava/lang/String;

    .line 346
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    goto :goto_0

    :cond_1
    return-void
.end method

.method private uploadPartCopy(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 14

    .line 355
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyPartStructMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 356
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;

    .line 357
    iget-boolean v3, v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->isAlreadyUpload:Z

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_0

    .line 359
    new-instance v1, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    iget v7, v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->partNumber:I

    iget-object v8, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    iget-object v9, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    iget-wide v10, v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->start:J

    iget-wide v12, v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;->end:J

    move-object v4, v1

    invoke-direct/range {v4 .. v13}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;JJ)V

    .line 362
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->region:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setRegion(Ljava/lang/String;)V

    .line 364
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 365
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 366
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 367
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->host:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setHost(Ljava/lang/String;)V

    .line 368
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 370
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v3, :cond_1

    .line 371
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    invoke-interface {v3, v1}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setSign(Ljava/lang/String;)V

    .line 373
    :cond_1
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 375
    const-string v3, "UploadPartCopyRequest"

    invoke-virtual {p0, v1, v3}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 377
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadPartCopyRequestList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    new-instance v3, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$5;

    invoke-direct {v3, p0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$5;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$CopyPartStruct;)V

    invoke-virtual {p1, v1, v3}, Lcom/tencent/cos/xml/CosXmlSimpleService;->copyObjectAsync(Lcom/tencent/cos/xml/model/object/UploadPartCopyRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 409
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_3

    .line 410
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->largeCopyStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;

    invoke-interface {p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;->onUploadPartCopy()V

    :cond_3
    return-void
.end method


# virtual methods
.method protected buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;
    .locals 8

    .line 579
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->region:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->bucket:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosPath:Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headers:Ljava/util/Map;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->queries:Ljava/util/Map;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;Ljava/util/Map;Ljava/util/Map;)V

    return-object v7
.end method

.method protected buildCOSXMLTaskResult(Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 2

    .line 586
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;-><init>()V

    if-eqz p1, :cond_0

    .line 587
    instance-of v1, p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;

    if-eqz v1, :cond_0

    .line 588
    check-cast p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;

    .line 589
    iget v1, p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;->httpCode:I

    iput v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->httpCode:I

    .line 590
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;->httpMessage:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->httpMessage:Ljava/lang/String;

    .line 591
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;->headers:Ljava/util/Map;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->headers:Ljava/util/Map;

    .line 592
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;->copyObject:Lcom/tencent/cos/xml/model/tag/CopyObject;

    iget-object v1, v1, Lcom/tencent/cos/xml/model/tag/CopyObject;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->eTag:Ljava/lang/String;

    .line 593
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/CopyObjectResult;->accessUrl:Ljava/lang/String;

    iput-object p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->accessUrl:Ljava/lang/String;

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 594
    instance-of v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    if-eqz v1, :cond_1

    .line 595
    check-cast p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    .line 596
    iget v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->httpCode:I

    iput v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->httpCode:I

    .line 597
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->httpMessage:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->httpMessage:Ljava/lang/String;

    .line 598
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->headers:Ljava/util/Map;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->headers:Ljava/util/Map;

    .line 599
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    iget-object v1, v1, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->eTag:Ljava/lang/String;

    .line 600
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->accessUrl:Ljava/lang/String;

    iput-object p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$COSXMLCopyTaskResult;->accessUrl:Ljava/lang/String;

    :cond_1
    :goto_0
    return-object v0
.end method

.method protected copy()V
    .locals 1

    .line 177
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    .line 178
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->run()V

    return-void
.end method

.method protected encounterError(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 1

    .line 572
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 573
    :cond_0
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 574
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->largeCopyStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copyObjectRequest:Lcom/tencent/cos/xml/model/object/CopyObjectRequest;

    invoke-interface {p1, v0, p2, p3}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$LargeCopyStateListener;->onFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return-void
.end method

.method public getUploadId()Ljava/lang/String;
    .locals 1

    .line 610
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->uploadId:Ljava/lang/String;

    return-object v0
.end method

.method protected internalCancel(Z)V
    .locals 1

    .line 559
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V

    .line 560
    iget-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->isLargeCopy:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->abortMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    :cond_0
    return-void
.end method

.method protected internalCompleted()V
    .locals 0

    .line 539
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clear()V

    return-void
.end method

.method protected internalFailed()V
    .locals 2

    .line 544
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V

    return-void
.end method

.method protected internalPause(Z)V
    .locals 3

    .line 551
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;

    move-result-object v0

    .line 552
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    .line 553
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v1

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/tencent/cos/xml/CosTrackService;->reportCopyTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V

    .line 554
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V

    return-void
.end method

.method protected internalResume()V
    .locals 2

    .line 565
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->WAITING:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 566
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 567
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copy()V

    return-void
.end method

.method protected run()V
    .locals 3

    .line 614
    new-instance v0, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    iget-object v1, v1, Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    iget-object v2, v2, Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;->cosPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    .line 615
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->copySourceStruct:Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;

    iget-object v1, v1, Lcom/tencent/cos/xml/model/object/CopyObjectRequest$CopySourceStruct;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 616
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 618
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_0

    .line 619
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setSign(Ljava/lang/String;)V

    .line 622
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    const-string v1, "HeadObjectRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 624
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$8;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$8;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setTaskStateListener(Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;)V

    .line 631
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 632
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$9;

    invoke-direct {v2, p0}, Lcom/tencent/cos/xml/transfer/COSXMLCopyTask$9;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLCopyTask;)V

    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->headObjectAsync(Lcom/tencent/cos/xml/model/object/HeadObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method
