.class public Lcom/tencent/qcloud/core/http/HttpTaskMetrics;
.super Ljava/lang/Object;
.source "HttpTaskMetrics.java"


# instance fields
.field private calculateMD5STookTime:J

.field private calculateMD5StartTime:J

.field connectAddress:Ljava/net/InetAddress;

.field connectStartTimestamp:J

.field connectTookTime:J

.field dnsLookupTookTime:J

.field dnsStartTimestamp:J

.field domainName:Ljava/lang/String;

.field private fullTaskStartTime:J

.field private fullTaskTookTime:J

.field private httpTaskStartTime:J

.field private httpTaskTookTime:J

.field private isClockSkewedRetry:Z

.field readResponseBodyStartTimestamp:J

.field readResponseBodyTookTime:J

.field readResponseHeaderStartTimestamp:J

.field readResponseHeaderTookTime:J

.field remoteAddress:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field

.field requestBodyByteCount:J

.field responseBodyByteCount:J

.field private retryCount:I

.field secureConnectStartTimestamp:J

.field secureConnectTookTime:J

.field private signRequestStartTime:J

.field private signRequestTookTime:J

.field writeRequestBodyStartTimestamp:J

.field writeRequestBodyTookTime:J

.field writeRequestHeaderStartTimestamp:J

.field writeRequestHeaderTookTime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createMetricsWithHost(Ljava/lang/String;)Lcom/tencent/qcloud/core/http/HttpTaskMetrics;
    .locals 1

    .line 263
    new-instance v0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;-><init>()V

    .line 264
    iput-object p0, v0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    return-object v0
.end method

.method private toSeconds(J)D
    .locals 2

    long-to-double p1, p1

    const-wide v0, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p1, v0

    return-wide p1
.end method


# virtual methods
.method public calculateMD5STookTime()D
    .locals 2

    .line 161
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public connectTookTime()D
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public dnsLookupTookTime()D
    .locals 2

    .line 134
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public fullTaskTookTime()D
    .locals 2

    .line 215
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public getConnectAddress()Ljava/net/InetAddress;
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    return-object v0
.end method

.method public getDomainName()Ljava/lang/String;
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteAddress()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 223
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->remoteAddress:Ljava/util/List;

    return-object v0
.end method

.method public getRetryCount()I
    .locals 1

    .line 243
    iget v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->retryCount:I

    return v0
.end method

.method public httpTaskFullTime()D
    .locals 2

    .line 125
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public isClockSkewedRetry()Z
    .locals 1

    .line 251
    iget-boolean v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->isClockSkewedRetry:Z

    return v0
.end method

.method public declared-synchronized merge(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;)Lcom/tencent/qcloud/core/http/HttpTaskMetrics;
    .locals 4

    monitor-enter p0

    .line 285
    :try_start_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    iget-object v1, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    .line 286
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 287
    monitor-exit p0

    return-object p0

    .line 290
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 291
    iput-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    .line 294
    :cond_1
    iget-wide v0, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime:J

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime:J

    .line 295
    iget-wide v0, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime:J

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime:J

    .line 296
    iget-wide v0, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime:J

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime:J

    .line 297
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderTookTime:J

    .line 298
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyTookTime:J

    .line 299
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderTookTime:J

    .line 300
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyTookTime:J

    .line 301
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount:J

    .line 302
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount:J

    .line 303
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime:J

    .line 304
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskTookTime:J

    .line 305
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime:J

    .line 306
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime:J

    iget-wide v2, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime:J

    .line 307
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getRemoteAddress()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 308
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getRemoteAddress()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->remoteAddress:Ljava/util/List;

    .line 310
    :cond_2
    iget-object v0, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    if-eqz v0, :cond_3

    .line 311
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    .line 313
    :cond_3
    iget v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->retryCount:I

    iget v1, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->retryCount:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->retryCount:I

    .line 314
    iget-boolean v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->isClockSkewedRetry:Z

    if-nez v0, :cond_4

    .line 315
    iget-boolean p1, p1, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->isClockSkewedRetry:Z

    iput-boolean p1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->isClockSkewedRetry:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 317
    :cond_4
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method onCalculateMD5End()V
    .locals 6

    .line 100
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5StartTime:J

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime:J

    return-void
.end method

.method onCalculateMD5Start()V
    .locals 2

    .line 96
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5StartTime:J

    return-void
.end method

.method public onDataReady()V
    .locals 0

    return-void
.end method

.method onHttpTaskEnd()V
    .locals 4

    .line 90
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskStartTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 91
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskStartTime:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskTookTime:J

    :cond_0
    return-void
.end method

.method onHttpTaskStart()V
    .locals 2

    .line 86
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskStartTime:J

    return-void
.end method

.method onSignRequestEnd()V
    .locals 6

    .line 108
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestStartTime:J

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime:J

    return-void
.end method

.method onSignRequestStart()V
    .locals 2

    .line 104
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestStartTime:J

    return-void
.end method

.method onTaskEnd()V
    .locals 4

    .line 81
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskStartTime:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime:J

    .line 82
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->onDataReady()V

    return-void
.end method

.method onTaskStart()V
    .locals 2

    .line 77
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskStartTime:J

    return-void
.end method

.method public readResponseBodyTookTime()D
    .locals 2

    .line 188
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public readResponseHeaderTookTime()D
    .locals 2

    .line 179
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public recordConnectAddress(Ljava/net/InetAddress;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 272
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    :cond_0
    return-void
.end method

.method public requestBodyByteCount()J
    .locals 2

    .line 112
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount:J

    return-wide v0
.end method

.method public responseBodyByteCount()J
    .locals 2

    .line 116
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount:J

    return-wide v0
.end method

.method public secureConnectTookTime()D
    .locals 2

    .line 152
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public setClockSkewedRetry(Z)V
    .locals 0

    .line 255
    iput-boolean p1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->isClockSkewedRetry:Z

    return-void
.end method

.method public setDomainName(Ljava/lang/String;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    return-void
.end method

.method public setRetryCount(I)V
    .locals 0

    .line 247
    iput p1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->retryCount:I

    return-void
.end method

.method public signRequestTookTime()D
    .locals 2

    .line 170
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Http Metrics: \ndomain : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 324
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->domainName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nconnectAddress : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 325
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectAddress:Ljava/net/InetAddress;

    const-string v2, "null"

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nretryCount : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 326
    iget v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->retryCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nisClockSkewedRetry : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 327
    iget-boolean v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->isClockSkewedRetry:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndns : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 328
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->remoteAddress:Ljava/util/List;

    if-eqz v1, :cond_1

    move-object v2, v1

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nfullTaskTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 329
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nhttpTaskTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 330
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskFullTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ncalculateMD5STookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 331
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nsignRequestTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 332
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndnsStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 333
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ndnsLookupTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 334
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nconnectStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 335
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nconnectTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 336
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nsecureConnectStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 337
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nsecureConnectTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 338
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nwriteRequestHeaderStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 339
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nwriteRequestHeaderTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 340
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nwriteRequestBodyStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 341
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nwriteRequestBodyTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 342
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nreadResponseHeaderStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 343
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nreadResponseHeaderTookTime : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 344
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nreadResponseBodyStartTimestamp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 345
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "readResponseBodyTookTime : "

    .line 346
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyTookTime()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 347
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeRequestBodyTookTime()D
    .locals 2

    .line 197
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public writeRequestHeaderTookTime()D
    .locals 2

    .line 206
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderTookTime:J

    invoke-direct {p0, v0, v1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->toSeconds(J)D

    move-result-wide v0

    return-wide v0
.end method
