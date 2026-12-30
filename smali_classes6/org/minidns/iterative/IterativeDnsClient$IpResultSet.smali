.class final Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;
.super Ljava/lang/Object;
.source "IterativeDnsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/minidns/iterative/IterativeDnsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IpResultSet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/minidns/iterative/IterativeDnsClient$IpResultSet$Builder;
    }
.end annotation


# instance fields
.field final addresses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/Random;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;",
            "Ljava/util/Random;",
            ")V"
        }
    .end annotation

    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 431
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient$1;->$SwitchMap$org$minidns$AbstractDnsClient$IpVersionSetting:[I

    invoke-static {}, Lorg/minidns/iterative/IterativeDnsClient;->access$300()Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    move-result-object v1

    invoke-virtual {v1}, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    .line 441
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v0, v3

    goto :goto_0

    .line 436
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    .line 433
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    if-nez v0, :cond_2

    .line 448
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;->addresses:Ljava/util/List;

    goto :goto_2

    .line 451
    :cond_2
    invoke-static {}, Lorg/minidns/iterative/IterativeDnsClient;->access$400()Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    move-result-object v3

    iget-boolean v3, v3, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->v4:Z

    if-eqz v3, :cond_3

    .line 452
    invoke-static {p1, p3}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    .line 454
    :cond_3
    invoke-static {}, Lorg/minidns/iterative/IterativeDnsClient;->access$500()Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    move-result-object v3

    iget-boolean v3, v3, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->v6:Z

    if-eqz v3, :cond_4

    .line 455
    invoke-static {p2, p3}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    .line 458
    :cond_4
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 461
    sget-object v0, Lorg/minidns/iterative/IterativeDnsClient$1;->$SwitchMap$org$minidns$AbstractDnsClient$IpVersionSetting:[I

    invoke-static {}, Lorg/minidns/iterative/IterativeDnsClient;->access$600()Lorg/minidns/AbstractDnsClient$IpVersionSetting;

    move-result-object v3

    invoke-virtual {v3}, Lorg/minidns/AbstractDnsClient$IpVersionSetting;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_8

    if-eq v0, v1, :cond_7

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    const/4 v1, 0x4

    if-eq v0, v1, :cond_5

    goto :goto_1

    .line 473
    :cond_5
    invoke-interface {p3, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 474
    invoke-interface {p3, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 469
    :cond_6
    invoke-interface {p3, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 470
    invoke-interface {p3, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 466
    :cond_7
    invoke-interface {p3, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 463
    :cond_8
    invoke-interface {p3, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 478
    :goto_1
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;->addresses:Ljava/util/List;

    :goto_2
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/Random;Lorg/minidns/iterative/IterativeDnsClient$1;)V
    .locals 0

    .line 425
    invoke-direct {p0, p1, p2, p3}, Lorg/minidns/iterative/IterativeDnsClient$IpResultSet;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Random;)V

    return-void
.end method
