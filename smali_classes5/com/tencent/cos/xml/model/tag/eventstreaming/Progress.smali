.class public Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;
.super Ljava/lang/Object;
.source "Progress.java"


# instance fields
.field private bytesProcessed:Ljava/lang/Long;

.field private bytesReturned:Ljava/lang/Long;

.field private bytesScanned:Ljava/lang/Long;


# direct methods
.method public constructor <init>(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesScanned:Ljava/lang/Long;

    .line 34
    iput-object p2, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesReturned:Ljava/lang/Long;

    .line 35
    iput-object p3, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesProcessed:Ljava/lang/Long;

    return-void
.end method


# virtual methods
.method public getBytesProcessed()Ljava/lang/Long;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesProcessed:Ljava/lang/Long;

    return-object v0
.end method

.method public getBytesReturned()Ljava/lang/Long;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesReturned:Ljava/lang/Long;

    return-object v0
.end method

.method public getBytesScanned()Ljava/lang/Long;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesScanned:Ljava/lang/Long;

    return-object v0
.end method

.method public setBytesProcessed(Ljava/lang/Long;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesProcessed:Ljava/lang/Long;

    return-void
.end method

.method public setBytesReturned(Ljava/lang/Long;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesReturned:Ljava/lang/Long;

    return-void
.end method

.method public setBytesScanned(Ljava/lang/Long;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->bytesScanned:Ljava/lang/Long;

    return-void
.end method

.method public withBytesProcessed(Ljava/lang/Long;)Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;
    .locals 0

    .line 100
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->setBytesProcessed(Ljava/lang/Long;)V

    return-object p0
.end method

.method public withBytesReturned(Ljava/lang/Long;)Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;
    .locals 0

    .line 78
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->setBytesReturned(Ljava/lang/Long;)V

    return-object p0
.end method

.method public withBytesScanned(Ljava/lang/Long;)Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;
    .locals 0

    .line 56
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Progress;->setBytesScanned(Ljava/lang/Long;)V

    return-object p0
.end method
