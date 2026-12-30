.class public final enum Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;
.super Ljava/lang/Enum;
.source "DnsQueryResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/minidns/dnsqueryresult/DnsQueryResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "QueryMethod"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum asyncTcp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum asyncUdp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum cachedDirect:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum cachedSynthesized:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum tcp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum testWorld:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

.field public static final enum udp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 19
    new-instance v0, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v1, "udp"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->udp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 20
    new-instance v1, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v2, "tcp"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->tcp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 21
    new-instance v2, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v3, "asyncUdp"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->asyncUdp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 22
    new-instance v3, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v4, "asyncTcp"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->asyncTcp:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 23
    new-instance v4, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v5, "cachedDirect"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->cachedDirect:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 24
    new-instance v5, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v6, "cachedSynthesized"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->cachedSynthesized:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 25
    new-instance v6, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    const-string v7, "testWorld"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->testWorld:Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    .line 18
    filled-new-array/range {v0 .. v6}, [Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    move-result-object v0

    sput-object v0, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->$VALUES:[Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;
    .locals 1

    .line 18
    const-class v0, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    return-object p0
.end method

.method public static values()[Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;
    .locals 1

    .line 18
    sget-object v0, Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->$VALUES:[Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    invoke-virtual {v0}, [Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/minidns/dnsqueryresult/DnsQueryResult$QueryMethod;

    return-object v0
.end method
