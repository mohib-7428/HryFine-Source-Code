.class public Lme/panpf/sketch/http/HurlStack;
.super Ljava/lang/Object;
.source "HurlStack.java"

# interfaces
.implements Lme/panpf/sketch/http/HttpStack;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/http/HurlStack$HurlResponse;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "HurlStack"


# instance fields
.field private addExtraHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private connectTimeout:I

.field private maxRetryCount:I

.field private readTimeout:I

.field private setExtraHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private userAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1b58

    .line 36
    iput v0, p0, Lme/panpf/sketch/http/HurlStack;->readTimeout:I

    const/4 v1, 0x0

    .line 37
    iput v1, p0, Lme/panpf/sketch/http/HurlStack;->maxRetryCount:I

    .line 38
    iput v0, p0, Lme/panpf/sketch/http/HurlStack;->connectTimeout:I

    return-void
.end method


# virtual methods
.method public bridge synthetic addExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HttpStack;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lme/panpf/sketch/http/HurlStack;->addExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HurlStack;

    move-result-object p1

    return-object p1
.end method

.method public addExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HurlStack;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lme/panpf/sketch/http/HurlStack;"
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lme/panpf/sketch/http/HurlStack;->addExtraHeaders:Ljava/util/Map;

    return-object p0
.end method

.method public canRetry(Ljava/lang/Throwable;)Z
    .locals 0

    .line 117
    instance-of p1, p1, Ljava/net/SocketTimeoutException;

    return p1
.end method

.method public getAddExtraHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lme/panpf/sketch/http/HurlStack;->addExtraHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public getConnectTimeout()I
    .locals 1

    .line 57
    iget v0, p0, Lme/panpf/sketch/http/HurlStack;->connectTimeout:I

    return v0
.end method

.method public getExtraHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lme/panpf/sketch/http/HurlStack;->setExtraHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public getMaxRetryCount()I
    .locals 1

    .line 45
    iget v0, p0, Lme/panpf/sketch/http/HurlStack;->maxRetryCount:I

    return v0
.end method

.method public getReadTimeout()I
    .locals 1

    .line 69
    iget v0, p0, Lme/panpf/sketch/http/HurlStack;->readTimeout:I

    return v0
.end method

.method public getResponse(Ljava/lang/String;)Lme/panpf/sketch/http/HttpStack$Response;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 132
    iget v1, p0, Lme/panpf/sketch/http/HurlStack;->connectTimeout:I

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 133
    iget v1, p0, Lme/panpf/sketch/http/HurlStack;->readTimeout:I

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 134
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 141
    iget-object v1, p0, Lme/panpf/sketch/http/HurlStack;->userAgent:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 142
    const-string v2, "User-Agent"

    invoke-virtual {v0, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/http/HurlStack;->addExtraHeaders:Ljava/util/Map;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 146
    iget-object v1, p0, Lme/panpf/sketch/http/HurlStack;->addExtraHeaders:Ljava/util/Map;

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

    .line 147
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 150
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/http/HurlStack;->setExtraHeaders:Ljava/util/Map;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 151
    iget-object v1, p0, Lme/panpf/sketch/http/HurlStack;->setExtraHeaders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 152
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 156
    :cond_2
    invoke-virtual {p0, p1, v0}, Lme/panpf/sketch/http/HurlStack;->processRequest(Ljava/lang/String;Ljava/net/HttpURLConnection;)V

    .line 158
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 160
    new-instance p1, Lme/panpf/sketch/http/HurlStack$HurlResponse;

    invoke-direct {p1, v0}, Lme/panpf/sketch/http/HurlStack$HurlResponse;-><init>(Ljava/net/HttpURLConnection;)V

    return-object p1
.end method

.method public getUserAgent()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/http/HurlStack;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method protected processRequest(Ljava/lang/String;Ljava/net/HttpURLConnection;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic setConnectTimeout(I)Lme/panpf/sketch/http/HttpStack;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lme/panpf/sketch/http/HurlStack;->setConnectTimeout(I)Lme/panpf/sketch/http/HurlStack;

    move-result-object p1

    return-object p1
.end method

.method public setConnectTimeout(I)Lme/panpf/sketch/http/HurlStack;
    .locals 0

    .line 63
    iput p1, p0, Lme/panpf/sketch/http/HurlStack;->connectTimeout:I

    return-object p0
.end method

.method public bridge synthetic setExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HttpStack;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lme/panpf/sketch/http/HurlStack;->setExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HurlStack;

    move-result-object p1

    return-object p1
.end method

.method public setExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HurlStack;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lme/panpf/sketch/http/HurlStack;"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lme/panpf/sketch/http/HurlStack;->setExtraHeaders:Ljava/util/Map;

    return-object p0
.end method

.method public bridge synthetic setMaxRetryCount(I)Lme/panpf/sketch/http/HttpStack;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lme/panpf/sketch/http/HurlStack;->setMaxRetryCount(I)Lme/panpf/sketch/http/HurlStack;

    move-result-object p1

    return-object p1
.end method

.method public setMaxRetryCount(I)Lme/panpf/sketch/http/HurlStack;
    .locals 0

    .line 51
    iput p1, p0, Lme/panpf/sketch/http/HurlStack;->maxRetryCount:I

    return-object p0
.end method

.method public bridge synthetic setReadTimeout(I)Lme/panpf/sketch/http/HttpStack;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lme/panpf/sketch/http/HurlStack;->setReadTimeout(I)Lme/panpf/sketch/http/HurlStack;

    move-result-object p1

    return-object p1
.end method

.method public setReadTimeout(I)Lme/panpf/sketch/http/HurlStack;
    .locals 0

    .line 75
    iput p1, p0, Lme/panpf/sketch/http/HurlStack;->readTimeout:I

    return-object p0
.end method

.method public bridge synthetic setUserAgent(Ljava/lang/String;)Lme/panpf/sketch/http/HttpStack;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lme/panpf/sketch/http/HurlStack;->setUserAgent(Ljava/lang/String;)Lme/panpf/sketch/http/HurlStack;

    move-result-object p1

    return-object p1
.end method

.method public setUserAgent(Ljava/lang/String;)Lme/panpf/sketch/http/HurlStack;
    .locals 0

    .line 87
    iput-object p1, p0, Lme/panpf/sketch/http/HurlStack;->userAgent:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 123
    iget v0, p0, Lme/panpf/sketch/http/HurlStack;->maxRetryCount:I

    .line 124
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/http/HurlStack;->connectTimeout:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lme/panpf/sketch/http/HurlStack;->readTimeout:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lme/panpf/sketch/http/HurlStack;->userAgent:Ljava/lang/String;

    const-string v4, "HurlStack"

    filled-new-array {v4, v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 123
    const-string v1, "%s(maxRetryCount=%d,connectTimeout=%d,readTimeout=%d,userAgent=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
