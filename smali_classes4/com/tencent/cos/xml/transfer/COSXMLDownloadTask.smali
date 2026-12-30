.class public final Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;
.super Lcom/tencent/cos/xml/transfer/COSXMLTask;
.source "COSXMLDownloadTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;,
        Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskRequest;
    }
.end annotation


# static fields
.field private static final CRC_CHECK_INTERVAL:J = 0xa00000L

.field private static final MAX_RETRY:I = 0x3

.field private static final TAG:Ljava/lang/String; = "COSXMLDownloadTask"


# instance fields
.field private clientTraceId:Ljava/lang/String;

.field private crc64CheckEnabled:Z

.field private crc64Map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private crcExecutor:Ljava/util/concurrent/ExecutorService;

.field private crcLatch:Ljava/util/concurrent/CountDownLatch;

.field private eTag:Ljava/lang/String;

.field private fileOffset:J

.field private getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

.field private hasWriteDataLen:J

.field private headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

.field private lastCrcCheckPosition:J

.field private localSaveDirPath:Ljava/lang/String;

.field private localSaveFileName:Ljava/lang/String;

.field private objectKeySimplifyCheck:Z

.field private rangeEnd:J

.field private rangeStart:J

.field private retryCount:I

.field private serverCrc64:Ljava/lang/String;

.field private sharedPreferences:Landroid/content/SharedPreferences;

.field private startTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlSimpleService;Lcom/tencent/cos/xml/model/object/GetObjectRequest;)V
    .locals 8

    .line 116
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object v4

    .line 117
    invoke-virtual {p2}, Lcom/tencent/cos/xml/CosXmlSimpleService;->getConfig()Lcom/tencent/cos/xml/CosXmlServiceConfig;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getSavePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getSaveFileName()Ljava/lang/String;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 116
    invoke-direct/range {v0 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;-><init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getQueryString()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->queries:Ljava/util/Map;

    .line 119
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    .line 120
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getNoSignHeaders()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->noSignHeaders:Ljava/util/Set;

    .line 121
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getNetworkType()Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    .line 122
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->host:Ljava/lang/String;

    .line 123
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getCredentialProvider()Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    .line 124
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->isObjectKeySimplifyCheck()Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->objectKeySimplifyCheck:Z

    .line 125
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->isNeedMD5()Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->isNeedMd5:Z

    .line 127
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    const-string p2, "Range"

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 128
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const/4 p2, 0x0

    .line 129
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 130
    const-string v0, "="

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 131
    const-string v1, "-"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 132
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeStart:J

    add-int/lit8 v1, v1, 0x1

    .line 133
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeEnd:J

    .line 139
    :cond_0
    iput-boolean p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64CheckEnabled:Z

    .line 141
    :cond_1
    invoke-virtual {p3}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getFileOffset()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->fileOffset:J

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/tencent/cos/xml/CosXmlSimpleService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 101
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLTask;-><init>()V

    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64CheckEnabled:Z

    .line 78
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    const-wide/16 v1, 0x0

    .line 79
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->lastCrcCheckPosition:J

    const/4 v3, 0x0

    .line 80
    iput v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->retryCount:I

    .line 81
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    iput-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcExecutor:Ljava/util/concurrent/ExecutorService;

    .line 82
    new-instance v4, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v4, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcLatch:Ljava/util/concurrent/CountDownLatch;

    .line 85
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeStart:J

    const-wide/16 v4, -0x1

    .line 86
    iput-wide v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeEnd:J

    .line 87
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->fileOffset:J

    .line 88
    iput-boolean v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->objectKeySimplifyCheck:Z

    .line 90
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->hasWriteDataLen:J

    .line 91
    iput-wide v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->startTime:J

    .line 102
    iput-object p3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->region:Ljava/lang/String;

    .line 103
    iput-object p4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->bucket:Ljava/lang/String;

    .line 104
    iput-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    .line 105
    iput-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    .line 106
    iput-object p7, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveFileName:Ljava/lang/String;

    .line 107
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    if-eqz p1, :cond_0

    .line 109
    const-string p2, "COSXMLDOWNLOADTASK"

    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->sharedPreferences:Landroid/content/SharedPreferences;

    .line 111
    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clientTraceId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->hasWriteDataLen:J

    return-wide v0
.end method

.method static synthetic access$002(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;J)J
    .locals 0

    .line 68
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->hasWriteDataLen:J

    return-wide p1
.end method

.method static synthetic access$100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Z
    .locals 0

    .line 68
    iget-boolean p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64CheckEnabled:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Lcom/tencent/cos/xml/model/object/HeadObjectRequest;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    return-object p0
.end method

.method static synthetic access$102(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64CheckEnabled:Z

    return p1
.end method

.method static synthetic access$1102(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->eTag:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->hasExisted()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Landroid/content/SharedPreferences;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->sharedPreferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->deserializeCrcMap(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/util/Map;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J
    .locals 2

    .line 68
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64MapLastKey()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/io/File;J)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->validatePartialCrc(Ljava/io/File;J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->fileOffset:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->lastCrcCheckPosition:J

    return-wide v0
.end method

.method static synthetic access$2000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeStart:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;J)J
    .locals 0

    .line 68
    iput-wide p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->lastCrcCheckPosition:J

    return-wide p1
.end method

.method static synthetic access$2100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeEnd:J

    return-wide v0
.end method

.method static synthetic access$2200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJJ)V
    .locals 0

    .line 68
    invoke-direct/range {p0 .. p6}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->realDownload(JJJ)V

    return-void
.end method

.method static synthetic access$2300(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getDownloadPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->save(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJZ)V
    .locals 0

    .line 68
    invoke-direct/range {p0 .. p5}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->calculateFileCrc(JJZ)V

    return-void
.end method

.method static synthetic access$500(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Lcom/tencent/cos/xml/model/object/GetObjectRequest;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    return-object p0
.end method

.method static synthetic access$600(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->serverCrc64:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$602(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->serverCrc64:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->handleCrcCheckFailure()V

    return-void
.end method

.method static synthetic access$900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Z
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->validateCrc64()Z

    move-result p0

    return p0
.end method

.method private calculateFileCrc(JJZ)V
    .locals 9

    .line 362
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v8, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$$ExternalSyntheticLambda3;

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$$ExternalSyntheticLambda3;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJZ)V

    invoke-interface {v0, v8}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cancelAllRequest(Z)V
    .locals 2

    .line 348
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    .line 349
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v1, v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    .line 350
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    .line 351
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    invoke-virtual {v1, v0, p1}, Lcom/tencent/cos/xml/CosXmlSimpleService;->cancel(Lcom/tencent/cos/xml/model/CosXmlRequest;Z)V

    return-void
.end method

.method private checkParameter()Z
    .locals 5

    const-string v0, "/"

    .line 145
    iget-boolean v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->objectKeySimplifyCheck:Z

    if-eqz v1, :cond_0

    .line 146
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    .line 148
    :try_start_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 150
    sget-object v3, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 151
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    new-instance v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    const-string v3, "The key in the getobject is illegal"

    invoke-direct {v1, v2, v3}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    return v3

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private declared-synchronized clear()V
    .locals 3

    monitor-enter p0

    .line 339
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->sharedPreferences:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 340
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 341
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 342
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_crc"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 343
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    :cond_0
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

.method private crc64MapLastKey()J
    .locals 6

    .line 540
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 541
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v4, v4, v1

    if-lez v4, :cond_0

    .line 542
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method private deserializeCrcMap(Ljava/lang/String;)V
    .locals 9

    .line 514
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 515
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 519
    :cond_0
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 520
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    .line 521
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 522
    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    .line 524
    :try_start_0
    aget-object v5, v4, v1

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    const/4 v7, 0x1

    .line 525
    aget-object v4, v4, v7

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 526
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 528
    :catch_0
    sget-object v4, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to parse CRC64 entry: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private getDownloadPath()Ljava/lang/String;
    .locals 4

    .line 550
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 551
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 554
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    .line 556
    :goto_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 557
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 558
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 560
    :cond_1
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveFileName:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 561
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 564
    :cond_2
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    if-eqz v2, :cond_5

    .line 565
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_3

    .line 567
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 569
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :cond_5
    :goto_1
    return-object v0
.end method

.method private getKey()Ljava/lang/String;
    .locals 5

    .line 296
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "download_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 297
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->region:Ljava/lang/String;

    .line 298
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->bucket:Ljava/lang/String;

    .line 299
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    .line 300
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-wide v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeStart:J

    .line 301
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-wide v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->rangeEnd:J

    .line 302
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-wide v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->fileOffset:J

    .line 303
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    .line 304
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveFileName:Ljava/lang/String;

    .line 305
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->eTag:Ljava/lang/String;

    .line 306
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 308
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/tencent/cos/xml/utils/DigestUtils;->getSha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 310
    :catch_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleCrcCheckFailure()V
    .locals 6

    .line 430
    sget-object v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CRC64 check failed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->retryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    iget v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->retryCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->retryCount:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    const-string v3, "CRC64 check failed"

    const/4 v4, 0x0

    if-ge v0, v1, :cond_1

    .line 433
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 436
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getDownloadPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/utils/FileUtils;->deleteFileIfExist(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 437
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    new-instance v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v5, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 438
    invoke-virtual {v5}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v5

    invoke-direct {v1, v5, v3}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    .line 437
    invoke-virtual {p0, v0, v1, v2, v4}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    return-void

    .line 444
    :cond_0
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clear()V

    .line 445
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-wide/16 v0, 0x0

    .line 446
    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->lastCrcCheckPosition:J

    .line 447
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 450
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcExecutor:Ljava/util/concurrent/ExecutorService;

    .line 452
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcLatch:Ljava/util/concurrent/CountDownLatch;

    .line 454
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->download()V

    goto :goto_0

    .line 456
    :cond_1
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    new-instance v1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v5, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 457
    invoke-virtual {v5}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v5

    invoke-direct {v1, v5, v3}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    .line 456
    invoke-virtual {p0, v0, v1, v2, v4}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    :goto_0
    return-void
.end method

.method private declared-synchronized hasExisted()Ljava/lang/String;
    .locals 3

    monitor-enter p0

    .line 332
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 333
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 335
    :cond_0
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private mergeCrcValues()Ljava/lang/String;
    .locals 12

    .line 407
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Long;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Long;

    .line 408
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 410
    sget-object v2, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "crc64Map sortedKeys= "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " lastCrcCheckPosition= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->lastCrcCheckPosition:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    new-instance v2, Ljava/math/BigInteger;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    aget-object v1, v0, v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const/16 v1, 0xa

    invoke-static {v3, v4, v1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(JI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v2

    const/4 v4, 0x1

    move-wide v5, v2

    move v2, v4

    .line 414
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 415
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 416
    array-length v3, v0

    sub-int/2addr v3, v4

    if-ne v2, v3, :cond_0

    .line 417
    iget-wide v9, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->lastCrcCheckPosition:J

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v2, 0x1

    .line 418
    aget-object v3, v0, v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    :goto_1
    sub-long/2addr v9, v7

    .line 420
    new-instance v3, Ljava/math/BigInteger;

    iget-object v11, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v11, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8, v1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(JI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v7}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v7

    .line 421
    invoke-static/range {v5 .. v10}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->combine(JJJ)J

    move-result-wide v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 426
    :cond_1
    invoke-static {v5, v6}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private realDownload(JJJ)V
    .locals 5

    .line 170
    new-instance v0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveFileName:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    .line 171
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    invoke-virtual {v0, p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setFileOffset(J)V

    .line 173
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->queries:Ljava/util/Map;

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setQueryParameters(Ljava/util/Map;)V

    .line 174
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 175
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-boolean p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->objectKeySimplifyCheck:Z

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setObjectKeySimplifyCheck(Z)V

    .line 176
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 177
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 178
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->host:Ljava/lang/String;

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setHost(Ljava/lang/String;)V

    .line 179
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {p5, p6}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    const-wide/16 p5, 0x0

    cmp-long v0, p3, p5

    if-gtz v0, :cond_0

    cmp-long p5, p1, p5

    if-lez p5, :cond_1

    .line 181
    :cond_0
    iget-object p5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    invoke-virtual {p5, p1, p2, p3, p4}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setRange(JJ)V

    .line 184
    :cond_1
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz p1, :cond_2

    .line 185
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object p3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    invoke-interface {p2, p3}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setSign(Ljava/lang/String;)V

    .line 188
    :cond_2
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    const-string p2, "GetObjectRequest"

    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 190
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    new-instance p2, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;

    invoke-direct {p2, p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V

    .line 211
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    iget-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 212
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    new-instance p3, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$2;

    invoke-direct {p3, p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$2;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    invoke-virtual {p1, p2, p3}, Lcom/tencent/cos/xml/CosXmlSimpleService;->internalGetObjectAsync(Lcom/tencent/cos/xml/model/object/GetObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method

.method private declared-synchronized save(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 355
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->sharedPreferences:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 356
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private serializeCrcMap()Ljava/lang/String;
    .locals 5

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 500
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 501
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 502
    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 504
    :cond_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 506
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private validateCrc64()Z
    .locals 4

    const-string v0, "mergedCrc= "

    .line 392
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->serverCrc64:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    .line 397
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->mergeCrcValues()Ljava/lang/String;

    move-result-object v1

    .line 398
    sget-object v2, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->serverCrc64:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 401
    sget-object v1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MergeCRC64 validation error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private validatePartialCrc(Ljava/io/File;J)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    const/4 v3, 0x1

    if-gtz v2, :cond_0

    return v3

    .line 473
    :cond_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :goto_0
    cmp-long p1, v0, p2

    if-gez p1, :cond_3

    const-wide/32 v4, 0xa00000

    add-long/2addr v4, v0

    .line 479
    :try_start_0
    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    sub-long v6, v4, v0

    .line 480
    invoke-static {v2, v0, v1, v6, v7}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->getCRC64(Ljava/io/InputStream;JJ)J

    move-result-wide v6

    .line 483
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-eqz p1, :cond_2

    .line 484
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p1, v0, v6

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move-wide v0, v4

    goto :goto_0

    .line 491
    :cond_2
    :goto_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    .line 473
    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    .line 491
    :cond_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return v3
.end method


# virtual methods
.method protected buildCOSXMLTaskRequest()Lcom/tencent/cos/xml/model/CosXmlRequest;
    .locals 9

    .line 277
    new-instance v8, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->region:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->bucket:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveDirPath:Ljava/lang/String;

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->localSaveFileName:Ljava/lang/String;

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    iget-object v7, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->queries:Ljava/util/Map;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    return-object v8
.end method

.method protected buildCOSXMLTaskResult(Lcom/tencent/cos/xml/model/CosXmlResult;)Lcom/tencent/cos/xml/model/CosXmlResult;
    .locals 2

    .line 284
    new-instance v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;

    invoke-direct {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;-><init>()V

    if-eqz p1, :cond_0

    .line 286
    iget v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->httpCode:I

    iput v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;->httpCode:I

    .line 287
    iget-object v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->httpMessage:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;->httpMessage:Ljava/lang/String;

    .line 288
    iget-object v1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->headers:Ljava/util/Map;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;->headers:Ljava/util/Map;

    .line 289
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->eTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;->eTag:Ljava/lang/String;

    .line 290
    iget-object p1, p1, Lcom/tencent/cos/xml/model/CosXmlResult;->accessUrl:Ljava/lang/String;

    iput-object p1, v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$COSXMLDownloadTaskResult;->accessUrl:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method protected download()V
    .locals 2

    .line 163
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->checkParameter()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 164
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->startTime:J

    .line 165
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clientTraceId:Ljava/lang/String;

    .line 166
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->run()V

    return-void
.end method

.method protected encounterError(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 1

    .line 761
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 762
    :cond_0
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 763
    sget-object p1, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    invoke-static {p2, p3}, Lcom/tencent/cos/xml/utils/COSUtils;->mergeException(Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)Ljava/lang/Exception;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    return-void
.end method

.method protected internalCancel(Z)V
    .locals 0

    .line 748
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cancelAllRequest(Z)V

    .line 749
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clear()V

    return-void
.end method

.method protected internalCompleted()V
    .locals 0

    .line 730
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clear()V

    return-void
.end method

.method protected internalFailed()V
    .locals 1

    const/4 v0, 0x0

    .line 735
    invoke-direct {p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cancelAllRequest(Z)V

    return-void
.end method

.method protected internalPause(Z)V
    .locals 3

    .line 740
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    if-eqz v0, :cond_0

    .line 741
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getObjectRequest:Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getCosXmlServiceConfigTrackParams()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/tencent/cos/xml/CosTrackService;->reportDownloadTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V

    .line 743
    :cond_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cancelAllRequest(Z)V

    return-void
.end method

.method protected internalResume()V
    .locals 2

    .line 754
    sget-object v0, Lcom/tencent/cos/xml/transfer/TransferState;->WAITING:Lcom/tencent/cos/xml/transfer/TransferState;

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->taskState:Lcom/tencent/cos/xml/transfer/TransferState;

    .line 755
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 756
    invoke-virtual {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->download()V

    return-void
.end method

.method synthetic lambda$calculateFileCrc$0$com-tencent-cos-xml-transfer-COSXMLDownloadTask(JJZ)V
    .locals 6

    .line 0
    const-string v0, "calculateFileCrc finish start: "

    .line 364
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getDownloadPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 365
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sub-long v3, p3, p1

    invoke-static {v2, p1, p2, v3, v4}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->getCRC64(Ljava/io/InputStream;JJ)J

    move-result-wide v1

    .line 366
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crc64Map:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    monitor-enter p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 370
    :try_start_1
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->sharedPreferences:Landroid/content/SharedPreferences;

    if-eqz v3, :cond_0

    .line 371
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 372
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_crc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->serializeCrcMap()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 373
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 375
    :cond_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 377
    :try_start_2
    sget-object v3, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " end: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " crcValue= "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p5, :cond_1

    .line 381
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->crcLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 375
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 384
    sget-object p2, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "CRC64 calculation error: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->handleCrcCheckFailure()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected run()V
    .locals 4

    .line 578
    new-instance v0, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->bucket:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    .line 579
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headers:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setRequestHeaders(Ljava/util/Map;)V

    .line 580
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->noSignHeaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->addNoSignHeader(Ljava/util/Set;)V

    .line 581
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->networkType:Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setNetworkType(Lcom/tencent/cos/xml/model/CosXmlRequest$RequestNetworkType;)V

    .line 582
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setHost(Ljava/lang/String;)V

    .line 583
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->credentialProvider:Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setCredentialProvider(Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)V

    .line 584
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->queries:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setQueryParameters(Ljava/util/Map;)V

    .line 585
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setRegion(Ljava/lang/String;)V

    .line 586
    invoke-direct {p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getDownloadPath()Ljava/lang/String;

    move-result-object v0

    .line 588
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    if-eqz v1, :cond_0

    .line 589
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->onSignatureListener:Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;

    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    invoke-interface {v2, v3}, Lcom/tencent/cos/xml/transfer/COSXMLTask$OnSignatureListener;->onGetSign(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setSign(Ljava/lang/String;)V

    .line 592
    :cond_0
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    const-string v2, "HeadObjectRequest"

    invoke-virtual {p0, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->getHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/lang/String;)V

    .line 594
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    new-instance v2, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$3;

    invoke-direct {v2, p0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$3;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setTaskStateListener(Lcom/tencent/qcloud/core/common/QCloudTaskStateListener;)V

    .line 603
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->clientTraceId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/tencent/cos/xml/model/object/HeadObjectRequest;->setClientTraceId(Ljava/lang/String;)V

    .line 605
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlService:Lcom/tencent/cos/xml/CosXmlSimpleService;

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->headObjectRequest:Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    new-instance v3, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;

    invoke-direct {v3, p0, v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;-><init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/tencent/cos/xml/CosXmlSimpleService;->headObjectAsync(Lcom/tencent/cos/xml/model/object/HeadObjectRequest;Lcom/tencent/cos/xml/listener/CosXmlResultListener;)V

    return-void
.end method
