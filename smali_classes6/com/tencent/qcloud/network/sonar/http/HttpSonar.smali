.class public Lcom/tencent/qcloud/network/sonar/http/HttpSonar;
.super Ljava/lang/Object;
.source "HttpSonar.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/Sonar;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/network/sonar/Sonar<",
        "Lcom/tencent/qcloud/network/sonar/http/HttpResult;",
        ">;"
    }
.end annotation


# instance fields
.field public bypassProxy:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/http/HttpSonar;->bypassProxy:Z

    return-void
.end method


# virtual methods
.method public start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            ")",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/http/HttpResult;",
            ">;"
        }
    .end annotation

    const-string v0, "https://"

    .line 28
    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->isNetworkAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 29
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->HTTP:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Network is not available"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object p1

    .line 32
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 33
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->HTTP:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "request host is null"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object p1

    .line 36
    :cond_1
    new-instance v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;

    invoke-direct {v1}, Lcom/tencent/qcloud/network/sonar/http/HttpResult;-><init>()V

    .line 37
    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getHost()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;->domain:Ljava/lang/String;

    .line 38
    iget-boolean v2, p0, Lcom/tencent/qcloud/network/sonar/http/HttpSonar;->bypassProxy:Z

    iput-boolean v2, v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;->bypassProxy:Z

    const/4 v2, 0x0

    .line 41
    :try_start_0
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;->url:Ljava/lang/String;

    .line 43
    iget-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/http/HttpSonar;->bypassProxy:Z

    if-eqz p1, :cond_2

    .line 44
    sget-object p1, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    .line 45
    invoke-virtual {v3, p1}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    goto :goto_0

    .line 47
    :cond_2
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    :goto_0
    move-object v2, p1

    const/16 p1, 0x3a98

    .line 50
    invoke-virtual {v2, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 51
    invoke-virtual {v2, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 52
    const-string p1, "HEAD"

    invoke-virtual {v2, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 55
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 56
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    .line 60
    iput p1, v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;->responseCode:I

    .line 61
    iput-wide v5, v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;->timeConsuming:J

    .line 62
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p1

    iput-object p1, v1, Lcom/tencent/qcloud/network/sonar/http/HttpResult;->responseHeaders:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    .line 67
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 70
    :cond_3
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->HTTP:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Object;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 64
    :try_start_1
    new-instance v0, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->HTTP:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-direct {v0, v1, p1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_4

    .line 67
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-object v0

    :goto_1
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 69
    :cond_5
    throw p1
.end method

.method public stop()V
    .locals 0

    return-void
.end method
