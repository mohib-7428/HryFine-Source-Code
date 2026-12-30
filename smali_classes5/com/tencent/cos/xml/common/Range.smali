.class public Lcom/tencent/cos/xml/common/Range;
.super Ljava/lang/Object;
.source "Range.java"


# instance fields
.field private end:J

.field private start:J


# direct methods
.method public constructor <init>(J)V
    .locals 2

    const-wide/16 v0, -0x1

    .line 43
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/tencent/cos/xml/common/Range;-><init>(JJ)V

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-wide p1, p0, Lcom/tencent/cos/xml/common/Range;->start:J

    .line 39
    iput-wide p3, p0, Lcom/tencent/cos/xml/common/Range;->end:J

    return-void
.end method


# virtual methods
.method public getEnd()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/tencent/cos/xml/common/Range;->end:J

    return-wide v0
.end method

.method public getRange()Ljava/lang/String;
    .locals 5

    .line 55
    iget-wide v0, p0, Lcom/tencent/cos/xml/common/Range;->start:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, p0, Lcom/tencent/cos/xml/common/Range;->end:J

    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-nez v3, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    :goto_0
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "bytes=%s-%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStart()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/tencent/cos/xml/common/Range;->start:J

    return-wide v0
.end method
