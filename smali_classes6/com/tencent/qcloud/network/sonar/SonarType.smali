.class public final enum Lcom/tencent/qcloud/network/sonar/SonarType;
.super Ljava/lang/Enum;
.source "SonarType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tencent/qcloud/network/sonar/SonarType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tencent/qcloud/network/sonar/SonarType;

.field public static final enum DNS:Lcom/tencent/qcloud/network/sonar/SonarType;

.field public static final enum HTTP:Lcom/tencent/qcloud/network/sonar/SonarType;

.field public static final enum PING:Lcom/tencent/qcloud/network/sonar/SonarType;

.field public static final enum TRACEROUTE:Lcom/tencent/qcloud/network/sonar/SonarType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 9
    new-instance v0, Lcom/tencent/qcloud/network/sonar/SonarType;

    const-string v1, "DNS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tencent/qcloud/network/sonar/SonarType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->DNS:Lcom/tencent/qcloud/network/sonar/SonarType;

    .line 10
    new-instance v1, Lcom/tencent/qcloud/network/sonar/SonarType;

    const-string v2, "PING"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tencent/qcloud/network/sonar/SonarType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    .line 11
    new-instance v2, Lcom/tencent/qcloud/network/sonar/SonarType;

    const-string v3, "TRACEROUTE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tencent/qcloud/network/sonar/SonarType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tencent/qcloud/network/sonar/SonarType;->TRACEROUTE:Lcom/tencent/qcloud/network/sonar/SonarType;

    .line 12
    new-instance v3, Lcom/tencent/qcloud/network/sonar/SonarType;

    const-string v4, "HTTP"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/tencent/qcloud/network/sonar/SonarType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/tencent/qcloud/network/sonar/SonarType;->HTTP:Lcom/tencent/qcloud/network/sonar/SonarType;

    .line 8
    filled-new-array {v0, v1, v2, v3}, [Lcom/tencent/qcloud/network/sonar/SonarType;

    move-result-object v0

    sput-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->$VALUES:[Lcom/tencent/qcloud/network/sonar/SonarType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/SonarType;
    .locals 1

    .line 8
    const-class v0, Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tencent/qcloud/network/sonar/SonarType;

    return-object p0
.end method

.method public static values()[Lcom/tencent/qcloud/network/sonar/SonarType;
    .locals 1

    .line 8
    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->$VALUES:[Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-virtual {v0}, [Lcom/tencent/qcloud/network/sonar/SonarType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tencent/qcloud/network/sonar/SonarType;

    return-object v0
.end method
