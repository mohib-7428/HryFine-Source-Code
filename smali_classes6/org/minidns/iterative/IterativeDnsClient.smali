.class public Lorg/minidns/iterative/IterativeDnsClient;
.super Lorg/minidns/AbstractDnsClient;
.source "IterativeDnsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;
    }
.end annotation


# instance fields
.field maxSteps:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Lorg/minidns/AbstractDnsClient;-><init>()V

    const/16 v0, 0x80

    .line 52
    iput v0, p0, Lorg/minidns/iterative/IterativeDnsClient;->maxSteps:I

    return-void
.end method

.method public constructor <init>(Lorg/minidns/DnsCache;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lorg/minidns/AbstractDnsClient;-><init>(Lorg/minidns/DnsCache;)V

    const/16 p1, 0x80

    .line 52
    iput p1, p0, Lorg/minidns/iterative/IterativeDnsClient;->maxSteps:I

    return-void
.end method

.method protected static abortIfFatal(Ljava/io/IOException;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 498
    instance-of v0, p0, Lorg/minidns/iterative/IterativeClientException$LoopDetected;

    if-nez v0, :cond_0

    return-void

    .line 499
    :cond_0
    throw p0
.end method

.method static synthetic access$300()Lorg/minidns/AbstractDnsClient$IpVersionSetting;
    .locals 1

    .line 50
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient;->DEFAULT_IP_VERSION_SETTING:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    return-object v0
.end method

.method static synthetic access$400()Lorg/minidns/AbstractDnsClient$IpVersionSetting;
    .locals 1

    .line 50
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient;->DEFAULT_IP_VERSION_SETTING:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    return-object v0
.end method

.method static synthetic access$500()Lorg/minidns/AbstractDnsClient$IpVersionSetting;
    .locals 1

    .line 50
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient;->DEFAULT_IP_VERSION_SETTING:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    return-object v0
.end method

.method static synthetic access$600()Lorg/minidns/AbstractDnsClient$IpVersionSetting;
    .locals 1

    .line 50
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient;->DEFAULT_IP_VERSION_SETTING:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    return-object v0
.end method

.method public static getRootServer(C)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C)",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 371
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient;->DEFAULT_IP_VERSION_SETTING:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    invoke-static {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getRootServer(CLorg/minidns/AbstractDnsClient$IpVersionSetting;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getRootServer(CLorg/minidns/AbstractDnsClient$IpVersionSetting;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C",
            "Lorg/minidns/AbstractDnsClient$IpVersionSetting;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 375
    invoke-static {p0}, Lorg/minidns/constants/DnsRootServer;->getIpv4RootServerById(C)Ljava/net/Inet4Address;

    move-result-object v0

    .line 376
    invoke-static {p0}, Lorg/minidns/constants/DnsRootServer;->getIpv6RootServerById(C)Ljava/net/Inet6Address;

    move-result-object p0

    .line 377
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 378
    sget-object v3, Lorg/minidns/iterative/IterativeDnsClient$1;->$SwitchMap$org$minidns$AbstractDnsClient$IpVersionSetting:[I

    invoke-virtual {p1}, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->ordinal()I

    move-result p1

    aget p1, v3, p1

    const/4 v3, 0x1

    if-eq p1, v3, :cond_5

    if-eq p1, v2, :cond_4

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 399
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz v0, :cond_6

    .line 402
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 391
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    if-eqz p0, :cond_6

    .line 394
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    if-eqz p0, :cond_6

    .line 386
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    if-eqz v0, :cond_6

    .line 381
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_0
    return-object v1
.end method

.method private static getTargets(Ljava/util/Collection;Ljava/util/Collection;)[Ljava/net/InetAddress;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/minidns/record/InternetAddressRR<",
            "+",
            "Ljava/net/InetAddress;",
            ">;>;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/minidns/record/InternetAddressRR<",
            "+",
            "Ljava/net/InetAddress;",
            ">;>;)[",
            "Ljava/net/InetAddress;"
        }
    .end annotation

    const/4 v0, 0x2

    .line 87
    new-array v0, v0, [Ljava/net/InetAddress;

    .line 89
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/minidns/record/InternetAddressRR;

    .line 90
    aget-object v4, v0, v3

    if-nez v4, :cond_0

    .line 91
    invoke-virtual {v1}, Lorg/minidns/record/InternetAddressRR;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v4

    aput-object v4, v0, v3

    .line 93
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    aget-object p0, v0, v2

    if-nez p0, :cond_1

    .line 98
    invoke-virtual {v1}, Lorg/minidns/record/InternetAddressRR;->getInetAddress()Ljava/net/InetAddress;

    move-result-object p0

    aput-object p0, v0, v2

    .line 103
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/minidns/record/InternetAddressRR;

    .line 104
    aget-object v1, v0, v3

    if-nez v1, :cond_2

    .line 105
    invoke-virtual {p1}, Lorg/minidns/record/InternetAddressRR;->getInetAddress()Ljava/net/InetAddress;

    move-result-object p1

    aput-object p1, v0, v3

    goto :goto_1

    .line 108
    :cond_2
    aget-object p0, v0, v2

    if-nez p0, :cond_3

    .line 109
    invoke-virtual {p1}, Lorg/minidns/record/InternetAddressRR;->getInetAddress()Ljava/net/InetAddress;

    move-result-object p0

    aput-object p0, v0, v2

    :cond_3
    return-object v0
.end method

.method private static inetAddressFromRecord(Ljava/lang/String;Lorg/minidns/record/A;)Ljava/net/InetAddress;
    .locals 0

    .line 354
    :try_start_0
    invoke-virtual {p1}, Lorg/minidns/record/A;->getIp()[B

    move-result-object p1

    invoke-static {p0, p1}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 357
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static inetAddressFromRecord(Ljava/lang/String;Lorg/minidns/record/AAAA;)Ljava/net/InetAddress;
    .locals 0

    .line 363
    :try_start_0
    invoke-virtual {p1}, Lorg/minidns/record/AAAA;->getIp()[B

    move-result-object p1

    invoke-static {p0, p1}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 366
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private newIpResultSetBuilder()Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;
    .locals 3

    .line 422
    new-instance v0, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;

    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;-><init>(Ljava/util/Random;Lorg/minidns/iterative/IterativeDnsClient$1;)V

    return-object v0
.end method

.method private queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;)Lorg/minidns/dnsqueryresult/DnsQueryResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-virtual {p2}, Lorg/minidns/dnsmessage/DnsMessage;->getQuestion()Lorg/minidns/dnsmessage/Question;

    move-result-object v0

    .line 121
    iget-object v0, v0, Lorg/minidns/dnsmessage/Question;->name:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v0}, Lorg/minidns/dnsname/DnsName;->getParent()Lorg/minidns/dnsname/DnsName;

    move-result-object v0

    .line 123
    sget-object v1, Lorg/minidns/iterative/IterativeDnsClient$1;->$SwitchMap$org$minidns$AbstractDnsClient$IpVersionSetting:[I

    iget-object v2, p0, Lorg/minidns/iterative/IterativeDnsClient;->ipVersionSetting:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    invoke-virtual {v2}, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v1, v5, :cond_5

    if-eq v1, v4, :cond_2

    const/4 v7, 0x0

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    .line 150
    invoke-virtual {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getCachedIPv6NameserverAddressesFor(Lorg/minidns/dnsname/DnsName;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getCachedIPv4NameserverAddressesFor(Lorg/minidns/dnsname/DnsName;)Ljava/util/Set;

    move-result-object v8

    invoke-static {v1, v8}, Lorg/minidns/iterative/IterativeDnsClient;->getTargets(Ljava/util/Collection;Ljava/util/Collection;)[Ljava/net/InetAddress;

    move-result-object v1

    .line 151
    aget-object v7, v1, v7

    .line 152
    aget-object v1, v1, v5

    goto :goto_2

    .line 155
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    .line 145
    :cond_1
    invoke-virtual {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getCachedIPv4NameserverAddressesFor(Lorg/minidns/dnsname/DnsName;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getCachedIPv6NameserverAddressesFor(Lorg/minidns/dnsname/DnsName;)Ljava/util/Set;

    move-result-object v8

    invoke-static {v1, v8}, Lorg/minidns/iterative/IterativeDnsClient;->getTargets(Ljava/util/Collection;Ljava/util/Collection;)[Ljava/net/InetAddress;

    move-result-object v1

    .line 146
    aget-object v7, v1, v7

    .line 147
    aget-object v1, v1, v5

    goto :goto_2

    .line 135
    :cond_2
    invoke-virtual {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getCachedIPv6NameserverAddressesFor(Lorg/minidns/dnsname/DnsName;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v7, v6

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/minidns/record/AAAA;

    if-nez v7, :cond_3

    .line 137
    invoke-virtual {v8}, Lorg/minidns/record/AAAA;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v7

    goto :goto_0

    .line 140
    :cond_3
    invoke-virtual {v8}, Lorg/minidns/record/AAAA;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v1

    goto :goto_2

    :cond_4
    move-object v1, v6

    goto :goto_2

    .line 125
    :cond_5
    invoke-virtual {p0, v0}, Lorg/minidns/iterative/IterativeDnsClient;->getCachedIPv4NameserverAddressesFor(Lorg/minidns/dnsname/DnsName;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v7, v6

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/minidns/record/A;

    if-nez v7, :cond_6

    .line 127
    invoke-virtual {v8}, Lorg/minidns/record/A;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v7

    goto :goto_1

    .line 130
    :cond_6
    invoke-virtual {v8}, Lorg/minidns/record/A;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v1

    :goto_2
    if-nez v7, :cond_b

    .line 160
    sget-object v0, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    .line 161
    sget-object v8, Lorg/minidns/iterative/IterativeDnsClient$1;->$SwitchMap$org$minidns$AbstractDnsClient$IpVersionSetting:[I

    iget-object v9, p0, Lorg/minidns/iterative/IterativeDnsClient;->ipVersionSetting:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    invoke-virtual {v9}, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->ordinal()I

    move-result v9

    aget v8, v8, v9

    if-eq v8, v5, :cond_a

    if-eq v8, v4, :cond_9

    if-eq v8, v3, :cond_8

    if-eq v8, v2, :cond_7

    goto :goto_3

    .line 173
    :cond_7
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    invoke-static {v1}, Lorg/minidns/constants/DnsRootServer;->getRandomIpv6RootServer(Ljava/util/Random;)Ljava/net/Inet6Address;

    move-result-object v7

    .line 174
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    invoke-static {v1}, Lorg/minidns/constants/DnsRootServer;->getRandomIpv4RootServer(Ljava/util/Random;)Ljava/net/Inet4Address;

    move-result-object v1

    goto :goto_3

    .line 169
    :cond_8
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    invoke-static {v1}, Lorg/minidns/constants/DnsRootServer;->getRandomIpv4RootServer(Ljava/util/Random;)Ljava/net/Inet4Address;

    move-result-object v7

    .line 170
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    invoke-static {v1}, Lorg/minidns/constants/DnsRootServer;->getRandomIpv6RootServer(Ljava/util/Random;)Ljava/net/Inet6Address;

    move-result-object v1

    goto :goto_3

    .line 166
    :cond_9
    iget-object v2, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    invoke-static {v2}, Lorg/minidns/constants/DnsRootServer;->getRandomIpv6RootServer(Ljava/util/Random;)Ljava/net/Inet6Address;

    move-result-object v7

    goto :goto_3

    .line 163
    :cond_a
    iget-object v2, p0, Lorg/minidns/iterative/IterativeDnsClient;->insecureRandom:Ljava/util/Random;

    invoke-static {v2}, Lorg/minidns/constants/DnsRootServer;->getRandomIpv4RootServer(Ljava/util/Random;)Ljava/net/Inet4Address;

    move-result-object v7

    .line 179
    :cond_b
    :goto_3
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 182
    :try_start_0
    invoke-direct {p0, p1, p2, v7, v0}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;Ljava/net/InetAddress;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v3

    .line 184
    invoke-static {v3}, Lorg/minidns/iterative/IterativeDnsClient;->abortIfFatal(Ljava/io/IOException;)V

    .line 185
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_c

    .line 190
    :try_start_1
    invoke-direct {p0, p1, p2, v1, v0}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;Ljava/net/InetAddress;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    .line 192
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    :cond_c
    invoke-static {v2}, Lorg/minidns/util/MultipleIoException;->throwIfRequired(Ljava/util/List;)V

    return-object v6
.end method

.method private queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;Ljava/net/InetAddress;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsqueryresult/DnsQueryResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    invoke-virtual {p1, p3, p2}, Lorg/minidns/iterative/ResolutionState;->recurse(Ljava/net/InetAddress;Lorg/minidns/dnsmessage/DnsMessage;)V

    .line 203
    invoke-virtual {p0, p2, p3}, Lorg/minidns/iterative/IterativeDnsClient;->query(Lorg/minidns/dnsmessage/DnsMessage;Ljava/net/InetAddress;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p3

    .line 205
    iget-object v0, p3, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    .line 206
    iget-boolean v1, v0, Lorg/minidns/dnsmessage/DnsMessage;->authoritativeAnswer:Z

    if-eqz v1, :cond_0

    return-object p3

    .line 210
    :cond_0
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->cache:Lorg/minidns/DnsCache;

    if-eqz v1, :cond_1

    .line 211
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->cache:Lorg/minidns/DnsCache;

    invoke-virtual {v1, p2, p3, p4}, Lorg/minidns/DnsCache;->offer(Lorg/minidns/dnsmessage/DnsMessage;Lorg/minidns/dnsqueryresult/DnsQueryResult;Lorg/minidns/dnsname/DnsName;)V

    .line 214
    :cond_1
    invoke-virtual {v0}, Lorg/minidns/dnsmessage/DnsMessage;->copyAuthority()Ljava/util/List;

    move-result-object v1

    .line 216
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 219
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 220
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/minidns/record/Record;

    const-class v5, Lorg/minidns/record/NS;

    invoke-virtual {v4, v5}, Lorg/minidns/record/Record;->ifPossibleAs(Ljava/lang/Class;)Lorg/minidns/record/Record;

    move-result-object v4

    if-nez v4, :cond_3

    .line 222
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 225
    :cond_3
    iget-object v5, v4, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast v5, Lorg/minidns/record/NS;

    iget-object v5, v5, Lorg/minidns/record/NS;->target:Lorg/minidns/dnsname/DnsName;

    .line 226
    invoke-direct {p0, v0, v5}, Lorg/minidns/iterative/IterativeDnsClient;->searchAdditional(Lorg/minidns/dnsmessage/DnsMessage;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;

    move-result-object v5

    .line 227
    iget-object v5, v5, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;->addresses:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 228
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/InetAddress;

    .line 231
    :try_start_0
    iget-object v7, v4, Lorg/minidns/record/Record;->name:Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, p1, p2, v6, v7}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;Ljava/net/InetAddress;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v6

    .line 233
    invoke-static {v6}, Lorg/minidns/iterative/IterativeDnsClient;->abortIfFatal(Ljava/io/IOException;)V

    .line 234
    sget-object v7, Lorg/minidns/iterative/IterativeDnsClient;->LOGGER:Ljava/util/logging/Logger;

    sget-object v8, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    const-string v9, "Exception while recursing"

    invoke-virtual {v7, v8, v9, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 235
    invoke-virtual {p1}, Lorg/minidns/iterative/ResolutionState;->decrementSteps()V

    .line 236
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_4

    .line 238
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 247
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/minidns/record/Record;

    .line 248
    invoke-virtual {p2}, Lorg/minidns/dnsmessage/DnsMessage;->getQuestion()Lorg/minidns/dnsmessage/Question;

    move-result-object v3

    .line 249
    iget-object v4, v1, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast v4, Lorg/minidns/record/NS;

    iget-object v4, v4, Lorg/minidns/record/NS;->target:Lorg/minidns/dnsname/DnsName;

    .line 253
    iget-object v5, v3, Lorg/minidns/dnsmessage/Question;->name:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v5, v4}, Lorg/minidns/dnsname/DnsName;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-object v5, v3, Lorg/minidns/dnsmessage/Question;->type:Lorg/minidns/record/Record$TYPE;

    sget-object v6, Lorg/minidns/record/Record$TYPE;->A:Lorg/minidns/record/Record$TYPE;

    if-eq v5, v6, :cond_6

    iget-object v3, v3, Lorg/minidns/dnsmessage/Question;->type:Lorg/minidns/record/Record$TYPE;

    sget-object v5, Lorg/minidns/record/Record$TYPE;->AAAA:Lorg/minidns/record/Record$TYPE;

    if-ne v3, v5, :cond_7

    goto :goto_2

    .line 258
    :cond_7
    :try_start_1
    invoke-direct {p0, p1, v4}, Lorg/minidns/iterative/IterativeDnsClient;->resolveIpRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;

    move-result-object v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v3

    .line 260
    invoke-virtual {p1}, Lorg/minidns/iterative/ResolutionState;->decrementSteps()V

    .line 261
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    :goto_3
    if-nez v3, :cond_8

    goto :goto_2

    .line 267
    :cond_8
    iget-object v3, v3, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;->addresses:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    .line 270
    :try_start_2
    iget-object v5, v1, Lorg/minidns/record/Record;->name:Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, p1, p2, v4, v5}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;Ljava/net/InetAddress;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    return-object p1

    :catch_2
    move-exception v4

    .line 272
    invoke-virtual {p1}, Lorg/minidns/iterative/ResolutionState;->decrementSteps()V

    .line 273
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 280
    :cond_9
    invoke-static {v2}, Lorg/minidns/util/MultipleIoException;->throwIfRequired(Ljava/util/List;)V

    .line 284
    new-instance p1, Lorg/minidns/iterative/IterativeClientException$NotAuthoritativeNorGlueRrFound;

    invoke-direct {p1, p2, p3, p4}, Lorg/minidns/iterative/IterativeClientException$NotAuthoritativeNorGlueRrFound;-><init>(Lorg/minidns/dnsmessage/DnsMessage;Lorg/minidns/dnsqueryresult/DnsQueryResult;Lorg/minidns/dnsname/DnsName;)V

    throw p1
.end method

.method private resolveIpRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    invoke-direct {p0}, Lorg/minidns/iterative/IterativeDnsClient;->newIpResultSetBuilder()Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;

    move-result-object v0

    .line 290
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->ipVersionSetting:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    iget-boolean v1, v1, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->v4:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 292
    new-instance v1, Lorg/minidns/dnsmessage/Question;

    sget-object v3, Lorg/minidns/record/Record$TYPE;->A:Lorg/minidns/record/Record$TYPE;

    invoke-direct {v1, p2, v3}, Lorg/minidns/dnsmessage/Question;-><init>(Lorg/minidns/dnsname/DnsName;Lorg/minidns/record/Record$TYPE;)V

    .line 293
    invoke-virtual {p0, v1}, Lorg/minidns/iterative/IterativeDnsClient;->getQueryFor(Lorg/minidns/dnsmessage/Question;)Lorg/minidns/dnsmessage/DnsMessage;

    move-result-object v3

    .line 294
    invoke-direct {p0, p1, v3}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 296
    iget-object v3, v3, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    if-eqz v3, :cond_3

    .line 298
    iget-object v3, v3, Lorg/minidns/dnsmessage/DnsMessage;->answerSection:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/minidns/record/Record;

    .line 299
    invoke-virtual {v4, v1}, Lorg/minidns/record/Record;->isAnswer(Lorg/minidns/dnsmessage/Question;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 300
    iget-object v5, p2, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    iget-object v4, v4, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast v4, Lorg/minidns/record/A;

    invoke-static {v5, v4}, Lorg/minidns/iterative/IterativeDnsClient;->inetAddressFromRecord(Ljava/lang/String;Lorg/minidns/record/A;)Ljava/net/InetAddress;

    move-result-object v4

    .line 301
    invoke-static {v0}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;->access$000(Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 302
    :cond_2
    iget-object v5, v4, Lorg/minidns/record/Record;->type:Lorg/minidns/record/Record$TYPE;

    sget-object v6, Lorg/minidns/record/Record$TYPE;->CNAME:Lorg/minidns/record/Record$TYPE;

    if-ne v5, v6, :cond_1

    iget-object v5, v4, Lorg/minidns/record/Record;->name:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v5, p2}, Lorg/minidns/dnsname/DnsName;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 303
    iget-object p2, v4, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast p2, Lorg/minidns/record/RRWithTarget;

    iget-object p2, p2, Lorg/minidns/record/RRWithTarget;->target:Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, p1, p2}, Lorg/minidns/iterative/IterativeDnsClient;->resolveIpRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;

    move-result-object p1

    return-object p1

    .line 309
    :cond_3
    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->ipVersionSetting:Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    iget-boolean v1, v1, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->v6:Z

    if-eqz v1, :cond_7

    .line 311
    new-instance v1, Lorg/minidns/dnsmessage/Question;

    sget-object v3, Lorg/minidns/record/Record$TYPE;->AAAA:Lorg/minidns/record/Record$TYPE;

    invoke-direct {v1, p2, v3}, Lorg/minidns/dnsmessage/Question;-><init>(Lorg/minidns/dnsname/DnsName;Lorg/minidns/record/Record$TYPE;)V

    .line 312
    invoke-virtual {p0, v1}, Lorg/minidns/iterative/IterativeDnsClient;->getQueryFor(Lorg/minidns/dnsmessage/Question;)Lorg/minidns/dnsmessage/DnsMessage;

    move-result-object v3

    .line 313
    invoke-direct {p0, p1, v3}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 315
    iget-object v2, v3, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    :cond_4
    if-eqz v2, :cond_7

    .line 317
    iget-object v2, v2, Lorg/minidns/dnsmessage/DnsMessage;->answerSection:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/minidns/record/Record;

    .line 318
    invoke-virtual {v3, v1}, Lorg/minidns/record/Record;->isAnswer(Lorg/minidns/dnsmessage/Question;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 319
    iget-object v4, p2, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    iget-object v3, v3, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast v3, Lorg/minidns/record/AAAA;

    invoke-static {v4, v3}, Lorg/minidns/iterative/IterativeDnsClient;->inetAddressFromRecord(Ljava/lang/String;Lorg/minidns/record/AAAA;)Ljava/net/InetAddress;

    move-result-object v3

    .line 320
    invoke-static {v0}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;->access$100(Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 321
    :cond_6
    iget-object v4, v3, Lorg/minidns/record/Record;->type:Lorg/minidns/record/Record$TYPE;

    sget-object v5, Lorg/minidns/record/Record$TYPE;->CNAME:Lorg/minidns/record/Record$TYPE;

    if-ne v4, v5, :cond_5

    iget-object v4, v3, Lorg/minidns/record/Record;->name:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v4, p2}, Lorg/minidns/dnsname/DnsName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 322
    iget-object p2, v3, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast p2, Lorg/minidns/record/RRWithTarget;

    iget-object p2, p2, Lorg/minidns/record/RRWithTarget;->target:Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, p1, p2}, Lorg/minidns/iterative/IterativeDnsClient;->resolveIpRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;

    move-result-object p1

    return-object p1

    .line 328
    :cond_7
    invoke-virtual {v0}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;->build()Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;

    move-result-object p1

    return-object p1
.end method

.method private searchAdditional(Lorg/minidns/dnsmessage/DnsMessage;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;
    .locals 4

    .line 333
    invoke-direct {p0}, Lorg/minidns/iterative/IterativeDnsClient;->newIpResultSetBuilder()Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;

    move-result-object v0

    .line 334
    iget-object p1, p1, Lorg/minidns/dnsmessage/DnsMessage;->additionalSection:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/minidns/record/Record;

    .line 335
    iget-object v2, v1, Lorg/minidns/record/Record;->name:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v2, p2}, Lorg/minidns/dnsname/DnsName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 338
    :cond_0
    sget-object v2, Lorg/minidns/iterative/IterativeDnsClient$1;->$SwitchMap$org$minidns$record$Record$TYPE:[I

    iget-object v3, v1, Lorg/minidns/record/Record;->type:Lorg/minidns/record/Record$TYPE;

    invoke-virtual {v3}, Lorg/minidns/record/Record$TYPE;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 343
    :cond_1
    invoke-static {v0}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;->access$100(Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p2, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    iget-object v1, v1, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast v1, Lorg/minidns/record/AAAA;

    invoke-static {v3, v1}, Lorg/minidns/iterative/IterativeDnsClient;->inetAddressFromRecord(Ljava/lang/String;Lorg/minidns/record/AAAA;)Ljava/net/InetAddress;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 340
    :cond_2
    invoke-static {v0}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;->access$000(Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p2, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    iget-object v1, v1, Lorg/minidns/record/Record;->payloadData:Lorg/minidns/record/Data;

    check-cast v1, Lorg/minidns/record/A;

    invoke-static {v3, v1}, Lorg/minidns/iterative/IterativeDnsClient;->inetAddressFromRecord(Ljava/lang/String;Lorg/minidns/record/A;)Ljava/net/InetAddress;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 349
    :cond_3
    invoke-virtual {v0}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;->build()Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected isResponseCacheable(Lorg/minidns/dnsmessage/Question;Lorg/minidns/dnsqueryresult/DnsQueryResult;)Z
    .locals 0

    .line 411
    iget-object p1, p2, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    iget-boolean p1, p1, Lorg/minidns/dnsmessage/DnsMessage;->authoritativeAnswer:Z

    return p1
.end method

.method protected newQuestion(Lorg/minidns/dnsmessage/DnsMessage$Builder;)Lorg/minidns/dnsmessage/DnsMessage$Builder;
    .locals 2

    const/4 v0, 0x0

    .line 416
    invoke-virtual {p1, v0}, Lorg/minidns/dnsmessage/DnsMessage$Builder;->setRecursionDesired(Z)Lorg/minidns/dnsmessage/DnsMessage$Builder;

    .line 417
    invoke-virtual {p1}, Lorg/minidns/dnsmessage/DnsMessage$Builder;->getEdnsBuilder()Lorg/minidns/edns/Edns$Builder;

    move-result-object v0

    iget-object v1, p0, Lorg/minidns/iterative/IterativeDnsClient;->dataSource:Lorg/minidns/source/DnsDataSource;

    invoke-interface {v1}, Lorg/minidns/source/DnsDataSource;->getUdpPayloadSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/minidns/edns/Edns$Builder;->setUdpPayloadSize(I)Lorg/minidns/edns/Edns$Builder;

    return-object p1
.end method

.method protected query(Lorg/minidns/dnsmessage/DnsMessage$Builder;)Lorg/minidns/dnsqueryresult/DnsQueryResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, Lorg/minidns/dnsmessage/DnsMessage$Builder;->build()Lorg/minidns/dnsmessage/DnsMessage;

    move-result-object p1

    .line 80
    new-instance v0, Lorg/minidns/iterative/ResolutionState;

    invoke-direct {v0, p0}, Lorg/minidns/iterative/ResolutionState;-><init>(Lorg/minidns/iterative/IterativeDnsClient;)V

    .line 81
    invoke-direct {p0, v0, p1}, Lorg/minidns/iterative/IterativeDnsClient;->queryRecursive(Lorg/minidns/iterative/ResolutionState;Lorg/minidns/dnsmessage/DnsMessage;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p1

    return-object p1
.end method
