.class public abstract Lcom/tencent/qcloud/core/http/NetworkProxy;
.super Ljava/lang/Object;
.source "NetworkProxy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected identifier:Ljava/lang/String;

.field protected mProgressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

.field private mRetryInterceptor:Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;

.field protected metrics:Lcom/tencent/qcloud/core/http/HttpTaskMetrics;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract callHttpRequest(Lokhttp3/Request;)Lokhttp3/Response;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract cancel()V
.end method

.method protected convertResponse(Lcom/tencent/qcloud/core/http/HttpRequest;Lokhttp3/Response;)Lcom/tencent/qcloud/core/http/HttpResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/http/HttpRequest<",
            "TT;>;",
            "Lokhttp3/Response;",
            ")",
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

    .line 99
    new-instance v0, Lcom/tencent/qcloud/core/http/HttpResponse;

    invoke-direct {v0, p1, p2}, Lcom/tencent/qcloud/core/http/HttpResponse;-><init>(Lcom/tencent/qcloud/core/http/HttpRequest;Lokhttp3/Response;)V

    .line 100
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpRequest;->getResponseBodyConverter()Lcom/tencent/qcloud/core/http/ResponseBodyConverter;

    move-result-object p1

    .line 101
    instance-of p2, p1, Lcom/tencent/qcloud/core/http/ProgressBody;

    if-eqz p2, :cond_0

    .line 102
    move-object p2, p1

    check-cast p2, Lcom/tencent/qcloud/core/http/ProgressBody;

    iget-object v1, p0, Lcom/tencent/qcloud/core/http/NetworkProxy;->mProgressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    invoke-interface {p2, v1}, Lcom/tencent/qcloud/core/http/ProgressBody;->setProgressListener(Lcom/tencent/qcloud/core/common/QCloudProgressListener;)V

    .line 104
    :cond_0
    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/ResponseBodyConverter;->convert(Lcom/tencent/qcloud/core/http/HttpResponse;)Ljava/lang/Object;

    move-result-object p1

    .line 105
    new-instance p2, Lcom/tencent/qcloud/core/http/HttpResult;

    invoke-direct {p2, v0, p1}, Lcom/tencent/qcloud/core/http/HttpResult;-><init>(Lcom/tencent/qcloud/core/http/HttpResponse;Ljava/lang/Object;)V

    return-object p2
.end method

.method protected disconnect()V
    .locals 0

    return-void
.end method

.method protected executeHttpRequest(Lcom/tencent/qcloud/core/http/HttpRequest;)Lcom/tencent/qcloud/core/http/HttpResult;
    .locals 5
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

    .line 55
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpRequest;->getResponseBodyConverter()Lcom/tencent/qcloud/core/http/ResponseBodyConverter;

    move-result-object v0

    instance-of v0, v0, Lcom/tencent/qcloud/core/http/SelfCloseConverter;

    const/4 v1, 0x0

    .line 57
    :try_start_0
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/NetworkProxy;->identifier:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/tencent/qcloud/core/http/HttpRequest;->setOkHttpRequestTag(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpRequest;->buildRealRequest()Lokhttp3/Request;

    move-result-object v2

    .line 60
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/NetworkProxy;->mRetryInterceptor:Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;

    if-eqz v3, :cond_0

    .line 61
    invoke-virtual {v3, p0, v2}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;->intercept(Lcom/tencent/qcloud/core/http/NetworkProxy;Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v2

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p0, v2}, Lcom/tencent/qcloud/core/http/NetworkProxy;->callHttpRequest(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    if-eqz v2, :cond_1

    .line 67
    :try_start_1
    invoke-virtual {p0, p1, v2}, Lcom/tencent/qcloud/core/http/NetworkProxy;->convertResponse(Lcom/tencent/qcloud/core/http/HttpRequest;Lokhttp3/Response;)Lcom/tencent/qcloud/core/http/HttpResult;

    move-result-object p1

    move-object v3, p1

    move-object p1, v1

    goto :goto_1

    .line 69
    :cond_1
    new-instance p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    const-string v3, "http response is null"

    invoke-direct {p1, v3}, Lcom/tencent/qcloud/core/common/QCloudServiceException;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v3, v1

    :goto_1
    if-eqz v2, :cond_2

    if-nez v0, :cond_2

    .line 81
    invoke-static {v2}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 84
    :cond_2
    :try_start_2
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/NetworkProxy;->disconnect()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_5

    :catch_0
    move-exception p1

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_6

    :catch_1
    move-exception p1

    move-object v2, v1

    .line 72
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    instance-of v3, v3, Lcom/tencent/qcloud/core/common/QCloudClientException;

    if-eqz v3, :cond_3

    .line 73
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudClientException;

    :goto_3
    move-object v3, v1

    goto :goto_4

    .line 74
    :cond_3
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    instance-of v3, v3, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    if-eqz v3, :cond_4

    .line 75
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    check-cast p1, Lcom/tencent/qcloud/core/common/QCloudServiceException;

    move-object v3, p1

    move-object p1, v1

    goto :goto_4

    .line 77
    :cond_4
    new-instance v3, Lcom/tencent/qcloud/core/common/QCloudClientException;

    invoke-direct {v3, p1}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object p1, v3

    goto :goto_3

    :goto_4
    if-eqz v2, :cond_5

    if-nez v0, :cond_5

    .line 81
    invoke-static {v2}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 84
    :cond_5
    :try_start_4
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/NetworkProxy;->disconnect()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    move-object v4, v1

    move-object v1, p1

    move-object p1, v3

    move-object v3, v4

    :catch_3
    :goto_5
    if-nez v1, :cond_7

    if-nez p1, :cond_6

    return-object v3

    .line 91
    :cond_6
    throw p1

    .line 89
    :cond_7
    throw v1

    :catchall_1
    move-exception p1

    move-object v1, v2

    :goto_6
    if-eqz v1, :cond_8

    if-nez v0, :cond_8

    .line 81
    invoke-static {v1}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 84
    :cond_8
    :try_start_5
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/NetworkProxy;->disconnect()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 86
    :catch_4
    throw p1
.end method

.method public setRetryInterceptor(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/NetworkProxy;->mRetryInterceptor:Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;

    return-void
.end method
