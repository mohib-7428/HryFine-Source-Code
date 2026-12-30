.class public Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;
.super Ljava/lang/Object;
.source "TracerouteSonar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# instance fields
.field private countPerRoute:I

.field private maxHop:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    .line 96
    iput v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->maxHop:I

    const/4 v0, 0x3

    .line 97
    iput v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->countPerRoute:I

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;)I
    .locals 0

    .line 91
    iget p0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->maxHop:I

    return p0
.end method

.method static synthetic access$100(Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;)I
    .locals 0

    .line 91
    iget p0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->countPerRoute:I

    return p0
.end method


# virtual methods
.method public getCountPerRoute()I
    .locals 1

    .line 110
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->countPerRoute:I

    return v0
.end method

.method public getMaxHop()I
    .locals 1

    .line 101
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->maxHop:I

    return v0
.end method

.method public setCountPerRoute(I)Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;
    .locals 1

    const/4 v0, 0x3

    .line 114
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->countPerRoute:I

    return-object p0
.end method

.method public setMaxHop(I)Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;
    .locals 1

    const/16 v0, 0x80

    .line 105
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->maxHop:I

    return-object p0
.end method
