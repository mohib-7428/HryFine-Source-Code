.class public final Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;
.super Lcom/tencent/cos/xml/transfer/COSXMLTask;
.source "COSXMLUploadTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;,
        Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskRequest;,
        Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;,
        Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;,
        Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;
    }
.end annotation


# static fields
.field private static executor:Ljava/util/concurrent/Executor;


# instance fields
.field private ALREADY_SEND_DATA_LEN:Ljava/util/concurrent/atomic/AtomicLong;

.field private SYNC_UPLOAD_PART:Ljava/lang/Object;

.field private final TAG:Ljava/lang/String;

.field private UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

.field private bytes:[B

.field private clientTraceId:Ljava/lang/String;

.field private completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

.field private fileLength:J

.field forceSimpleUpload:Z

.field private headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

.field httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

.field private initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

.field private inputStream:Ljava/io/InputStream;

.field private isSliceUpload:Z

.field private listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

.field protected multiUploadSizeDivision:J

.field private multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

.field private partStructMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;",
            ">;"
        }
    .end annotation
.end field

.field priorityLow:Z

.field private putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

.field private sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private simpleAlreadySendDataLen:J

.field protected sliceSize:J

.field srcPath:Ljava/lang/String;

.field private startTime:J

.field private final uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

.field private uploadId:Ljava/lang/String;

.field private uploadPartRequestLongMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/tencent/cos/xml/model/object/UploadPartRequest;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private uri:Landroid/net/Uri;

.field private url:Ljava/net/URL;

.field private urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

.field private weightStrategy:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 102
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/PutObjectRequest;Ljava/lang/String;)V
    .locals 3

    .line 246
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    .line 248
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUrl()Ljava/net/URL;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    .line 249
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUrlUploadPolicy()Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    .line 250
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    .line 251
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getData()[B

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bytes:[B

    .line 252
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    .line 254
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getQueryString()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->queries:Ljava/util/Map;

    .line 255
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    .line 256
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getNoSignHeaders()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->noSignHeaders:Ljava/util/Set;

    .line 257
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->isNeedMD5()Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isNeedMd5:Z

    .line 258
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    .line 259
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->host:Ljava/lang/String;

    .line 260
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    .line 261
    iput-object p3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    .line 262
    invoke-virtual {p2}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->isPriorityLow()Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->priorityLow:Z

    return-void
.end method

.method private constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 200
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLTask;-><init>()V

    .line 100
    const-string v0, "UploadTask"

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 129
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isSliceUpload:Z

    .line 145
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->SYNC_UPLOAD_PART:Ljava/lang/Object;

    const-wide/16 v1, 0x0

    .line 146
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->startTime:J

    .line 147
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->simpleAlreadySendDataLen:J

    .line 149
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->priorityLow:Z

    .line 161
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 163
    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$1;)V

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->weightStrategy:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;

    .line 169
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 171
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$1;

    invoke-direct {v0, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$1;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    .line 201
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    .line 202
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    .line 203
    iput-object p3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    .line 204
    iput-object p4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    .line 205
    new-instance p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-direct {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 215
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    .line 217
    iput-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    .locals 0

    .line 239
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 209
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    .line 211
    iput-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;Ljava/lang/String;)V
    .locals 0

    .line 221
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    .line 223
    iput-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    .line 224
    iput-object p7, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;)V
    .locals 0

    .line 228
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    .line 230
    iput-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0

    .line 234
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;-><init>(Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bytes:[B

    return-void
.end method

.method private abortMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 4

    .line 1075
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 1076
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1078
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setRegion(Ljava/lang/String;)V

    .line 1079
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 1081
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v1, :cond_1

    .line 1082
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    invoke-interface {v1, v0}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setSign(Ljava/lang/String;)V

    .line 1084
    :cond_1
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 1086
    const-string v1, "AbortMultiUploadRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 1088
    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$14;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$14;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-virtual {p1, v0, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->abortMultiUploadAsync(Lcom/tencent/cos/xml/model/object/AbortMultiUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method static synthetic access$100(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadPart(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->dispatchInitMultipleUpload(Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/model/object/ListPartsRequest;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/net/URL;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/object/ListPartsResult;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->updateSlicePart(Lcom/tencent/cos/xml/model/object/ListPartsResult;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->openUploadFileStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/tag/ListParts;Ljava/io/InputStream;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->verifyUploadParts(Lcom/tencent/cos/xml/model/tag/ListParts;Ljava/io/InputStream;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->reTrans()V

    return-void
.end method

.method static synthetic access$1900()Ljava/util/concurrent/Executor;
    .locals 1

    .line 98
    sget-object v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->executor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method static synthetic access$200(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/model/object/HeadObjectResult;
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headObjectToCheckCRC64()Lcom/tencent/cos/xml/model/object/HeadObjectResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onTransferComplete(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->ALREADY_SEND_DATA_LEN:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->weightStrategy:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$WeightStrategy;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/util/Map;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadPartRequestLongMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)J
    .locals 2

    .line 98
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    return-wide v0
.end method

.method static synthetic access$2700(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/lang/Object;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->SYNC_UPLOAD_PART:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->reportException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return-void
.end method

.method static synthetic access$3000(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onUpdateInProgress()V

    return-void
.end method

.method static synthetic access$502(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;J)J
    .locals 0

    .line 98
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->simpleAlreadySendDataLen:J

    return-wide p1
.end method

.method static synthetic access$600(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;JJ)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->dispatchProgressChange(JJ)V

    return-void
.end method

.method static synthetic access$700(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/model/object/PutObjectRequest;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    return-object p0
.end method

.method static synthetic access$800(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static synthetic access$900(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    return-object p0
.end method

.method private clear()V
    .locals 1

    .line 1102
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadPartRequestLongMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 1103
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1105
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 1106
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    return-void
.end method

.method private completeMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 5

    .line 877
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 879
    new-instance v0, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    .line 881
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setRegion(Ljava/lang/String;)V

    .line 882
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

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

    .line 883
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    .line 884
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget v3, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    iget-object v1, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->eTag:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setPartNumberAndETag(ILjava/lang/String;)V

    goto :goto_0

    .line 887
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-boolean v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isNeedMd5:Z

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setNeedMD5(Z)V

    .line 888
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    invoke-direct {p0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getCustomCompleteHeaders(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 889
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 890
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 891
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setHost(Ljava/lang/String;)V

    .line 892
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 894
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_1

    .line 895
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setSign(Ljava/lang/String;)V

    .line 897
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 899
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    const-string v1, "CompleteMultiUploadRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 900
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 902
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$13;

    invoke-direct {v2, p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$13;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;I)V

    invoke-virtual {p1, v1, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->completeMultiUploadAsync(Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private dispatchInitMultipleUpload(Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;)V
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipleUploadListener:Lcom/tencent/cos/xml/transfer/InitMultipleUploadListener;

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipleUploadListener:Lcom/tencent/cos/xml/transfer/InitMultipleUploadListener;

    invoke-interface {v0, p1}, Lcom/tencent/cos/xml/transfer/InitMultipleUploadListener;->onSuccess(Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;)V

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->internalInitMultipleUploadListener:Lcom/tencent/cos/xml/transfer/InitMultipleUploadListener;

    if-eqz v0, :cond_1

    .line 339
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->internalInitMultipleUploadListener:Lcom/tencent/cos/xml/transfer/InitMultipleUploadListener;

    invoke-interface {v0, p1}, Lcom/tencent/cos/xml/transfer/InitMultipleUploadListener;->onSuccess(Lcom/tencent/cos/xml/model/tag/InitiateMultipartUpload;)V

    :cond_1
    return-void
.end method

.method private dispatchProgressChange(JJ)V
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz v0, :cond_0

    .line 325
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    .line 328
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->internalProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz v0, :cond_1

    .line 329
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->internalProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    :cond_1
    return-void
.end method

.method private getCRCValue(Lcom/tencent/cos/xml/model/object/HeadObjectResult;)Ljava/lang/String;
    .locals 2

    .line 758
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/HeadObjectResult;->headers:Ljava/util/Map;

    const-string v0, "x-cos-hash-crc64ecma"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_0

    .line 759
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 760
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getContentTypeByHeaders(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 1409
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1411
    :cond_0
    const-string v1, "Content-Type"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_1

    .line 1412
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1413
    :cond_1
    const-string v1, "content-type"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    :cond_2
    if-eqz v1, :cond_3

    .line 1415
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1416
    :cond_3
    const-string v1, "Content-type"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/List;

    :cond_4
    if-eqz v1, :cond_5

    .line 1419
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    const/4 p1, 0x0

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    :cond_5
    :goto_0
    return-object v0
.end method

.method private getCustomCompleteHeaders(Ljava/util/Map;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 1401
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    return-object p1

    .line 1403
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1404
    const-string p1, "Content-Type"

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getIndexOfParts(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/ListParts$Part;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1279
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 1280
    iget-object v1, v1, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    const/4 p1, -0x1

    return p1

    .line 1285
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    move v3, v0

    move v0, v2

    move v4, v0

    :goto_0
    if-ge v0, v1, :cond_2

    .line 1286
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 1287
    iget-object v6, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/2addr v4, v2

    if-eq v6, v4, :cond_1

    goto :goto_1

    .line 1291
    :cond_1
    iget-object v3, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/lit8 v3, v0, 0x1

    move v7, v3

    move v3, v0

    move v0, v7

    goto :goto_0

    :cond_2
    :goto_1
    return v3
.end method

.method private headObjectToCheckCRC64()Lcom/tencent/cos/xml/model/object/HeadObjectResult;
    .locals 6

    .line 739
    :try_start_0
    new-instance v0, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    .line 740
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 741
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 742
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->headObject(Lcom/tencent/cos/xml/model/object/HeadObjectRequest;)Lcom/tencent/cos/xml/model/object/HeadObjectResult;

    move-result-object v0

    .line 743
    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getCRCValue(Lcom/tencent/cos/xml/model/object/HeadObjectResult;)Ljava/lang/String;

    move-result-object v1

    .line 744
    invoke-static {v1}, Lcom/tencent/cos/xml/utils/DigestUtils;->getBigIntFromString(Ljava/lang/String;)J

    move-result-wide v1

    .line 745
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->openUploadFileStream()Ljava/io/InputStream;

    move-result-object v3

    .line 746
    invoke-static {v3}, Lcom/tencent/cos/xml/utils/DigestUtils;->getCRC64(Ljava/io/InputStream;)J

    move-result-wide v4

    .line 747
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v1, v1, v4

    if-nez v1, :cond_0

    return-object v0

    :catch_0
    move-exception v0

    .line 752
    const-string v1, "UploadTask"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private initMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 4

    .line 451
    new-instance v0, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    .line 452
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRegion(Ljava/lang/String;)V

    .line 454
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 455
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 456
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 457
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setHost(Ljava/lang/String;)V

    .line 458
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 460
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getContentTypeByHeaders(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    .line 463
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    if-eqz v0, :cond_0

    .line 464
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 466
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 467
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/QCloudStringUtils;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 468
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 472
    :try_start_0
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    const-string v2, "Content-Type"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setRequestHeaders(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_0 .. :try_end_0} :catch_0

    .line 477
    :catch_0
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_3

    .line 478
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setSign(Ljava/lang/String;)V

    .line 480
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 482
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;->getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->setDomainName(Ljava/lang/String;)V

    .line 484
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    const-string v1, "InitMultipartUploadRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 486
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 487
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$5;

    invoke-direct {v2, p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$5;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;I)V

    invoke-virtual {p1, v1, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->initMultipartUploadAsync(Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private initSlicePart(JJI)V
    .locals 9

    .line 1172
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    div-long v0, p3, v0

    long-to-int v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v0, :cond_0

    .line 1175
    new-instance v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    invoke-direct {v4, v3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$1;)V

    .line 1176
    iput-boolean v1, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->isAlreadyUpload:Z

    add-int v3, p5, v2

    .line 1177
    iput v3, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    int-to-long v5, v2

    .line 1178
    iget-wide v7, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    mul-long/2addr v5, v7

    add-long/2addr v5, p1

    iput-wide v5, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    .line 1179
    iget-wide v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    iput-wide v5, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    .line 1180
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    iget v5, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1183
    :cond_0
    iget-wide v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    rem-long v4, p3, v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_1

    .line 1184
    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    invoke-direct {v2, v3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$1;)V

    .line 1185
    iput-boolean v1, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->isAlreadyUpload:Z

    add-int v1, p5, v0

    .line 1186
    iput v1, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    int-to-long v3, v0

    .line 1187
    iget-wide v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    mul-long/2addr v3, v5

    add-long/2addr v3, p1

    iput-wide v3, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    add-long/2addr p1, p3

    .line 1188
    iget-wide p3, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    sub-long/2addr p1, p3

    iput-wide p1, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    .line 1189
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    iget p2, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    .line 1193
    :cond_1
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    add-int/2addr p5, v0

    add-int/lit8 p5, p5, -0x1

    invoke-virtual {p1, p5}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 1194
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    return-void
.end method

.method private isFixSliceSize(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/ListParts$Part;",
            ">;)Z"
        }
    .end annotation

    .line 1263
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 1264
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    iget-object v2, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1265
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    iget-object v2, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    .line 1266
    iget-wide v1, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->size:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private listMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 4

    .line 565
    new-instance v0, Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    .line 566
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setRegion(Ljava/lang/String;)V

    .line 567
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 568
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 569
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 570
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setHost(Ljava/lang/String;)V

    .line 571
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 573
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_0

    .line 574
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setSign(Ljava/lang/String;)V

    .line 576
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->setDomainName(Ljava/lang/String;)V

    .line 577
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    const-string v1, "ListPartsRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 579
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$7;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$7;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setTaskStateListener(Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;)V

    .line 586
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/ListPartsRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 587
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 589
    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$8;

    invoke-direct {v1, p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$8;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;I)V

    invoke-virtual {p0, p1, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listAllPartsAsync(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private multiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 6

    .line 442
    iget-wide v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    const/4 v5, 0x1

    const-wide/16 v1, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initSlicePart(JJI)V

    .line 443
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 444
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    goto :goto_0

    .line 446
    :cond_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    :goto_0
    return-void
.end method

.method private multiUploadPart(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 16

    move-object/from16 v1, p0

    .line 770
    iget-object v2, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    monitor-enter v2

    .line 771
    :try_start_0
    iget-object v0, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 772
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    .line 774
    iget-boolean v5, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->isAlreadyUpload:Z

    if-nez v5, :cond_6

    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-nez v5, :cond_6

    .line 778
    iget-object v3, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 779
    new-instance v3, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    iget-object v6, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v7, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget v8, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    iget-object v9, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    iget-wide v10, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    iget-wide v12, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    iget-object v14, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    move-object v5, v3

    invoke-direct/range {v5 .. v14}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JJLjava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 781
    :goto_1
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    if-eqz v5, :cond_1

    .line 782
    new-instance v3, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    iget-object v7, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v8, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget v9, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    iget-object v10, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    iget-wide v11, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    iget-wide v13, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    iget-object v15, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    move-object v6, v3

    invoke-direct/range {v6 .. v15}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;-><init>(Ljava/lang/String;Ljava/lang/String;ILandroid/net/Uri;JJLjava/lang/String;)V

    .line 784
    :cond_1
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    if-eqz v5, :cond_2

    .line 785
    new-instance v3, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    iget-object v7, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v8, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget v9, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    iget-object v10, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    iget-wide v11, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    iget-wide v13, v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    iget-object v15, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    move-object v6, v3

    invoke-direct/range {v6 .. v15}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/net/URL;JJLjava/lang/String;)V

    .line 789
    :cond_2
    iget-boolean v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->priorityLow:Z

    if-eqz v5, :cond_3

    .line 790
    invoke-virtual {v3}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setPriorityLow()V

    .line 792
    :cond_3
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setRegion(Ljava/lang/String;)V

    .line 793
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    const/4 v6, 0x0

    if-nez v5, :cond_4

    .line 794
    iget-boolean v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isNeedMd5:Z

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setNeedMD5(Z)V

    goto :goto_2

    .line 796
    :cond_4
    invoke-virtual {v3, v6}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setNeedMD5(Z)V

    .line 798
    :goto_2
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 799
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 800
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 801
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->host:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setHost(Ljava/lang/String;)V

    .line 802
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 803
    new-instance v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$10;

    invoke-direct {v5, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$10;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setOnRequestWeightListener(Lcom/tencent/cos/xml/model/CosXmlRequest$OnRequestWeightListener;)V

    .line 810
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v5, :cond_5

    .line 811
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    invoke-interface {v5, v3}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setSign(Ljava/lang/String;)V

    .line 814
    :cond_5
    const-string v5, "UploadPartRequest"

    invoke-virtual {v1, v3, v5}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 816
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadPartRequestLongMap:Ljava/util/Map;

    const-wide/16 v7, 0x0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 818
    new-instance v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$11;

    invoke-direct {v5, v1, v3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$11;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/object/UploadPartRequest;)V

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V

    .line 831
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 833
    iget-object v5, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    .line 834
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$12;

    invoke-direct {v7, v1, v3, v5, v4}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$12;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Lcom/tencent/cos/xml/model/object/UploadPartRequest;ILcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;)V

    move-object/from16 v4, p1

    invoke-virtual {v4, v3, v7}, Lcom/tencent/cos/xml/CosXmlSimpleService;->uploadPartAsync(Lcom/tencent/cos/xml/model/object/UploadPartRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    move v3, v6

    goto/16 :goto_0

    :cond_6
    move-object/from16 v4, p1

    goto/16 :goto_0

    .line 868
    :cond_7
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_8

    .line 869
    iget-object v0, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_8

    .line 870
    iget-wide v2, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    invoke-direct {v1, v2, v3, v2, v3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->dispatchProgressChange(JJ)V

    .line 871
    iget-object v0, v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    invoke-interface {v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;->onUploadParts()V

    :cond_8
    return-void

    :catchall_0
    move-exception v0

    .line 868
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private onTransferComplete(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V
    .locals 2

    .line 951
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-virtual {p1, v0}, Lcom/tencent/cos/xml/model/CosXmlRequest;->attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    .line 952
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 953
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 954
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportUploadTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V

    .line 955
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    invoke-interface {v0, p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;->onCompleted(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V

    return-void
.end method

.method private onUpdateInProgress()V
    .locals 3

    .line 674
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->IN_PROGRESS:Lcom/tencent/cos/xml/transfer/TransferState;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    .line 675
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->waitTimeoutTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 676
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->waitTimeoutTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_0
    return-void
.end method

.method private openUploadFileStream()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 683
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 684
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 685
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_2

    .line 686
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 689
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 687
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Open src file failed, Application context is null!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 691
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "There is no src file path or uri!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private reTrans()V
    .locals 1

    const/4 v0, 0x0

    .line 1328
    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    .line 1329
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->startUpload()V

    return-void
.end method

.method private reportException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 2

    if-nez p1, :cond_0

    .line 429
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;

    move-result-object p1

    :cond_0
    if-eqz p2, :cond_1

    .line 433
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportUploadTaskClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;)V

    :cond_1
    if-eqz p3, :cond_2

    .line 436
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p2, p1, p3, v0}, Lcom/tencent/cos/xml/CosTrackService;->reportUploadTaskServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;)V

    :cond_2
    return-void
.end method

.method private simpleUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V
    .locals 4

    .line 344
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bytes:[B

    if-eqz v0, :cond_0

    .line 345
    new-instance v0, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bytes:[B

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    goto :goto_0

    .line 346
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_1

    .line 347
    new-instance v0, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    goto :goto_0

    .line 348
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_2

    .line 349
    new-instance v0, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    goto :goto_0

    .line 350
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    if-eqz v0, :cond_3

    .line 351
    new-instance v0, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    goto :goto_0

    .line 353
    :cond_3
    new-instance v0, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    .line 356
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 357
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    if-eqz v0, :cond_4

    .line 358
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setNeedMD5(Z)V

    goto :goto_1

    .line 360
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-boolean v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isNeedMd5:Z

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setNeedMD5(Z)V

    .line 363
    :goto_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 364
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 365
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 366
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setHost(Ljava/lang/String;)V

    .line 367
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 369
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v0, :cond_5

    .line 370
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-interface {v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setSign(Ljava/lang/String;)V

    .line 372
    :cond_5
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    const-string v1, "PutObjectRequest"

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 374
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$2;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$2;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setTaskStateListener(Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;)V

    .line 383
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    new-instance v1, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$3;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$3;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V

    .line 390
    iget-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->priorityLow:Z

    if-eqz v0, :cond_6

    .line 391
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setPriorityLow()V

    .line 393
    :cond_6
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 394
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 396
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$4;

    invoke-direct {v2, p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$4;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;I)V

    invoke-virtual {p1, v1, v2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->internalPutObjectAsync(Lcom/tencent/cos/xml/model/object/PutObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private updateSlicePart(Lcom/tencent/cos/xml/model/object/ListPartsResult;)V
    .locals 11

    if-eqz p1, :cond_4

    .line 1206
    iget-object v0, p1, Lcom/tencent/cos/xml/model/object/ListPartsResult;->listParts:Lcom/tencent/cos/xml/model/tag/ListParts;

    if-eqz v0, :cond_4

    .line 1207
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/ListPartsResult;->listParts:Lcom/tencent/cos/xml/model/tag/ListParts;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/tag/ListParts;->parts:Ljava/util/List;

    if-eqz p1, :cond_4

    .line 1208
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 1209
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isFixSliceSize(Ljava/util/List;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1210
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 1211
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    iget-object v3, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1212
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    iget-object v3, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    .line 1213
    iput-boolean v1, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->isAlreadyUpload:Z

    .line 1214
    iget-object v3, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    iput-object v3, v2, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->eTag:Ljava/lang/String;

    .line 1215
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 1216
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->ALREADY_SEND_DATA_LEN:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->size:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto :goto_0

    .line 1222
    :cond_1
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$15;

    invoke-direct {v0, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$15;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1233
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getIndexOfParts(Ljava/util/List;)I

    move-result v0

    if-gez v0, :cond_2

    return-void

    .line 1237
    :cond_2
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-wide v6, v3

    move v3, v2

    :goto_1
    if-gt v3, v0, :cond_3

    .line 1240
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 1241
    new-instance v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;

    const/4 v8, 0x0

    invoke-direct {v5, v8}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$1;)V

    add-int/lit8 v3, v3, 0x1

    .line 1242
    iput v3, v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->partNumber:I

    .line 1243
    iput-wide v6, v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->offset:J

    .line 1244
    iget-object v8, v4, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->size:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    .line 1245
    iget-object v4, v4, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    iput-object v4, v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->eTag:Ljava/lang/String;

    .line 1246
    iput-boolean v1, v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->isAlreadyUpload:Z

    .line 1247
    iget-wide v8, v5, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$SlicePartStruct;->sliceSize:J

    add-long/2addr v6, v8

    .line 1248
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1251
    :cond_3
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->ALREADY_SEND_DATA_LEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 1252
    iget-wide v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    sub-long v8, v3, v6

    add-int/lit8 v10, v0, 0x2

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initSlicePart(JJI)V

    :goto_2
    if-gt v2, v0, :cond_4

    .line 1254
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method private verifyUploadParts(Lcom/tencent/cos/xml/model/tag/ListParts;Ljava/io/InputStream;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 697
    iget-object p1, p1, Lcom/tencent/cos/xml/model/tag/ListParts;->parts:Ljava/util/List;

    .line 698
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$9;

    invoke-direct {v0, p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$9;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 709
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isFixSliceSize(Ljava/util/List;)Z

    move-result v0

    .line 712
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v3, v1

    move v4, v2

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;

    .line 713
    iget-object v6, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    if-eqz v3, :cond_0

    add-int/lit8 v3, v4, 0x1

    if-ne v3, v6, :cond_0

    move v3, v1

    goto :goto_1

    :cond_0
    move v3, v2

    :goto_1
    if-nez v0, :cond_1

    if-nez v3, :cond_1

    return v1

    :cond_1
    sub-int v4, v6, v4

    sub-int/2addr v4, v1

    int-to-long v7, v4

    .line 720
    iget-wide v9, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    mul-long/2addr v7, v9

    iget-object v4, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->size:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {p2, v7, v8, v9, v10}, Lcom/tencent/cos/xml/utils/DigestUtils;->getCOSMd5(Ljava/io/InputStream;JJ)Ljava/lang/String;

    move-result-object v4

    .line 721
    iget-object v7, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 722
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "verify upload parts failed, part number "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->partNumber:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", etag "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v5, Lcom/tencent/cos/xml/model/tag/ListParts$Part;->eTag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", but local md5 is "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UploadTask"

    invoke-static {p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iProcess(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_2
    move v4, v6

    goto :goto_0

    :cond_3
    return v1
.end method


# virtual methods
.method protected buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;
    .locals 8

    .line 1112
    new-instance v7, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->region:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headers:Ljava/util/Map;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->queries:Ljava/util/Map;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    return-object v7
.end method

.method protected buildCOSXMLTaskResult(Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 3

    .line 1119
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;-><init>()V

    if-eqz p1, :cond_0

    .line 1121
    iget v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->httpCode:I

    iput v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->httpCode:I

    .line 1122
    iget-object v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->httpMessage:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->httpMessage:Ljava/lang/String;

    .line 1123
    iget-object v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->headers:Ljava/util/Map;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->headers:Ljava/util/Map;

    .line 1124
    iget-object v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->accessUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->accessUrl:Ljava/lang/String;

    .line 1127
    :cond_0
    instance-of v1, p1, Lcom/tencent/cos/xml/model/object/PutObjectResult;

    if-eqz v1, :cond_1

    .line 1128
    check-cast p1, Lcom/tencent/cos/xml/model/object/PutObjectResult;

    .line 1129
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/PutObjectResult;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->eTag:Ljava/lang/String;

    .line 1130
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectResult;->picUploadResult()Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->picUploadResult:Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    .line 1131
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/PutObjectResult;->callbackResult:Lcom/tencent/cos/xml/model/tag/CallbackResult;

    iput-object p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->callbackResult:Lcom/tencent/cos/xml/model/tag/CallbackResult;

    goto :goto_0

    .line 1132
    :cond_1
    instance-of v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    if-eqz v1, :cond_2

    .line 1133
    check-cast p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;

    .line 1134
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    if-eqz v1, :cond_3

    .line 1135
    iget-object v1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    iget-object v1, v1, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->eTag:Ljava/lang/String;

    .line 1136
    new-instance v1, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    invoke-direct {v1}, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;-><init>()V

    .line 1137
    iget-object v2, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->getOriginInfo()Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;

    move-result-object v2

    iput-object v2, v1, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;->originalInfo:Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;

    .line 1138
    iget-object v2, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    iget-object v2, v2, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->processResults:Ljava/util/List;

    iput-object v2, v1, Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;->processResults:Ljava/util/List;

    .line 1139
    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->picUploadResult:Lcom/tencent/cos/xml/model/tag/pic/PicUploadResult;

    .line 1140
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/CompleteMultiUploadResult;->completeMultipartUpload:Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/tag/CompleteMultipartUploadResult;->callbackResult:Lcom/tencent/cos/xml/model/tag/CallbackResult;

    iput-object p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->callbackResult:Lcom/tencent/cos/xml/model/tag/CallbackResult;

    goto :goto_0

    .line 1142
    :cond_2
    instance-of v1, p1, Lcom/tencent/cos/xml/model/object/HeadObjectResult;

    if-eqz v1, :cond_3

    .line 1143
    check-cast p1, Lcom/tencent/cos/xml/model/object/HeadObjectResult;

    .line 1144
    iget-object p1, p1, Lcom/tencent/cos/xml/model/object/HeadObjectResult;->eTag:Ljava/lang/String;

    iput-object p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$COSXMLUploadTaskResult;->eTag:Ljava/lang/String;

    :cond_3
    :goto_0
    return-object v0
.end method

.method cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V
    .locals 2

    .line 1041
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    if-eqz v0, :cond_0

    .line 1043
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 1046
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->putObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    if-eqz v0, :cond_1

    .line 1048
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 1050
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->initMultipartUploadRequest:Lcom/tencent/cos/xml/model/object/InitMultipartUploadRequest;

    if-eqz v0, :cond_2

    .line 1052
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 1054
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->listPartsRequest:Lcom/tencent/cos/xml/model/object/ListPartsRequest;

    if-eqz v0, :cond_3

    .line 1056
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 1059
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadPartRequestLongMap:Ljava/util/Map;

    if-eqz v0, :cond_4

    .line 1060
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 1061
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1062
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1063
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-virtual {p1, v1, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    goto :goto_0

    .line 1067
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->completeMultiUploadRequest:Lcom/tencent/cos/xml/model/object/CompleteMultiUploadRequest;

    if-eqz v0, :cond_5

    .line 1069
    invoke-virtual {p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    :cond_5
    return-void
.end method

.method protected checkParameter()Z
    .locals 10

    .line 267
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bytes:[B

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    if-nez v0, :cond_1

    .line 269
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return v3

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 271
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    new-instance v2, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    const-string v6, ""

    invoke-direct {v2, v4, v5, v6}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v5, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 272
    invoke-virtual {v5}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v5

    const-string v6, "source is is invalid: null"

    invoke-direct {v4, v5, v6}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    .line 271
    invoke-interface {v0, v2, v4, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;->onFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return v3

    .line 276
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 277
    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 278
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 286
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    goto :goto_1

    .line 279
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_4

    return v3

    .line 280
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 281
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    new-instance v2, Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bucket:Ljava/lang/String;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosPath:Ljava/lang/String;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    invoke-direct {v2, v4, v5, v6}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v5, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 282
    invoke-virtual {v5}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "srcPath is is invalid: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->srcPath:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    .line 281
    invoke-interface {v0, v2, v4, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;->onFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return v3

    .line 289
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_6

    .line 290
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 292
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/util/QCloudUtils;->getUriContentLength(Landroid/net/Uri;Landroid/content/ContentResolver;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    .line 296
    :cond_6
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->url:Ljava/net/URL;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    if-eqz v0, :cond_9

    .line 297
    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;->getDownloadType()Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy$Type;

    move-result-object v0

    sget-object v1, Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy$Type;->NOTSUPPORT:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy$Type;

    if-eq v0, v1, :cond_7

    .line 298
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;->getFileLength()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    goto :goto_2

    .line 300
    :cond_7
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_8

    return v3

    .line 301
    :cond_8
    sget-object v4, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->monitor:Lcom/tencent/cos/xml/transfer/TaskStateMonitor;

    sget-object v6, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    new-instance v7, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v0, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 302
    invoke-virtual {v0}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v0

    const-string v1, "url not support download"

    invoke-direct {v7, v0, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v5, p0

    .line 301
    invoke-virtual/range {v4 .. v9}, Lcom/tencent/cos/xml/transfer/TaskStateMonitor;->sendStateMessage(Lcom/tencent/cos/xml/transfer/COSXMLTask;Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;I)V

    .line 303
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v3

    :cond_9
    :goto_2
    return v2
.end method

.method protected encounterError(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 2

    .line 1032
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1033
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1034
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;

    move-result-object p1

    :goto_0
    invoke-interface {v0, p1, p2, p3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;->onFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return-void
.end method

.method public getSendingCompleteRequest()Z
    .locals 1

    .line 1365
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public getUploadId()Ljava/lang/String;
    .locals 1

    .line 1154
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-object v0
.end method

.method protected internalCancel(Z)V
    .locals 1

    .line 1009
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V

    .line 1010
    iget-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isSliceUpload:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->abortMultiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    .line 1011
    :cond_0
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clear()V

    return-void
.end method

.method protected internalCompleted()V
    .locals 0

    .line 961
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clear()V

    return-void
.end method

.method protected internalFailed()V
    .locals 2

    .line 966
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V

    return-void
.end method

.method protected internalPause(Z)V
    .locals 3

    .line 971
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;

    move-result-object v0

    .line 972
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->httpTaskMetrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->attachMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    .line 973
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v1

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/tencent/cos/xml/CosTrackService;->reportUploadTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V

    .line 974
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cancelAllRequest(Lcom/tencent/cos/xml/CosXmlSimpleService;Z)V

    return-void
.end method

.method protected internalResume()V
    .locals 5

    .line 1016
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->WAITING:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 1017
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1020
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 1021
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1022
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadsStateListenerHandler:Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;

    move-result-object v1

    new-instance v2, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v3, Lcom/tencent/cos/xml/common/ClientErrorCode;->SINK_SOURCE_NOT_FOUND:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 1023
    invoke-virtual {v3}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v3

    const-string v4, "inputStream closed"

    invoke-direct {v2, v3, v4}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    const/4 v3, 0x0

    .line 1022
    invoke-interface {v0, v1, v2, v3}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$MultiUploadsStateListener;->onFailed(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    return-void

    .line 1027
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->upload()V

    return-void
.end method

.method public listAllPartsAsync(Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V
    .locals 7

    .line 520
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 521
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 523
    new-instance v6, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$6;

    move-object v0, v6

    move-object v1, p0

    move-object v3, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask$6;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;Ljava/util/concurrent/atomic/AtomicReference;Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/util/ArrayList;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    .line 561
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public pauseSafely()Z
    .locals 1

    .line 984
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 988
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->pause()V

    const/4 v0, 0x1

    return v0
.end method

.method public pauseSafely(Z)Z
    .locals 1

    .line 998
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sendingCompleteRequest:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1002
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->pause(Z)V

    const/4 p1, 0x1

    return p1
.end method

.method public setUploadId(Ljava/lang/String;)V
    .locals 0

    .line 1162
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadId:Ljava/lang/String;

    return-void
.end method

.method protected startUpload()V
    .locals 6

    .line 1300
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->bytes:[B

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    goto :goto_3

    .line 1305
    :cond_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUploadSizeDivision:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_3

    iget-boolean v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->forceSimpleUpload:Z

    if-eqz v2, :cond_1

    goto :goto_1

    .line 1309
    :cond_1
    iget-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    long-to-double v0, v0

    long-to-double v4, v2

    div-double/2addr v0, v4

    .line 1310
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    const-wide v4, 0x40c3880000000000L    # 10000.0

    cmpl-double v0, v0, v4

    if-lez v0, :cond_2

    .line 1312
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->fileLength:J

    long-to-double v0, v0

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    goto :goto_0

    .line 1314
    :cond_2
    iput-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->sliceSize:J

    :goto_0
    const/4 v0, 0x1

    .line 1317
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->isSliceUpload:Z

    .line 1318
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->UPLOAD_PART_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1319
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->ALREADY_SEND_DATA_LEN:Ljava/util/concurrent/atomic/AtomicLong;

    .line 1320
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->partStructMap:Ljava/util/Map;

    .line 1321
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadPartRequestLongMap:Ljava/util/Map;

    .line 1322
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->multiUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    goto :goto_2

    .line 1306
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->simpleUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    :goto_2
    return-void

    .line 1301
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->simpleUpload(Lcom/tencent/cos/xml/CosXmlSimpleService;)V

    return-void
.end method

.method protected upload()V
    .locals 2

    .line 315
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->checkParameter()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 316
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->startTime:J

    .line 317
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->clientTraceId:Ljava/lang/String;

    .line 318
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->uploadGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 319
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLUploadTask;->startUpload()V

    return-void
.end method
