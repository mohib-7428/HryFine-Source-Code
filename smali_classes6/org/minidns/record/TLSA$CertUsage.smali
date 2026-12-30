.class public final enum Lorg/minidns/record/TLSA$CertUsage;
.super Ljava/lang/Enum;
.source "TLSA.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/minidns/record/TLSA;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CertUsage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/minidns/record/TLSA$CertUsage;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/minidns/record/TLSA$CertUsage;

.field public static final enum caConstraint:Lorg/minidns/record/TLSA$CertUsage;

.field public static final enum domainIssuedCertificate:Lorg/minidns/record/TLSA$CertUsage;

.field public static final enum serviceCertificateConstraint:Lorg/minidns/record/TLSA$CertUsage;

.field public static final enum trustAnchorAssertion:Lorg/minidns/record/TLSA$CertUsage;


# instance fields
.field public final byteValue:B


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 41
    new-instance v0, Lorg/minidns/record/TLSA$CertUsage;

    const-string v1, "caConstraint"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/minidns/record/TLSA$CertUsage;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lorg/minidns/record/TLSA$CertUsage;->caConstraint:Lorg/minidns/record/TLSA$CertUsage;

    .line 53
    new-instance v1, Lorg/minidns/record/TLSA$CertUsage;

    const-string v2, "serviceCertificateConstraint"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lorg/minidns/record/TLSA$CertUsage;-><init>(Ljava/lang/String;IB)V

    sput-object v1, Lorg/minidns/record/TLSA$CertUsage;->serviceCertificateConstraint:Lorg/minidns/record/TLSA$CertUsage;

    .line 63
    new-instance v2, Lorg/minidns/record/TLSA$CertUsage;

    const-string v3, "trustAnchorAssertion"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lorg/minidns/record/TLSA$CertUsage;-><init>(Ljava/lang/String;IB)V

    sput-object v2, Lorg/minidns/record/TLSA$CertUsage;->trustAnchorAssertion:Lorg/minidns/record/TLSA$CertUsage;

    .line 74
    new-instance v3, Lorg/minidns/record/TLSA$CertUsage;

    const-string v4, "domainIssuedCertificate"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v5}, Lorg/minidns/record/TLSA$CertUsage;-><init>(Ljava/lang/String;IB)V

    sput-object v3, Lorg/minidns/record/TLSA$CertUsage;->domainIssuedCertificate:Lorg/minidns/record/TLSA$CertUsage;

    .line 31
    filled-new-array {v0, v1, v2, v3}, [Lorg/minidns/record/TLSA$CertUsage;

    move-result-object v0

    sput-object v0, Lorg/minidns/record/TLSA$CertUsage;->$VALUES:[Lorg/minidns/record/TLSA$CertUsage;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IB)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)V"
        }
    .end annotation

    .line 79
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 80
    iput-byte p3, p0, Lorg/minidns/record/TLSA$CertUsage;->byteValue:B

    .line 81
    invoke-static {}, Lorg/minidns/record/TLSA;->access$000()Ljava/util/Map;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p2

    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/minidns/record/TLSA$CertUsage;
    .locals 1

    .line 31
    const-class v0, Lorg/minidns/record/TLSA$CertUsage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/minidns/record/TLSA$CertUsage;

    return-object p0
.end method

.method public static values()[Lorg/minidns/record/TLSA$CertUsage;
    .locals 1

    .line 31
    sget-object v0, Lorg/minidns/record/TLSA$CertUsage;->$VALUES:[Lorg/minidns/record/TLSA$CertUsage;

    invoke-virtual {v0}, [Lorg/minidns/record/TLSA$CertUsage;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/minidns/record/TLSA$CertUsage;

    return-object v0
.end method
