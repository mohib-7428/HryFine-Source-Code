.class public final enum Lorg/minidns/hla/srv/SrvService;
.super Ljava/lang/Enum;
.source "SrvService.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/minidns/hla/srv/SrvService;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/minidns/hla/srv/SrvService;

.field public static final enum xmpp_client:Lorg/minidns/hla/srv/SrvService;

.field public static final enum xmpp_server:Lorg/minidns/hla/srv/SrvService;

.field public static final enum xmpps_client:Lorg/minidns/hla/srv/SrvService;

.field public static final enum xmpps_server:Lorg/minidns/hla/srv/SrvService;


# instance fields
.field public final dnsLabel:Lorg/minidns/dnslabel/DnsLabel;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 18
    new-instance v0, Lorg/minidns/hla/srv/SrvService;

    const-string v1, "xmpp_client"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/minidns/hla/srv/SrvService;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/minidns/hla/srv/SrvService;->xmpp_client:Lorg/minidns/hla/srv/SrvService;

    .line 19
    new-instance v1, Lorg/minidns/hla/srv/SrvService;

    const-string v2, "xmpp_server"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/minidns/hla/srv/SrvService;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/minidns/hla/srv/SrvService;->xmpp_server:Lorg/minidns/hla/srv/SrvService;

    .line 26
    new-instance v2, Lorg/minidns/hla/srv/SrvService;

    const-string v3, "xmpps_client"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lorg/minidns/hla/srv/SrvService;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/minidns/hla/srv/SrvService;->xmpps_client:Lorg/minidns/hla/srv/SrvService;

    .line 33
    new-instance v3, Lorg/minidns/hla/srv/SrvService;

    const-string v4, "xmpps_server"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lorg/minidns/hla/srv/SrvService;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/minidns/hla/srv/SrvService;->xmpps_server:Lorg/minidns/hla/srv/SrvService;

    .line 15
    filled-new-array {v0, v1, v2, v3}, [Lorg/minidns/hla/srv/SrvService;

    move-result-object v0

    sput-object v0, Lorg/minidns/hla/srv/SrvService;->$VALUES:[Lorg/minidns/hla/srv/SrvService;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 40
    invoke-virtual {p0}, Lorg/minidns/hla/srv/SrvService;->name()Ljava/lang/String;

    move-result-object p1

    const-string p2, "-"

    const-string v0, "_"

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 41
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/minidns/dnslabel/DnsLabel;->from(Ljava/lang/String;)Lorg/minidns/dnslabel/DnsLabel;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/hla/srv/SrvService;->dnsLabel:Lorg/minidns/dnslabel/DnsLabel;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/minidns/hla/srv/SrvService;
    .locals 1

    .line 15
    const-class v0, Lorg/minidns/hla/srv/SrvService;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/minidns/hla/srv/SrvService;

    return-object p0
.end method

.method public static values()[Lorg/minidns/hla/srv/SrvService;
    .locals 1

    .line 15
    sget-object v0, Lorg/minidns/hla/srv/SrvService;->$VALUES:[Lorg/minidns/hla/srv/SrvService;

    invoke-virtual {v0}, [Lorg/minidns/hla/srv/SrvService;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/minidns/hla/srv/SrvService;

    return-object v0
.end method
