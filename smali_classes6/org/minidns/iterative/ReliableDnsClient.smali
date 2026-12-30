.class public Lorg/minidns/iterative/ReliableDnsClient;
.super Lorg/minidns/AbstractDnsClient;
.source "ReliableDnsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/minidns/iterative/ReliableDnsClient$Mode;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final dnsClient:Lorg/minidns/DnsClient;

.field private mode:Lorg/minidns/iterative/ReliableDnsClient$Mode;

.field private final recursiveDnsClient:Lorg/minidns/iterative/IterativeDnsClient;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 87
    sget-object v0, Lorg/minidns/iterative/ReliableDnsClient;->DEFAULT_CACHE:Lorg/minidns/cache/LruCache;

    invoke-direct {p0, v0}, Lorg/minidns/iterative/ReliableDnsClient;-><init>(Lorg/minidns/DnsCache;)V

    return-void
.end method

.method public constructor <init>(Lorg/minidns/DnsCache;)V
    .locals 1

    .line 57
    invoke-direct {p0, p1}, Lorg/minidns/AbstractDnsClient;-><init>(Lorg/minidns/DnsCache;)V

    .line 54
    sget-object v0, Lorg/minidns/iterative/ReliableDnsClient$Mode;->recursiveWithIterativeFallback:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    iput-object v0, p0, Lorg/minidns/iterative/ReliableDnsClient;->mode:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    .line 58
    new-instance v0, Lorg/minidns/iterative/ReliableDnsClient$1;

    invoke-direct {v0, p0, p1}, Lorg/minidns/iterative/ReliableDnsClient$1;-><init>(Lorg/minidns/iterative/ReliableDnsClient;Lorg/minidns/DnsCache;)V

    iput-object v0, p0, Lorg/minidns/iterative/ReliableDnsClient;->recursiveDnsClient:Lorg/minidns/iterative/IterativeDnsClient;

    .line 71
    new-instance v0, Lorg/minidns/iterative/ReliableDnsClient$2;

    invoke-direct {v0, p0, p1}, Lorg/minidns/iterative/ReliableDnsClient$2;-><init>(Lorg/minidns/iterative/ReliableDnsClient;Lorg/minidns/DnsCache;)V

    iput-object v0, p0, Lorg/minidns/iterative/ReliableDnsClient;->dnsClient:Lorg/minidns/DnsClient;

    return-void
.end method


# virtual methods
.method protected isResponseAcceptable(Lorg/minidns/dnsmessage/DnsMessage;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected isResponseCacheable(Lorg/minidns/dnsmessage/Question;Lorg/minidns/dnsqueryresult/DnsQueryResult;)Z
    .locals 0

    .line 152
    iget-object p1, p2, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    invoke-virtual {p0, p1}, Lorg/minidns/iterative/ReliableDnsClient;->isResponseAcceptable(Lorg/minidns/dnsmessage/DnsMessage;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected newQuestion(Lorg/minidns/dnsmessage/DnsMessage$Builder;)Lorg/minidns/dnsmessage/DnsMessage$Builder;
    .locals 0

    return-object p1
.end method

.method protected query(Lorg/minidns/dnsmessage/DnsMessage$Builder;)Lorg/minidns/dnsqueryresult/DnsQueryResult;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 96
    iget-object v1, p0, Lorg/minidns/iterative/ReliableDnsClient;->mode:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    sget-object v2, Lorg/minidns/iterative/ReliableDnsClient$Mode;->iterativeOnly:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    .line 99
    :try_start_0
    iget-object v1, p0, Lorg/minidns/iterative/ReliableDnsClient;->dnsClient:Lorg/minidns/DnsClient;

    invoke-virtual {v1, p1}, Lorg/minidns/DnsClient;->query(Lorg/minidns/dnsmessage/DnsMessage$Builder;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_1

    .line 101
    :try_start_1
    iget-object v2, v1, Lorg/minidns/dnsqueryresult/DnsQueryResult;->response:Lorg/minidns/dnsmessage/DnsMessage;

    invoke-virtual {p0, v2}, Lorg/minidns/iterative/ReliableDnsClient;->isResponseAcceptable(Lorg/minidns/dnsmessage/DnsMessage;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    move-object v3, v2

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    move-object v1, v3

    .line 107
    :goto_0
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    move-object v6, v3

    move-object v3, v1

    move-object v1, v6

    goto :goto_2

    :cond_2
    move-object v1, v3

    .line 112
    :goto_2
    iget-object v2, p0, Lorg/minidns/iterative/ReliableDnsClient;->mode:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    sget-object v4, Lorg/minidns/iterative/ReliableDnsClient$Mode;->recursiveOnly:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    if-ne v2, v4, :cond_3

    return-object v3

    .line 115
    :cond_3
    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    .line 116
    sget-object v4, Lorg/minidns/iterative/ReliableDnsClient;->LOGGER:Ljava/util/logging/Logger;

    invoke-virtual {v4, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v4, p0, Lorg/minidns/iterative/ReliableDnsClient;->mode:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    sget-object v5, Lorg/minidns/iterative/ReliableDnsClient$Mode;->iterativeOnly:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    if-eq v4, v5, :cond_7

    .line 118
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const-string v5, "Resolution fall back to iterative mode because: "

    if-nez v4, :cond_4

    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_4
    if-nez v3, :cond_5

    .line 121
    const-string v1, "Resolution fall back to iterative mode because:  DnsClient did not return a response"

    goto :goto_3

    :cond_5
    if-eqz v1, :cond_6

    .line 123
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ". Response:\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 127
    :goto_3
    sget-object v4, Lorg/minidns/iterative/ReliableDnsClient;->LOGGER:Ljava/util/logging/Logger;

    invoke-virtual {v4, v2, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    goto :goto_4

    .line 125
    :cond_6
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "This should never been reached"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    .line 131
    :cond_7
    :goto_4
    :try_start_2
    iget-object v1, p0, Lorg/minidns/iterative/ReliableDnsClient;->recursiveDnsClient:Lorg/minidns/iterative/IterativeDnsClient;

    invoke-virtual {v1, p1}, Lorg/minidns/iterative/IterativeDnsClient;->query(Lorg/minidns/dnsmessage/DnsMessage$Builder;)Lorg/minidns/dnsqueryresult/DnsQueryResult;

    move-result-object v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception p1

    .line 134
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    if-nez v3, :cond_8

    .line 139
    invoke-static {v0}, Lorg/minidns/util/MultipleIoException;->throwIfRequired(Ljava/util/List;)V

    :cond_8
    return-object v3
.end method

.method public setDataSource(Lorg/minidns/source/DnsDataSource;)V
    .locals 1

    .line 169
    invoke-super {p0, p1}, Lorg/minidns/AbstractDnsClient;->setDataSource(Lorg/minidns/source/DnsDataSource;)V

    .line 170
    iget-object v0, p0, Lorg/minidns/iterative/ReliableDnsClient;->recursiveDnsClient:Lorg/minidns/iterative/IterativeDnsClient;

    invoke-virtual {v0, p1}, Lorg/minidns/iterative/IterativeDnsClient;->setDataSource(Lorg/minidns/source/DnsDataSource;)V

    .line 171
    iget-object v0, p0, Lorg/minidns/iterative/ReliableDnsClient;->dnsClient:Lorg/minidns/DnsClient;

    invoke-virtual {v0, p1}, Lorg/minidns/DnsClient;->setDataSource(Lorg/minidns/source/DnsDataSource;)V

    return-void
.end method

.method public setMode(Lorg/minidns/iterative/ReliableDnsClient$Mode;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 183
    iput-object p1, p0, Lorg/minidns/iterative/ReliableDnsClient;->mode:Lorg/minidns/iterative/ReliableDnsClient$Mode;

    return-void

    .line 181
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Mode must not be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setUseHardcodedDnsServers(Z)V
    .locals 1

    .line 187
    iget-object v0, p0, Lorg/minidns/iterative/ReliableDnsClient;->dnsClient:Lorg/minidns/DnsClient;

    invoke-virtual {v0, p1}, Lorg/minidns/DnsClient;->setUseHardcodedDnsServers(Z)V

    return-void
.end method
