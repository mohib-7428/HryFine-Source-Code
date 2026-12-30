.class public Lcom/tencent/qcloud/network/sonar/NetworkSonar;
.super Ljava/lang/Object;
.source "NetworkSonar.java"


# static fields
.field private static appContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppContext()Landroid/content/Context;
    .locals 1

    .line 101
    sget-object v0, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method public static sonar(Landroid/content/Context;Lcom/tencent/qcloud/network/sonar/SonarRequest;Ljava/util/List;Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/SonarType;",
            ">;",
            "Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;",
            ")V"
        }
    .end annotation

    .line 33
    const-class v0, Lcom/tencent/qcloud/network/sonar/NetworkSonar;

    monitor-enter v0

    .line 34
    :try_start_0
    sget-object v1, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->appContext:Landroid/content/Context;

    if-nez v1, :cond_0

    .line 35
    sput-object p0, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->appContext:Landroid/content/Context;

    .line 36
    sget-object v1, Lorg/minidns/dnsserverlookup/AndroidUsingExec;->INSTANCE:Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;

    invoke-static {v1}, Lorg/minidns/DnsClient;->removeDNSServerLookupMechanism(Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;)Z

    .line 37
    sget-object v1, Lorg/minidns/dnsserverlookup/AndroidUsingReflection;->INSTANCE:Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;

    invoke-static {v1}, Lorg/minidns/DnsClient;->removeDNSServerLookupMechanism(Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;)Z

    .line 38
    sget-object v1, Lorg/minidns/dnsserverlookup/UnixUsingEtcResolvConf;->INSTANCE:Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;

    invoke-static {v1}, Lorg/minidns/DnsClient;->removeDNSServerLookupMechanism(Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;)Z

    .line 39
    new-instance v1, Lcom/tencent/qcloud/network/sonar/dns/AndroidDnsServerLookup;

    invoke-direct {v1, p0}, Lcom/tencent/qcloud/network/sonar/dns/AndroidDnsServerLookup;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lorg/minidns/DnsClient;->addDnsServerLookupMechanism(Lorg/minidns/dnsserverlookup/DnsServerLookupMechanism;)V

    .line 41
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    invoke-static {p0}, Lcom/tencent/qcloud/network/sonar/utils/Utils;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->setNetworkAvailable(Z)V

    .line 44
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 45
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_8

    .line 47
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/network/sonar/SonarType;

    .line 48
    invoke-interface {p3, v1}, Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;->onStart(Lcom/tencent/qcloud/network/sonar/SonarType;)V

    .line 49
    sget-object v2, Lcom/tencent/qcloud/network/sonar/NetworkSonar$1;->$SwitchMap$com$tencent$qcloud$network$sonar$SonarType:[I

    invoke-virtual {v1}, Lcom/tencent/qcloud/network/sonar/SonarType;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3

    const/4 v3, 0x3

    if-eq v1, v3, :cond_2

    const/4 v3, 0x4

    if-eq v1, v3, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 65
    :cond_1
    invoke-static {p1}, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->sonarHttp(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object v1

    goto :goto_1

    .line 62
    :cond_2
    invoke-static {p1}, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->sonarTraceroute(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object v1

    goto :goto_1

    .line 59
    :cond_3
    invoke-static {p1}, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->sonarPing(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object v1

    goto :goto_1

    .line 51
    :cond_4
    invoke-static {p1}, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->sonarDns(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object v1

    .line 53
    invoke-virtual {v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;->isSuccess()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 54
    invoke-virtual {v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;->getResult()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;

    .line 55
    iget-object v3, v3, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->ip:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->setIp(Ljava/lang/String;)V

    .line 68
    :cond_5
    :goto_1
    invoke-virtual {v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;->isSuccess()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 69
    invoke-interface {p3, v1}, Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;->onSuccess(Lcom/tencent/qcloud/network/sonar/SonarResult;)V

    goto :goto_2

    .line 71
    :cond_6
    invoke-interface {p3, v1}, Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;->onFail(Lcom/tencent/qcloud/network/sonar/SonarResult;)V

    .line 73
    :goto_2
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_7

    .line 75
    invoke-interface {p3, p0}, Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;->onFinish(Ljava/util/List;)V

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_8
    return-void

    :catchall_0
    move-exception p0

    .line 41
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static sonarDns(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            ")",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/dns/DnsResult;",
            ">;"
        }
    .end annotation

    .line 81
    new-instance v0, Lcom/tencent/qcloud/network/sonar/dns/DnsSonar;

    invoke-direct {v0}, Lcom/tencent/qcloud/network/sonar/dns/DnsSonar;-><init>()V

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/network/sonar/dns/DnsSonar;->start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object p0

    return-object p0
.end method

.method public static sonarHttp(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 1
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

    const/4 v0, 0x0

    .line 93
    invoke-static {p0, v0}, Lcom/tencent/qcloud/network/sonar/NetworkSonar;->sonarHttp(Lcom/tencent/qcloud/network/sonar/SonarRequest;Z)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object p0

    return-object p0
.end method

.method public static sonarHttp(Lcom/tencent/qcloud/network/sonar/SonarRequest;Z)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            "Z)",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/http/HttpResult;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Lcom/tencent/qcloud/network/sonar/http/HttpSonar;

    invoke-direct {v0, p1}, Lcom/tencent/qcloud/network/sonar/http/HttpSonar;-><init>(Z)V

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/network/sonar/http/HttpSonar;->start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object p0

    return-object p0
.end method

.method public static sonarPing(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            ")",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/ping/PingResult;",
            ">;"
        }
    .end annotation

    .line 85
    new-instance v0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;

    invoke-direct {v0}, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;-><init>()V

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object p0

    return-object p0
.end method

.method public static sonarTraceroute(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            ")",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;",
            ">;"
        }
    .end annotation

    .line 89
    new-instance v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;

    invoke-direct {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;-><init>()V

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;

    move-result-object p0

    return-object p0
.end method
