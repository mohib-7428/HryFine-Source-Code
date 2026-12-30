.class public Lcom/tencent/cos/xml/CosXmlServiceConfig;
.super Ljava/lang/Object;
.source "CosXmlServiceConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;,
        Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    }
.end annotation


# static fields
.field public static final ACCELERATE_ENDPOINT_SUFFIX:Ljava/lang/String; = "cos.accelerate"

.field public static final ACCELERATE_HOST_FORMAT:Ljava/lang/String; = "${bucket}.cos.accelerate.myqcloud.com"

.field public static final CI_APPID_HOST_FORMAT:Ljava/lang/String; = "${appid}.ci.${region}.myqcloud.com"

.field public static final CI_HOST_FORMAT:Ljava/lang/String; = "${bucket}.ci.${region}.myqcloud.com"

.field public static final CI_REGION_HOST_FORMAT:Ljava/lang/String; = "ci.${region}.myqcloud.com"

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/tencent/cos/xml/CosXmlServiceConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final DEFAULT_HOST_FORMAT:Ljava/lang/String; = "${bucket}.cos.${region}.myqcloud.com"

.field public static final HTTPS_PROTOCOL:Ljava/lang/String; = "https"

.field public static final HTTP_PROTOCOL:Ljava/lang/String; = "http"

.field public static final PATH_STYLE_HOST_FORMAT:Ljava/lang/String; = "cos.${region}.myqcloud.com"

.field public static final PIC_HOST_FORMAT:Ljava/lang/String; = "${bucket}.pic.${region}.myqcloud.com"


# instance fields
.field private final accelerate:Z

.field private final appid:Ljava/lang/String;

.field private final bucketInPath:Z

.field private final clientCertificateBytes:[B

.field private final clientCertificatePassword:[C

.field private final commonHeaders:Ljava/util/Map;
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

.field private final connectionTimeout:I

.field private final customSSLContext:Ljavax/net/ssl/SSLContext;

.field private final customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

.field private final customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

.field private final dnsCache:Z

.field private final domainSwitch:Z

.field private final downloadMaxThreadCount:I

.field private final endpointSuffix:Ljava/lang/String;

.field private final executor:Ljava/util/concurrent/Executor;

.field private final host:Ljava/lang/String;

.field private hostFormat:Ljava/lang/String;

.field private hostHeaderFormat:Ljava/lang/String;

.field private final isDebuggable:Z

.field private final isQuic:Z

.field private final networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

.field private final noSignHeaders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final observeExecutor:Ljava/util/concurrent/Executor;

.field private final port:I

.field private prefetchHosts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final protocol:Ljava/lang/String;

.field private final qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

.field private final redirectEnable:Z

.field private final region:Ljava/lang/String;

.field private final retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

.field private final signInUrl:Z

.field private final socketTimeout:I

.field private final transferThreadControl:Z

.field private final uploadMaxThreadCount:I

.field private final userAgentExtended:Ljava/lang/String;

.field private final verifySSLEnable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 656
    new-instance v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$1;

    invoke-direct {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig$1;-><init>()V

    sput-object v0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 649
    new-instance v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;

    invoke-direct {v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;-><init>()V

    const-string v1, "https"

    .line 650
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->isHttps(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;

    move-result-object v0

    .line 651
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->setRegion(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;

    move-result-object v0

    .line 652
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->setDebuggable(Z)Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;

    move-result-object p1

    .line 649
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;-><init>(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/tencent/cos/xml/CosXmlServiceConfig$1;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)V
    .locals 3

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    const-string v0, "${bucket}.cos.${region}.myqcloud.com"

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostFormat:Ljava/lang/String;

    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostHeaderFormat:Ljava/lang/String;

    .line 131
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->protocol:Ljava/lang/String;

    .line 132
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->userAgentExtended:Ljava/lang/String;

    .line 133
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDebuggable:Z

    .line 135
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    .line 136
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    .line 137
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$500(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    .line 138
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$600(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I

    move-result v2

    iput v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->port:I

    .line 139
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$700(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->endpointSuffix:Ljava/lang/String;

    .line 140
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$800(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->bucketInPath:Z

    .line 141
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$900(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->commonHeaders:Ljava/util/Map;

    .line 142
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->noSignHeaders:Ljava/util/Set;

    .line 144
    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostFormat:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 145
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "please set host or endpointSuffix or region !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 149
    :cond_1
    :goto_0
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/qcloud/core/task/RetryStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    .line 150
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    .line 151
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->socketTimeout:I

    .line 152
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->connectionTimeout:I

    .line 153
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1500(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostFormat:Ljava/lang/String;

    .line 154
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1600(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostHeaderFormat:Ljava/lang/String;

    .line 156
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1700(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->executor:Ljava/util/concurrent/Executor;

    .line 157
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1800(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->observeExecutor:Ljava/util/concurrent/Executor;

    .line 158
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$1900(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isQuic:Z

    .line 159
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    .line 160
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->accelerate:Z

    .line 162
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->dnsCache:Z

    .line 163
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->signInUrl:Z

    .line 164
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->transferThreadControl:Z

    .line 165
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2500(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->uploadMaxThreadCount:I

    .line 166
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2600(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->downloadMaxThreadCount:I

    .line 167
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2700(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->domainSwitch:Z

    .line 168
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2800(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->verifySSLEnable:Z

    .line 169
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$2900(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->clientCertificateBytes:[B

    .line 170
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$3000(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)[C

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->clientCertificatePassword:[C

    .line 171
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$3100(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customSSLContext:Ljavax/net/ssl/SSLContext;

    .line 172
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$3200(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Ljavax/net/ssl/X509TrustManager;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 173
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$3300(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->redirectEnable:Z

    .line 174
    invoke-static {p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;->access$3400(Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;)Lcom/tencent/qcloud/core/http/NetworkClient;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-void
.end method

.method static synthetic access$3600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->protocol:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->port:I

    return p0
.end method

.method static synthetic access$4100(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->endpointSuffix:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->bucketInPath:Z

    return p0
.end method

.method static synthetic access$4300(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDebuggable:Z

    return p0
.end method

.method static synthetic access$4400(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/qcloud/core/task/RetryStrategy;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    return-object p0
.end method

.method static synthetic access$4500(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    return-object p0
.end method

.method static synthetic access$4600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->connectionTimeout:I

    return p0
.end method

.method static synthetic access$4700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->socketTimeout:I

    return p0
.end method

.method static synthetic access$4800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$4900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->observeExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$5000(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isQuic:Z

    return p0
.end method

.method static synthetic access$5100(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->dnsCache:Z

    return p0
.end method

.method static synthetic access$5300(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/Map;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->commonHeaders:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$5400(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/util/Set;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->noSignHeaders:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$5500(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostHeaderFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->accelerate:Z

    return p0
.end method

.method static synthetic access$5800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->signInUrl:Z

    return p0
.end method

.method static synthetic access$5900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->transferThreadControl:Z

    return p0
.end method

.method static synthetic access$6000(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->uploadMaxThreadCount:I

    return p0
.end method

.method static synthetic access$6100(Lcom/tencent/cos/xml/CosXmlServiceConfig;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->downloadMaxThreadCount:I

    return p0
.end method

.method static synthetic access$6200(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->domainSwitch:Z

    return p0
.end method

.method static synthetic access$6300(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->verifySSLEnable:Z

    return p0
.end method

.method static synthetic access$6400(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[B
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->clientCertificateBytes:[B

    return-object p0
.end method

.method static synthetic access$6500(Lcom/tencent/cos/xml/CosXmlServiceConfig;)[C
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->clientCertificatePassword:[C

    return-object p0
.end method

.method static synthetic access$6600(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljavax/net/ssl/SSLContext;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customSSLContext:Ljavax/net/ssl/SSLContext;

    return-object p0
.end method

.method static synthetic access$6700(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljavax/net/ssl/X509TrustManager;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    return-object p0
.end method

.method static synthetic access$6800(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->redirectEnable:Z

    return p0
.end method

.method static synthetic access$6900(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Lcom/tencent/qcloud/core/http/NetworkClient;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-object p0
.end method

.method private getFormatHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_0

    .line 350
    const-string v0, "${region}"

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 348
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "please set request or config region !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getFormatHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    .line 343
    const-string v0, "${bucket}"

    invoke-virtual {p1, v0, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "${region}"

    invoke-virtual {p1, p3, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 340
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "please set request bucket !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 337
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "please set request or config region !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getFormatHostByAppId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    .line 361
    const-string v0, "${appid}"

    invoke-virtual {p1, v0, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "${region}"

    invoke-virtual {p1, p3, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 358
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "please set request appid !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 355
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "please set request or config region !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getHostFormat(ZZ)Ljava/lang/String;
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostFormat:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 367
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostFormat:Ljava/lang/String;

    return-object p1

    :cond_0
    if-eqz p1, :cond_1

    .line 373
    const-string p2, "${bucket}.cos.accelerate.myqcloud.com"

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 375
    const-string p2, "cos.${region}.myqcloud.com"

    goto :goto_0

    .line 374
    :cond_2
    const-string p2, "${bucket}.cos.${region}.myqcloud.com"

    .line 382
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->endpointSuffix:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 384
    iget-boolean p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->bucketInPath:Z

    if-eqz p2, :cond_3

    move-object p2, v0

    goto :goto_1

    :cond_3
    const-string p2, "${bucket}."

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    if-eqz p1, :cond_4

    .line 386
    const-string p1, "cos.${region}"

    const-string v0, "cos.accelerate"

    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    :cond_4
    return-object p2
.end method

.method private substituteEndpointSuffix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 521
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 522
    const-string v0, "${region}"

    .line 523
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAppid()Ljava/lang/String;
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    return-object v0
.end method

.method public getBucket(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getBucket(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getBucket(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public getClientCertificateBytes()[B
    .locals 1

    .line 469
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->clientCertificateBytes:[B

    return-object v0
.end method

.method public getClientCertificatePassword()[C
    .locals 1

    .line 473
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->clientCertificatePassword:[C

    return-object v0
.end method

.method public getCommonHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 445
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->commonHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public getConnectionTimeout()I
    .locals 1

    .line 592
    iget v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->connectionTimeout:I

    return v0
.end method

.method public getCustomSSLContext()Ljavax/net/ssl/SSLContext;
    .locals 1

    .line 477
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customSSLContext:Ljavax/net/ssl/SSLContext;

    return-object v0
.end method

.method public getCustomX509TrustManager()Ljavax/net/ssl/X509TrustManager;
    .locals 1

    .line 481
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    return-object v0
.end method

.method public getCustomizeNetworkClient()Lcom/tencent/qcloud/core/http/NetworkClient;
    .locals 1

    .line 485
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->customizeNetworkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    return-object v0
.end method

.method public getDefaultRequestHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 332
    const-string v0, "${bucket}.cos.${region}.myqcloud.com"

    invoke-direct {p0, v0, p1, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getFormatHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDefaultRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 327
    invoke-virtual {p0, p2, p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getBucket(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getDefaultRequestHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDownloadMaxThreadCount()I
    .locals 1

    .line 457
    iget v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->downloadMaxThreadCount:I

    return v0
.end method

.method public getEndpointSuffix()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getEndpointSuffix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEndpointSuffix(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 500
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRegion()Ljava/lang/String;

    move-result-object p1

    .line 501
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->endpointSuffix:Ljava/lang/String;

    .line 504
    const-string v1, "cos."

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".myqcloud.com"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 509
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->substituteEndpointSuffix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_2

    .line 513
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "cos.accelerate"

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public getExecutor()Ljava/util/concurrent/Executor;
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->executor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public getHeaderHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->hostHeaderFormat:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 309
    invoke-direct {p0, v0, p1, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getFormatHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 311
    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public getHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 437
    invoke-virtual/range {v0 .. v5}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-nez p5, :cond_0

    .line 420
    iget-object p5, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-nez p5, :cond_0

    .line 421
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    return-object p1

    .line 424
    :cond_0
    invoke-virtual {p0, p1, p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getBucket(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 427
    iget-boolean p3, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->bucketInPath:Z

    const-string p5, ""

    if-nez p3, :cond_1

    .line 428
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "."

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 430
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, p2, p4}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getEndpointSuffix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHost(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 407
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHost(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 413
    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHost(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 401
    invoke-virtual {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getHost(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getNoSignHeaders()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->noSignHeaders:Ljava/util/Set;

    return-object v0
.end method

.method public getObserveExecutor()Ljava/util/concurrent/Executor;
    .locals 1

    .line 608
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->observeExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 395
    iget v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->port:I

    return v0
.end method

.method public getProtocol()Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->protocol:Ljava/lang/String;

    return-object v0
.end method

.method public getQCloudHttpRetryHandler()Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;
    .locals 1

    .line 600
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->qCloudHttpRetryHandler:Lcom/tencent/qcloud/core/http/QCloudHttpRetryHandler;

    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 300
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    return-object p1

    .line 302
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    .line 303
    :cond_1
    invoke-direct {p0, p2, p1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getFormatHost(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 268
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    return-object p1

    .line 270
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    .line 271
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    invoke-virtual {p0, p2, v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getBucket(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 273
    invoke-direct {p0, p3, p1, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getFormatHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestHost(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-nez p3, :cond_1

    .line 254
    iget-boolean p3, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->accelerate:Z

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p3, 0x1

    .line 255
    :goto_1
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->bucketInPath:Z

    .line 256
    invoke-direct {p0, p3, v0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getHostFormat(ZZ)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestHost(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 243
    invoke-virtual {p0, v0, p1, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestHostByAppId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 285
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    return-object p1

    .line 287
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    .line 289
    :cond_1
    invoke-direct {p0, p3, p1, p2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getFormatHostByAppId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRetryStrategy()Lcom/tencent/qcloud/core/task/RetryStrategy;
    .locals 1

    .line 596
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->retryStrategy:Lcom/tencent/qcloud/core/task/RetryStrategy;

    return-object v0
.end method

.method public getSocketTimeout()I
    .locals 1

    .line 588
    iget v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->socketTimeout:I

    return v0
.end method

.method public getTrackParams()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 624
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 625
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 626
    const-string v1, "cos_config_host"

    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->host:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 628
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isEnableQuic()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cos_config_quic"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 630
    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cos_config_network_switch_strategy"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public getUploadMaxThreadCount()I
    .locals 1

    .line 453
    iget v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->uploadMaxThreadCount:I

    return v0
.end method

.method public getUrlPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 537
    iget-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->bucketInPath:Z

    const-string v2, "/"

    if-eqz v1, :cond_1

    .line 539
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 540
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->appid:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 542
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz p2, :cond_2

    .line 545
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 546
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 548
    :cond_2
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUserAgentExtended()Ljava/lang/String;
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->userAgentExtended:Ljava/lang/String;

    return-object v0
.end method

.method public isDebuggable()Z
    .locals 1

    .line 584
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDebuggable:Z

    return v0
.end method

.method public isDnsCache()Z
    .locals 1

    .line 441
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->dnsCache:Z

    return v0
.end method

.method public isDomainSwitch()Z
    .locals 1

    .line 461
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->domainSwitch:Z

    return v0
.end method

.method public isEnableQuic()Z
    .locals 1

    .line 612
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isQuic:Z

    return v0
.end method

.method public isRedirectEnable()Z
    .locals 1

    .line 489
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->redirectEnable:Z

    return v0
.end method

.method public isSignInUrl()Z
    .locals 1

    .line 315
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->signInUrl:Z

    return v0
.end method

.method public isTransferThreadControl()Z
    .locals 1

    .line 449
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->transferThreadControl:Z

    return v0
.end method

.method public isVerifySSLEnable()Z
    .locals 1

    .line 465
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->verifySSLEnable:Z

    return v0
.end method

.method public networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;
    .locals 1

    .line 616
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-object v0
.end method

.method public newBuilder()Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;
    .locals 1

    .line 178
    new-instance v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;

    invoke-direct {v0, p0}, Lcom/tencent/cos/xml/CosXmlServiceConfig$Builder;-><init>(Lcom/tencent/cos/xml/CosXmlServiceConfig;)V

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 642
    iget-object p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->protocol:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 643
    iget-object p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->region:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 644
    iget-boolean p2, p0, Lcom/tencent/cos/xml/CosXmlServiceConfig;->isDebuggable:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
