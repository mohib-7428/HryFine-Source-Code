.class public Lcom/tencent/cos/xml/CosTrackSonarService;
.super Ljava/lang/Object;
.source "CosTrackSonarService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CosTrackSonarService"


# instance fields
.field private applicationContext:Landroid/content/Context;

.field private final sonarScheduler:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 38
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/CosTrackSonarService;->sonarScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static isIncludeSonar()Z
    .locals 1

    .line 46
    :try_start_0
    const-string v0, "com.tencent.qcloud.network.sonar.NetworkSonar"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private sonar(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 83
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService;->isCloseReport()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/tencent/cos/xml/CosTrackSonarService;->isIncludeSonar()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 88
    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 89
    const-string p3, "host"

    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    if-eqz p4, :cond_1

    .line 94
    sget-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 96
    invoke-static {p2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 97
    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    .line 98
    const-string v4, "dns_ip"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    const-string v4, "dns_lookupTime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    new-instance v1, Lcom/tencent/qcloud/network/sonar/SonarRequest;

    invoke-direct {v1, p2, v3}, Lcom/tencent/qcloud/network/sonar/SonarRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 102
    :cond_1
    sget-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->DNS:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    sget-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    sget-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->TRACEROUTE:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    new-instance v1, Lcom/tencent/qcloud/network/sonar/SonarRequest;

    invoke-direct {v1, p2}, Lcom/tencent/qcloud/network/sonar/SonarRequest;-><init>(Ljava/lang/String;)V

    .line 107
    :goto_0
    iget-object p2, p0, Lcom/tencent/cos/xml/CosTrackSonarService;->applicationContext:Landroid/content/Context;

    new-instance v2, Lcom/tencent/cos/xml/CosTrackSonarService$1;

    invoke-direct {v2, p0, v0, p1, p4}, Lcom/tencent/cos/xml/CosTrackSonarService$1;-><init>(Lcom/tencent/cos/xml/CosTrackSonarService;Ljava/util/Map;Ljava/lang/String;Z)V

    invoke-static {p2, v1, p3, v2}, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->sonar(Landroid/content/Context;Lcom/tencent/qcloud/network/sonar/SonarRequest;Ljava/util/List;Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public failSonar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 74
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 75
    const-string v1, "region"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    const-string p2, "bucket"

    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    const-string p2, "client_trace_id"

    invoke-interface {v0, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    const-string p2, "qcloud_track_cos_sdk_sonar_failure"

    const/4 p3, 0x0

    invoke-direct {p0, p2, p1, v0, p3}, Lcom/tencent/cos/xml/CosTrackSonarService;->sonar(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method synthetic lambda$periodicSonar$0$com-tencent-cos-xml-CosTrackSonarService()V
    .locals 5

    .line 55
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService;->getSonarHosts()Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->get()Lcom/tencent/cos/xml/CosTrackService$SonarHost;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 56
    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->getHost()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosTrackService;->getSonarHosts()Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

    move-result-object v3

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->getSonarHostsAddTimestamp()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0xea60

    div-long/2addr v1, v3

    const-wide/16 v3, 0xf

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    return-void

    .line 62
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 63
    const-string v2, "region"

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->getRegion()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    const-string v2, "bucket"

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->getBucket()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->getHost()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const-string v3, "qcloud_track_cos_sdk_sonar"

    invoke-direct {p0, v3, v0, v1, v2}, Lcom/tencent/cos/xml/CosTrackSonarService;->sonar(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public periodicSonar()V
    .locals 7

    .line 54
    new-instance v1, Lcom/tencent/cos/xml/CosTrackSonarService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/tencent/cos/xml/CosTrackSonarService$$ExternalSyntheticLambda0;-><init>(Lcom/tencent/cos/xml/CosTrackSonarService;)V

    .line 68
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackSonarService;->sonarScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    const-wide/16 v4, 0xa

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService;->applicationContext:Landroid/content/Context;

    return-void
.end method
