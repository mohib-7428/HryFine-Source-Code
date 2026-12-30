.class public Lcom/tencent/qcloud/network/sonar/dns/DnsSonar;
.super Ljava/lang/Object;
.source "DnsSonar.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/Sonar;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/network/sonar/Sonar<",
        "Lcom/tencent/qcloud/network/sonar/dns/DnsResult;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 10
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

    .line 26
    const-string v0, ","

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->isNetworkAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 27
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->DNS:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Network is not available"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object p1

    .line 30
    :cond_0
    new-instance v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;

    invoke-direct {v1}, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;-><init>()V

    .line 32
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 33
    sget-object v4, Lorg/minidns/hla/DnssecResolverApi;->INSTANCE:Lorg/minidns/hla/DnssecResolverApi;

    invoke-virtual {v4}, Lorg/minidns/hla/DnssecResolverApi;->getDnssecClient()Lorg/minidns/dnssec/DnssecClient;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/minidns/dnssec/DnssecClient;->setUseHardcodedDnsServers(Z)V

    .line 34
    new-instance v4, Lorg/minidns/dnsmessage/Question;

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getHost()Ljava/lang/String;

    move-result-object p1

    sget-object v5, Lorg/minidns/record/Record$TYPE;->A:Lorg/minidns/record/Record$TYPE;

    invoke-direct {v4, p1, v5}, Lorg/minidns/dnsmessage/Question;-><init>(Ljava/lang/CharSequence;Lorg/minidns/record/Record$TYPE;)V

    .line 35
    sget-object p1, Lorg/minidns/hla/DnssecResolverApi;->INSTANCE:Lorg/minidns/hla/DnssecResolverApi;

    invoke-virtual {p1, v4}, Lorg/minidns/hla/DnssecResolverApi;->resolve(Lorg/minidns/dnsmessage/Question;)Lorg/minidns/hla/ResolverResult;

    move-result-object p1

    .line 36
    invoke-virtual {p1}, Lorg/minidns/hla/ResolverResult;->getRawAnswer()Lorg/minidns/dnsmessage/DnsMessage;

    move-result-object v4

    iget-object v4, v4, Lorg/minidns/dnsmessage/DnsMessage;->answerSection:Ljava/util/List;

    .line 37
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 38
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 39
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/minidns/record/Record;

    .line 40
    iget-object v8, v7, Lorg/minidns/record/Record;->type:Lorg/minidns/record/Record$TYPE;

    sget-object v9, Lorg/minidns/record/Record$TYPE;->A:Lorg/minidns/record/Record$TYPE;

    if-ne v8, v9, :cond_2

    .line 41
    invoke-virtual {v7}, Lorg/minidns/record/Record;->getPayload()Lorg/minidns/record/Data;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 42
    :cond_2
    iget-object v8, v7, Lorg/minidns/record/Record;->type:Lorg/minidns/record/Record$TYPE;

    sget-object v9, Lorg/minidns/record/Record$TYPE;->CNAME:Lorg/minidns/record/Record$TYPE;

    if-ne v8, v9, :cond_1

    .line 43
    invoke-virtual {v7}, Lorg/minidns/record/Record;->getPayload()Lorg/minidns/record/Data;

    move-result-object v7

    check-cast v7, Lorg/minidns/record/CNAME;

    iget-object v7, v7, Lorg/minidns/record/CNAME;->target:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v7}, Lorg/minidns/dnsname/DnsName;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 46
    :cond_3
    invoke-static {v0, v5}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->a:Ljava/lang/String;

    .line 47
    invoke-static {v0, v6}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->cname:Ljava/lang/String;

    .line 48
    invoke-virtual {p1}, Lorg/minidns/hla/ResolverResult;->getDnsQueryResult()Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object p1

    iget-object p1, p1, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    invoke-virtual {p1}, Lorg/minidns/dnsmessage/DnsMessage;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->response:Ljava/lang/String;

    .line 50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 51
    invoke-static {}, Lcom/tencent/qcloud/network/sonar/dns/Dns;->getLocalHost()Ljava/util/List;

    move-result-object p1

    iput-object p1, v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->localHosts:Ljava/util/List;

    sub-long/2addr v6, v2

    .line 52
    iput-wide v6, v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->lookupTime:J

    .line 53
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 54
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v1, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->ip:Ljava/lang/String;

    .line 56
    :cond_4
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->DNS:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 58
    sget-boolean v0, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v0, :cond_5

    .line 59
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 61
    :cond_5
    new-instance v0, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->DNS:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-direct {v0, v1, p1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object v0
.end method

.method public stop()V
    .locals 0

    return-void
.end method
