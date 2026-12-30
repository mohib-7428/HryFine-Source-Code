.class public Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;
.super Ljava/lang/Object;
.source "CosTrackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/CosTrackService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SonarHostsRandomQueue"
.end annotation


# instance fields
.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/CosTrackService$SonarHost;",
            ">;"
        }
    .end annotation
.end field

.field private final maxSize:I

.field private final random:Ljava/util/Random;

.field private sonarHostsAddTimestamp:J


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 852
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 853
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    .line 854
    iput p1, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->maxSize:I

    .line 855
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->random:Ljava/util/Random;

    return-void
.end method


# virtual methods
.method public add(Lcom/tencent/cos/xml/CosTrackService$SonarHost;)V
    .locals 2

    .line 859
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->maxSize:I

    if-lt v0, v1, :cond_0

    .line 861
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 863
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 864
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->sonarHostsAddTimestamp:J

    return-void
.end method

.method public get()Lcom/tencent/cos/xml/CosTrackService$SonarHost;
    .locals 2

    .line 872
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 876
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->random:Ljava/util/Random;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 877
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;

    return-object v0
.end method

.method public getSonarHostsAddTimestamp()J
    .locals 2

    .line 868
    iget-wide v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->sonarHostsAddTimestamp:J

    return-wide v0
.end method
