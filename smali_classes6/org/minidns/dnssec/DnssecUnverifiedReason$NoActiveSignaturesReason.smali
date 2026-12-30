.class public Lorg/minidns/dnssec/DnssecUnverifiedReason$NoActiveSignaturesReason;
.super Lorg/minidns/dnssec/DnssecUnverifiedReason;
.source "DnssecUnverifiedReason.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/minidns/dnssec/DnssecUnverifiedReason;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NoActiveSignaturesReason"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final outdatedRrSigs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/minidns/record/RRSIG;",
            ">;"
        }
    .end annotation
.end field

.field private final question:Lorg/minidns/dnsmessage/Question;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 141
    const-class v0, Lorg/minidns/dnssec/DnssecUnverifiedReason;

    return-void
.end method

.method public constructor <init>(Lorg/minidns/dnsmessage/Question;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/minidns/dnsmessage/Question;",
            "Ljava/util/List<",
            "Lorg/minidns/record/RRSIG;",
            ">;)V"
        }
    .end annotation

    .line 145
    invoke-direct {p0}, Lorg/minidns/dnssec/DnssecUnverifiedReason;-><init>()V

    .line 146
    iput-object p1, p0, Lorg/minidns/dnssec/DnssecUnverifiedReason$NoActiveSignaturesReason;->question:Lorg/minidns/dnsmessage/Question;

    .line 148
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/dnssec/DnssecUnverifiedReason$NoActiveSignaturesReason;->outdatedRrSigs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getOutdatedRrSigs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/minidns/record/RRSIG;",
            ">;"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/minidns/dnssec/DnssecUnverifiedReason$NoActiveSignaturesReason;->outdatedRrSigs:Ljava/util/List;

    return-object v0
.end method

.method public getReasonString()Ljava/lang/String;
    .locals 2

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No currently active signatures were attached to answer on question for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/minidns/dnssec/DnssecUnverifiedReason$NoActiveSignaturesReason;->question:Lorg/minidns/dnsmessage/Question;

    iget-object v1, v1, Lorg/minidns/dnsmessage/Question;->type:Lorg/minidns/record/Record$TYPE;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/minidns/dnssec/DnssecUnverifiedReason$NoActiveSignaturesReason;->question:Lorg/minidns/dnsmessage/Question;

    iget-object v1, v1, Lorg/minidns/dnsmessage/Question;->name:Lorg/minidns/dnsname/DnsName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
