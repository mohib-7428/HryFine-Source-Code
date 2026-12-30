.class public final Lcom/tencent/qcloud/core/http/QCloudHttpClient;
.super Ljava/lang/Object;
.source "QCloudHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;,
        Lcom/tencent/qcloud/core/http/QCloudHttpClient$QCloudDnsFetch;
    }
.end annotation


# static fields
.field public static final HTTP_LOG_TAG:Ljava/lang/String; = "QCloudHttp"

.field public static final QUIC_LOG_TAG:Ljava/lang/String; = "QCloudQuic"

.field private static volatile gDefault:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

.field private static networkClientMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/tencent/qcloud/core/http/NetworkClient;",
            ">;"
        }
    .end annotation
.end field

.field private static okHttpClientBuilder:Lokhttp3/OkHttpClient$Builder;

.field public static final okHttpClientBuilderLock:Ljava/lang/Object;


# instance fields
.field private final connectionRepository:Lcom/tencent/qcloud/core/http/ConnectionRepository;

.field private dnsCache:Z

.field private final dnsFetchs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tencent/qcloud/core/http/QCloudHttpClient$QCloudDnsFetch;",
            ">;"
        }
    .end annotation
.end field

.field private final dnsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;"
        }
    .end annotation
.end field

.field private final httpLogger:Lcom/tencent/qcloud/core/http/HttpLogger;

.field private mDns:Lokhttp3/Dns;

.field private mEventListenerFactory:Lokhttp3/EventListener$Factory;

.field private mHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field private networkClientType:Ljava/lang/String;

.field private okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

.field private final taskManager:Lcom/tencent/qcloud/core/task/TaskManager;

.field private final verifiedHost:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientMap:Ljava/util/Map;

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okHttpClientBuilderLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;)V
    .locals 6

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsCache:Z

    .line 81
    new-instance v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$1;

    invoke-direct {v0, p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$1;-><init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    .line 96
    new-instance v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$2;

    invoke-direct {v0, p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$2;-><init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    .line 158
    new-instance v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient$3;

    invoke-direct {v0, p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$3;-><init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mEventListenerFactory:Lokhttp3/EventListener$Factory;

    .line 208
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->verifiedHost:Ljava/util/Set;

    .line 209
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsMap:Ljava/util/Map;

    .line 210
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsFetchs:Ljava/util/ArrayList;

    .line 211
    invoke-static {}, Lcom/tencent/qcloud/core/task/TaskManager;->getInstance()Lcom/tencent/qcloud/core/task/TaskManager;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->taskManager:Lcom/tencent/qcloud/core/task/TaskManager;

    .line 212
    invoke-static {}, Lcom/tencent/qcloud/core/http/ConnectionRepository;->getInstance()Lcom/tencent/qcloud/core/http/ConnectionRepository;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->connectionRepository:Lcom/tencent/qcloud/core/http/ConnectionRepository;

    .line 213
    new-instance v1, Lcom/tencent/qcloud/core/http/HttpLogger;

    invoke-direct {v1}, Lcom/tencent/qcloud/core/http/HttpLogger;-><init>()V

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->httpLogger:Lcom/tencent/qcloud/core/http/HttpLogger;

    .line 216
    new-instance v2, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-direct {v2}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;-><init>()V

    iput-object v2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    .line 217
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v3

    iget-object v4, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    invoke-virtual {v2, p1, v3, v4, v1}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Ljavax/net/ssl/HostnameVerifier;Lokhttp3/Dns;Lcom/tencent/qcloud/core/http/HttpLogger;)V

    .line 219
    iget-object v2, p1, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->networkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    if-nez v2, :cond_0

    .line 221
    new-instance v2, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-direct {v2}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;-><init>()V

    .line 223
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    .line 224
    const-class v3, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    instance-of v3, v2, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    if-eqz v3, :cond_1

    .line 225
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    if-nez v3, :cond_3

    .line 227
    check-cast v2, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    iput-object v2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    .line 228
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v3

    iget-object v4, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    invoke-virtual {v2, p1, v3, v4, v1}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Ljavax/net/ssl/HostnameVerifier;Lokhttp3/Dns;Lcom/tencent/qcloud/core/http/HttpLogger;)V

    goto :goto_0

    .line 232
    :cond_1
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    .line 233
    sget-object v4, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 234
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v4

    iget-object v5, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    invoke-virtual {v2, p1, v4, v5, v1}, Lcom/tencent/qcloud/core/http/NetworkClient;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Ljavax/net/ssl/HostnameVerifier;Lokhttp3/Dns;Lcom/tencent/qcloud/core/http/HttpLogger;)V

    .line 237
    const-string v1, "com.tencent.qcloud.quic.QuicClientImpl"

    iget-object v4, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 238
    invoke-virtual {v2}, Lcom/tencent/qcloud/core/http/NetworkClient;->enableQCloudInterceptor()V

    .line 240
    :cond_2
    sget-object v1, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    :cond_3
    :goto_0
    iget-object p1, p1, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->prefetchHost:Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/core/http/ConnectionRepository;->addPrefetchHosts(Ljava/util/List;)V

    .line 244
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/ConnectionRepository;->init()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Lcom/tencent/qcloud/core/http/QCloudHttpClient$1;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;-><init>(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)Ljava/util/Set;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->verifiedHost:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)Ljava/util/Map;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)Ljava/util/ArrayList;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsFetchs:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsCache:Z

    return p0
.end method

.method static synthetic access$400(Lcom/tencent/qcloud/core/http/QCloudHttpClient;)Lcom/tencent/qcloud/core/http/ConnectionRepository;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->connectionRepository:Lcom/tencent/qcloud/core/http/ConnectionRepository;

    return-object p0
.end method

.method static synthetic access$500()Lokhttp3/OkHttpClient$Builder;
    .locals 1

    .line 56
    sget-object v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okHttpClientBuilder:Lokhttp3/OkHttpClient$Builder;

    return-object v0
.end method

.method static synthetic access$502(Lokhttp3/OkHttpClient$Builder;)Lokhttp3/OkHttpClient$Builder;
    .locals 0

    .line 56
    sput-object p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okHttpClientBuilder:Lokhttp3/OkHttpClient$Builder;

    return-object p0
.end method

.method public static getDefault()Lcom/tencent/qcloud/core/http/QCloudHttpClient;
    .locals 2

    .line 166
    sget-object v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->gDefault:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    if-nez v0, :cond_1

    .line 167
    const-class v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    monitor-enter v0

    .line 168
    :try_start_0
    sget-object v1, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->gDefault:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    if-nez v1, :cond_0

    .line 169
    new-instance v1, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;

    invoke-direct {v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;-><init>()V

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->build()Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    move-result-object v1

    sput-object v1, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->gDefault:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    .line 171
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 174
    :cond_1
    :goto_0
    sget-object v0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->gDefault:Lcom/tencent/qcloud/core/http/QCloudHttpClient;

    return-object v0
.end method

.method private handleRequest(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/tencent/qcloud/core/http/HttpRequest<",
            "TT;>;",
            "Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;",
            "Ljava/lang/String;",
            ")",
            "Lcom/tencent/qcloud/core/http/HttpTask<",
            "TT;>;"
        }
    .end annotation

    .line 318
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 319
    iget-object p3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    .line 322
    :cond_0
    const-class v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 323
    new-instance p3, Lcom/tencent/qcloud/core/http/HttpTask;

    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-direct {p3, p1, p2, v0}, Lcom/tencent/qcloud/core/http/HttpTask;-><init>(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/qcloud/core/http/NetworkClient;)V

    return-object p3

    .line 325
    :cond_1
    new-instance v0, Lcom/tencent/qcloud/core/http/HttpTask;

    sget-object v1, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientMap:Ljava/util/Map;

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/tencent/qcloud/core/http/NetworkClient;

    invoke-direct {v0, p1, p2, p3}, Lcom/tencent/qcloud/core/http/HttpTask;-><init>(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Lcom/tencent/qcloud/core/http/NetworkClient;)V

    return-object v0
.end method

.method private hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mHostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method


# virtual methods
.method public addDnsFetch(Lcom/tencent/qcloud/core/http/QCloudHttpClient$QCloudDnsFetch;)V
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsFetchs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addDnsRecord(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/UnknownHostException;
        }
    .end annotation

    .line 190
    array-length v0, p2

    if-lez v0, :cond_1

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 192
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 193
    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 195
    :cond_0
    iget-object p2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->dnsMap:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public addVerifiedHost(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 179
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->verifiedHost:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public getTasksByTag(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/core/http/HttpTask;",
            ">;"
        }
    .end annotation

    .line 278
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 283
    :cond_0
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->taskManager:Lcom/tencent/qcloud/core/task/TaskManager;

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/task/TaskManager;->snapshot()Ljava/util/List;

    move-result-object v1

    .line 284
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/qcloud/core/task/QCloudTask;

    .line 285
    instance-of v3, v2, Lcom/tencent/qcloud/core/http/HttpTask;

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/tencent/qcloud/core/task/QCloudTask;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 286
    check-cast v2, Lcom/tencent/qcloud/core/http/HttpTask;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public resolveRequest(Lcom/tencent/qcloud/core/http/HttpRequest;)Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/tencent/qcloud/core/http/HttpRequest<",
            "TT;>;)",
            "Lcom/tencent/qcloud/core/http/HttpTask<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 294
    invoke-direct {p0, p1, v0, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->handleRequest(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    return-object p1
.end method

.method public resolveRequest(Lcom/tencent/qcloud/core/http/HttpRequest;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/tencent/qcloud/core/http/HttpRequest<",
            "TT;>;",
            "Ljava/lang/String;",
            ")",
            "Lcom/tencent/qcloud/core/http/HttpTask<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 298
    invoke-direct {p0, p1, v0, p2}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->handleRequest(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    return-object p1
.end method

.method public resolveRequest(Lcom/tencent/qcloud/core/http/QCloudHttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;)Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/tencent/qcloud/core/http/QCloudHttpRequest<",
            "TT;>;",
            "Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;",
            ")",
            "Lcom/tencent/qcloud/core/http/HttpTask<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 303
    invoke-direct {p0, p1, p2, v0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->handleRequest(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    return-object p1
.end method

.method public resolveRequest(Lcom/tencent/qcloud/core/http/QCloudHttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/tencent/qcloud/core/http/QCloudHttpRequest<",
            "TT;>;",
            "Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;",
            "Ljava/lang/String;",
            ")",
            "Lcom/tencent/qcloud/core/http/HttpTask<",
            "TT;>;"
        }
    .end annotation

    .line 308
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->handleRequest(Lcom/tencent/qcloud/core/http/HttpRequest;Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    return-object p1
.end method

.method public setNetworkClientType(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;)V
    .locals 5

    .line 249
    new-instance v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    .line 250
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->httpLogger:Lcom/tencent/qcloud/core/http/HttpLogger;

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Ljavax/net/ssl/HostnameVerifier;Lokhttp3/Dns;Lcom/tencent/qcloud/core/http/HttpLogger;)V

    .line 252
    iget-object v0, p1, Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;->networkClient:Lcom/tencent/qcloud/core/http/NetworkClient;

    if-eqz v0, :cond_2

    .line 254
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    .line 255
    const-class v1, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    instance-of v1, v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    if-eqz v1, :cond_0

    .line 256
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    if-nez v1, :cond_2

    .line 258
    check-cast v0, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->okhttpNetworkClient:Lcom/tencent/qcloud/core/http/OkHttpClientImpl;

    .line 259
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->httpLogger:Lcom/tencent/qcloud/core/http/HttpLogger;

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/tencent/qcloud/core/http/OkHttpClientImpl;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Ljavax/net/ssl/HostnameVerifier;Lokhttp3/Dns;Lcom/tencent/qcloud/core/http/HttpLogger;)V

    goto :goto_0

    .line 263
    :cond_0
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    .line 264
    sget-object v2, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 265
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->hostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v2

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->mDns:Lokhttp3/Dns;

    iget-object v4, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->httpLogger:Lcom/tencent/qcloud/core/http/HttpLogger;

    invoke-virtual {v0, p1, v2, v3, v4}, Lcom/tencent/qcloud/core/http/NetworkClient;->init(Lcom/tencent/qcloud/core/http/QCloudHttpClient$Builder;Ljavax/net/ssl/HostnameVerifier;Lokhttp3/Dns;Lcom/tencent/qcloud/core/http/HttpLogger;)V

    .line 268
    const-string p1, "com.tencent.qcloud.quic.QuicClientImpl"

    iget-object v2, p0, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientType:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 269
    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/NetworkClient;->enableQCloudInterceptor()V

    .line 271
    :cond_1
    sget-object p1, Lcom/tencent/qcloud/core/http/QCloudHttpClient;->networkClientMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method
