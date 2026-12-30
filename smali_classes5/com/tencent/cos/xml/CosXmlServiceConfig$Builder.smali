.class public final Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
.super Ljava/lang/Object;
.source "CosXmlServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/CosXmlServiceConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private accelerate:Z

.field private appid:Ljava/lang/String;

.field private bucketInPath:Z

.field private clientCertificateBytes:[B

.field private clientCertificatePassword:[C

.field private commonHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private connectionTimeout:I

.field private customSSLContext:Ljavax/net/ssl/SSLContext;

.field private customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

.field private customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

.field private dnsCache:Z

.field private domainSwitch:Z

.field private downloadMaxThreadCount:I

.field private endpointSuffix:Ljava/lang/String;

.field private executor:Ljava/util/concurrent/Executor;

.field private host:Ljava/lang/String;

.field private hostFormat:Ljava/lang/String;

.field private hostHeaderFormat:Ljava/lang/String;

.field private isDebuggable:Z

.field private isQuic:Z

.field private networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

.field private noSignHeaders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private observeExecutor:Ljava/util/concurrent/Executor;

.field private port:I

.field private protocol:Ljava/lang/String;

.field private qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

.field private redirectEnable:Z

.field private region:Ljava/lang/String;

.field private retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

.field private signInUrl:Z

.field private socketTimeout:I

.field private transferThreadControl:Z

.field private uploadMaxThreadCount:I

.field private userAgentExtended:Ljava/lang/String;

.field private verifySSLEnable:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 679
    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->port:I

    const/16 v0, 0x3a98

    .line 689
    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->connectionTimeout:I

    const/16 v0, 0x7530

    .line 690
    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->socketTimeout:I

    const/4 v0, 0x0

    .line 696
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isQuic:Z

    const/4 v1, 0x1

    .line 698
    iput-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->dnsCache:Z

    .line 700
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->commonHeaders:Ljava/util/Map;

    .line 701
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->noSignHeaders:Ljava/util/Set;

    .line 709
    iput-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->transferThreadControl:Z

    .line 725
    const-string v2, "https"

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->protocol:Ljava/lang/String;

    .line 726
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isDebuggable:Z

    .line 727
    sget-object v2, Lcom/tencent/qcloud/core/task/RetryStrategy;->DEFAULT:Lcom/tencent/qcloud/core/task/RetryStrategy;

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    .line 728
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->bucketInPath:Z

    .line 729
    sget v2, Lcom/tencent/qcloud/core/task/TaskExecutors;->UPLOAD_THREAD_COUNT:I

    iput v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->uploadMaxThreadCount:I

    .line 730
    sget v2, Lcom/tencent/qcloud/core/task/TaskExecutors;->DOWNLOAD_THREAD_COUNT:I

    iput v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->downloadMaxThreadCount:I

    .line 731
    iput-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->domainSwitch:Z

    .line 732
    iput-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->verifySSLEnable:Z

    const/4 v1, 0x0

    .line 733
    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificateBytes:[B

    .line 734
    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificatePassword:[C

    .line 735
    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customSSLContext:Ljavax/net/ssl/SSLContext;

    .line 736
    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 737
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->redirectEnable:Z

    .line 738
    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-void
.end method

.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlServiceConfig;)V
    .locals 2

    .line 741
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 679
    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->port:I

    const/16 v0, 0x3a98

    .line 689
    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->connectionTimeout:I

    const/16 v0, 0x7530

    .line 690
    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->socketTimeout:I

    const/4 v0, 0x0

    .line 696
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isQuic:Z

    const/4 v0, 0x1

    .line 698
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->dnsCache:Z

    .line 700
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->commonHeaders:Ljava/util/Map;

    .line 701
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->noSignHeaders:Ljava/util/Set;

    .line 709
    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->transferThreadControl:Z

    .line 742
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$3600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->protocol:Ljava/lang/String;

    .line 744
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$3700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->region:Ljava/lang/String;

    .line 745
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$3800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->appid:Ljava/lang/String;

    .line 746
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$3900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->host:Ljava/lang/String;

    .line 747
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4000(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->port:I

    .line 748
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4100(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->endpointSuffix:Ljava/lang/String;

    .line 750
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4200(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->bucketInPath:Z

    .line 752
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4300(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isDebuggable:Z

    .line 754
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4400(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/qcloud/core/task/RetryStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    .line 755
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4500(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    .line 757
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->connectionTimeout:I

    .line 758
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->socketTimeout:I

    .line 760
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->executor:Ljava/util/concurrent/Executor;

    .line 761
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$4900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->observeExecutor:Ljava/util/concurrent/Executor;

    .line 763
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5000(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isQuic:Z

    .line 764
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5100(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    .line 765
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5200(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->dnsCache:Z

    .line 767
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5300(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->commonHeaders:Ljava/util/Map;

    .line 768
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5400(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->noSignHeaders:Ljava/util/Set;

    .line 770
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5500(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->hostFormat:Ljava/lang/String;

    .line 771
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->hostHeaderFormat:Ljava/lang/String;

    .line 772
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->accelerate:Z

    .line 774
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->signInUrl:Z

    .line 775
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$5900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->transferThreadControl:Z

    .line 776
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6000(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->uploadMaxThreadCount:I

    .line 777
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6100(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->downloadMaxThreadCount:I

    .line 778
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6200(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->domainSwitch:Z

    .line 779
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6300(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->verifySSLEnable:Z

    .line 780
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6400(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificateBytes:[B

    .line 781
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6500(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[C

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificatePassword:[C

    .line 782
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customSSLContext:Ljavax/net/ssl/SSLContext;

    .line 783
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljavax/net/ssl/X509TrustManager;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 784
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->redirectEnable:Z

    .line 785
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->access$6900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/qcloud/core/http/NetworkClient;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->protocol:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->userAgentExtended:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/Set;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->noSignHeaders:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/qcloud/core/task/RetryStrategy;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I
    .locals 0

    .line 671
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->socketTimeout:I

    return p0
.end method

.method static synthetic access$1400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I
    .locals 0

    .line 671
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->connectionTimeout:I

    return p0
.end method

.method static synthetic access$1500(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->hostFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->hostHeaderFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->observeExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isQuic:Z

    return p0
.end method

.method static synthetic access$200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isDebuggable:Z

    return p0
.end method

.method static synthetic access$2000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->accelerate:Z

    return p0
.end method

.method static synthetic access$2200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->dnsCache:Z

    return p0
.end method

.method static synthetic access$2300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->signInUrl:Z

    return p0
.end method

.method static synthetic access$2400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->transferThreadControl:Z

    return p0
.end method

.method static synthetic access$2500(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I
    .locals 0

    .line 671
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->uploadMaxThreadCount:I

    return p0
.end method

.method static synthetic access$2600(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I
    .locals 0

    .line 671
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->downloadMaxThreadCount:I

    return p0
.end method

.method static synthetic access$2700(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->domainSwitch:Z

    return p0
.end method

.method static synthetic access$2800(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->verifySSLEnable:Z

    return p0
.end method

.method static synthetic access$2900(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)[B
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificateBytes:[B

    return-object p0
.end method

.method static synthetic access$300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->appid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)[C
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificatePassword:[C

    return-object p0
.end method

.method static synthetic access$3100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljavax/net/ssl/SSLContext;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customSSLContext:Ljavax/net/ssl/SSLContext;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljavax/net/ssl/X509TrustManager;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->redirectEnable:Z

    return p0
.end method

.method static synthetic access$3400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/qcloud/core/http/NetworkClient;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->region:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->host:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I
    .locals 0

    .line 671
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->port:I

    return p0
.end method

.method static synthetic access$700(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->endpointSuffix:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z
    .locals 0

    .line 671
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->bucketInPath:Z

    return p0
.end method

.method static synthetic access$900(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/Map;
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->commonHeaders:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 1

    .line 1145
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->commonHeaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 1147
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 1149
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1150
    iget-object p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->commonHeaders:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public addNoSignHeaders(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 1

    .line 1155
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->noSignHeaders:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public builder()Lcom/tencent/cos/xml/CosXmlServiceConfig;
    .locals 1

    .line 1134
    new-instance v0, Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-direct {v0, p0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;-><init>(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)V

    return-object v0
.end method

.method public dnsCache(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1118
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->dnsCache:Z

    return-object p0
.end method

.method public enableQuic(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1087
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isQuic:Z

    return-object p0
.end method

.method public isHttps(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    if-eqz p1, :cond_0

    .line 895
    const-string p1, "https"

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->protocol:Ljava/lang/String;

    goto :goto_0

    .line 897
    :cond_0
    const-string p1, "http"

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->protocol:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public setAccelerate(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1129
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->accelerate:Z

    return-object p0
.end method

.method public setAppidAndRegion(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 937
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->appid:Ljava/lang/String;

    .line 938
    iput-object p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->region:Ljava/lang/String;

    return-object p0
.end method

.method public setBucketInPath(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1048
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->bucketInPath:Z

    return-object p0
.end method

.method public setClientCertificate([BLjava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 856
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificateBytes:[B

    .line 857
    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->clientCertificatePassword:[C

    return-object p0
.end method

.method public setConnectionTimeout(I)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 795
    iput p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->connectionTimeout:I

    return-object p0
.end method

.method public setCustomSSLContext(Ljavax/net/ssl/SSLContext;Ljavax/net/ssl/X509TrustManager;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 869
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customSSLContext:Ljavax/net/ssl/SSLContext;

    .line 870
    iput-object p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    return-object p0
.end method

.method public setCustomizeNetworkClient(Lcom/tencent/qcloud/core/http/NetworkClient;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 883
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-object p0
.end method

.method public setDebuggable(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1004
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isDebuggable:Z

    return-object p0
.end method

.method public setDomainSwitch(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 838
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->domainSwitch:Z

    return-object p0
.end method

.method public setDownloadMaxThreadCount(I)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 833
    iput p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->downloadMaxThreadCount:I

    return-object p0
.end method

.method public setEndpointSuffix(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 961
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->endpointSuffix:Ljava/lang/String;

    return-object p0
.end method

.method public setExecutor(Ljava/util/concurrent/Executor;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1071
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public setHost(Landroid/net/Uri;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 2

    .line 983
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->host:Ljava/lang/String;

    .line 984
    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 986
    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->port:I

    .line 988
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->protocol:Ljava/lang/String;

    return-object p0
.end method

.method public setHost(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 972
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->host:Ljava/lang/String;

    return-object p0
.end method

.method public setHostFormat(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 913
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->hostFormat:Ljava/lang/String;

    return-object p0
.end method

.method public setNetworkSwitchStrategy(Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1097
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-object p0
.end method

.method public setObserveExecutor(Ljava/util/concurrent/Executor;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1076
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->observeExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public setPathStyle(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1060
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->bucketInPath:Z

    return-object p0
.end method

.method public setPort(I)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 993
    iput p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->port:I

    return-object p0
.end method

.method public setRedirectEnable(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 878
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->redirectEnable:Z

    return-object p0
.end method

.method public setRegion(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 949
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->region:Ljava/lang/String;

    return-object p0
.end method

.method public setRetryHandler(Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1037
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    return-object p0
.end method

.method public setRetryStrategy(Lcom/tencent/qcloud/core/task/RetryStrategy;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1026
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    return-object p0
.end method

.method public setSignInUrl(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1015
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->signInUrl:Z

    return-object p0
.end method

.method public setSocketTimeout(I)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 806
    iput p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->socketTimeout:I

    return-object p0
.end method

.method public setTransferThreadControl(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 815
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->transferThreadControl:Z

    return-object p0
.end method

.method public setUploadMaxThreadCount(I)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 824
    iput p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->uploadMaxThreadCount:I

    return-object p0
.end method

.method public setUserAgentExtended(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 1106
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->userAgentExtended:Ljava/lang/String;

    return-object p0
.end method

.method public setVerifySSLEnable(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 0

    .line 846
    iput-boolean p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->verifySSLEnable:Z

    return-object p0
.end method
