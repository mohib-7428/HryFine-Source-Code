.class public Lcom/tencent/qcloud/core/http/OkHttpProxy;
.super Lcom/tencent/qcloud/core/http/NetworkProxy;
.source "OkHttpProxy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/tencent/qcloud/core/http/NetworkProxy<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private eventListenerFiled:Ljava/lang/reflect/Field;

.field private httpCall:Lokhttp3/Call;

.field private okHttpClient:Lokhttp3/OkHttpClient;


# direct methods
.method public constructor <init>(Lokhttp3/OkHttpClient;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/NetworkProxy;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->okHttpClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method private isCosResponse(Lokhttp3/Response;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 145
    const-string v0, "Server"

    invoke-virtual {p1, v0}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "tencent-cos"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private recordDns(Ljava/lang/String;Lcom/tencent/qcloud/core/http/CallMetricsListener;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 138
    invoke-virtual {p2}, Lcom/tencent/qcloud/core/http/CallMetricsListener;->dumpDns()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 139
    invoke-static {}, Lcom/tencent/qcloud/core/http/ConnectionRepository;->getInstance()Lcom/tencent/qcloud/core/http/ConnectionRepository;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/tencent/qcloud/core/http/ConnectionRepository;->insertDnsRecordCache(Ljava/lang/String;Ljava/util/List;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public callHttpRequest(Lokhttp3/Request;)Lokhttp3/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public cancel()V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->httpCall:Lokhttp3/Call;

    if-eqz v0, :cond_0

    .line 52
    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    :cond_0
    return-void
.end method

.method protected executeHttpRequest(Lcom/tencent/qcloud/core/http/HttpRequest;)Lcom/tencent/qcloud/core/http/HttpResult;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/http/HttpRequest<",
            "TT;>;)",
            "Lcom/tencent/qcloud/core/http/HttpResult<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;,
            Lcom/tencent/qcloud/core/common/QCloudServiceException;
        }
    .end annotation

    .line 64
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpRequest;->getResponseBodyConverter()Lcom/tencent/qcloud/core/http/ResponseBodyConverter;

    move-result-object v0

    instance-of v0, v0, Lcom/tencent/qcloud/core/http/SelfCloseConverter;

    const/4 v1, 0x0

    .line 66
    :try_start_0
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->identifier:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/tencent/qcloud/core/http/HttpRequest;->setOkHttpRequestTag(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpRequest;->buildRealRequest()Lokhttp3/Request;

    move-result-object v2

    .line 74
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->okHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v3, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->httpCall:Lokhttp3/Call;

    .line 76
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->eventListenerFiled:Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 78
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "eventListener"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->eventListenerFiled:Ljava/lang/reflect/Field;

    const/4 v3, 0x1

    .line 79
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 80
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->eventListenerFiled:Ljava/lang/reflect/Field;

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->httpCall:Lokhttp3/Call;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/qcloud/core/http/CallMetricsListener;
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :cond_0
    move-object v2, v1

    .line 87
    :goto_0
    :try_start_2
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->httpCall:Lokhttp3/Call;

    invoke-interface {v3}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_1

    .line 90
    :try_start_3
    iget-object v4, p0, Lcom/tencent/qcloud/core/http/OkHttpProxy;->metrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-virtual {v2, v4}, Lcom/tencent/qcloud/core/http/CallMetricsListener;->dumpMetrics(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)V

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_3

    :cond_1
    :goto_1
    if-eqz v3, :cond_2

    .line 95
    invoke-virtual {p0, p1, v3}, Lcom/tencent/qcloud/core/http/OkHttpProxy;->convertResponse(Lcom/tencent/qcloud/core/http/HttpRequest;Lokhttp3/Response;)Lcom/tencent/qcloud/core/http/HttpResult;

    move-result-object p1

    move-object v2, p1

    move-object p1, v1

    goto :goto_2

    .line 99
    :cond_2
    new-instance p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    const-string v2, "http response is null"

    invoke-direct {p1, v2}, Lcom/tencent/qcloud/core/common/QCloudServiceException;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v2, v1

    :goto_2
    if-eqz v3, :cond_6

    if-nez v0, :cond_6

    .line 112
    invoke-static {v3}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_6

    :catchall_0
    move-exception p1

    goto :goto_7

    :catch_2
    move-exception p1

    move-object v3, v1

    .line 103
    :goto_3
    :try_start_4
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Lcom/tencent/qcloud/core/common/QCloudClientException;

    if-eqz v2, :cond_3

    .line 104
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudClientException;

    :goto_4
    move-object v2, v1

    goto :goto_5

    .line 105
    :cond_3
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz v2, :cond_4

    .line 106
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    move-object v2, p1

    move-object p1, v1

    goto :goto_5

    .line 108
    :cond_4
    new-instance v2, Lcom/tencent/qcloud/core/common/QCloudClientException;

    invoke-direct {v2, p1}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object p1, v2

    goto :goto_4

    :goto_5
    if-eqz v3, :cond_5

    if-nez v0, :cond_5

    .line 112
    invoke-static {v3}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_5
    move-object v5, v1

    move-object v1, p1

    move-object p1, v2

    move-object v2, v5

    :cond_6
    :goto_6
    if-nez v1, :cond_8

    if-nez p1, :cond_7

    return-object v2

    .line 120
    :cond_7
    throw p1

    .line 118
    :cond_8
    throw v1

    :catchall_1
    move-exception p1

    move-object v1, v3

    :goto_7
    if-eqz v1, :cond_9

    if-nez v0, :cond_9

    .line 112
    invoke-static {v1}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 114
    :cond_9
    throw p1
.end method
