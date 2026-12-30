.class public Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;
.super Ljava/lang/Object;
.source "TracerouteSonar.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/Sonar;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/network/sonar/Sonar<",
        "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;",
        ">;"
    }
.end annotation


# instance fields
.field protected final TAG:Ljava/lang/String;

.field private final config:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;

.field private isUserStop:Z

.field private stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/tencent/qcloud/network/sonar/SonarCallback$Step<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;",
            ">;"
        }
    .end annotation
.end field

.field private task:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->TAG:Ljava/lang/String;

    .line 24
    new-instance v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;

    invoke-direct {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->config:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->isUserStop:Z

    return-void
.end method


# virtual methods
.method public start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            ")",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 33
    invoke-virtual/range {p1 .. p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->isNetworkAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v2, Lcom/tencent/qcloud/network/sonar/SonarType;->TRACEROUTE:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v3, Ljava/lang/Exception;

    const-string v4, "Network is not available"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v3}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object v1

    .line 37
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 38
    new-instance v1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v2, Lcom/tencent/qcloud/network/sonar/SonarType;->TRACEROUTE:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v3, Ljava/lang/Exception;

    const-string v4, "request ip is null"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v3}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object v1

    .line 41
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 42
    iget-object v3, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "run thread:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getId()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " name:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v3, 0x0

    .line 43
    iput-boolean v3, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->isUserStop:Z

    .line 44
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long v11, v5, v7

    .line 47
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    const/4 v5, 0x1

    move v6, v3

    .line 48
    :goto_0
    iget-object v7, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->config:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;

    invoke-static {v7}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->access$000(Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;)I

    move-result v7

    if-gt v5, v7, :cond_7

    iget-boolean v7, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->isUserStop:Z

    if-nez v7, :cond_7

    .line 49
    new-instance v7, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;

    invoke-virtual/range {p1 .. p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->config:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;

    invoke-static {v9}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;->access$100(Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar$Config;)I

    move-result v9

    iget-object v10, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    invoke-direct {v7, v8, v5, v9, v10}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;-><init>(Ljava/lang/String;IILcom/tencent/qcloud/network/sonar/SonarCallback$Step;)V

    iput-object v7, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->task:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;

    .line 50
    invoke-virtual {v7}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->run()Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    move-result-object v7

    .line 51
    iget-object v8, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->TAG:Ljava/lang/String;

    .line 52
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->getId()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    if-nez v7, :cond_2

    .line 53
    const-string v10, "null"

    goto :goto_1

    :cond_2
    invoke-virtual {v7}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_1
    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    .line 51
    const-string v10, "[thread]:%d, [trace node]:%s"

    invoke-static {v10, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    if-nez v7, :cond_3

    goto :goto_3

    .line 58
    :cond_3
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    invoke-virtual {v7}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->isFinalRoute()Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_4

    .line 62
    :cond_4
    const-string v8, "*"

    invoke-virtual {v7}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->getRouteIp()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    move v6, v3

    :goto_2
    const/16 v7, 0xa

    if-ne v6, v7, :cond_6

    goto :goto_4

    :cond_6
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 73
    :cond_7
    :goto_4
    new-instance v3, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;

    .line 74
    invoke-virtual/range {p1 .. p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v10

    .line 76
    iget-boolean v5, v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->isUserStop:Z

    if-eqz v5, :cond_8

    sget-object v5, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_USER_STOP:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    goto :goto_5

    :cond_8
    sget-object v5, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    :goto_5
    move-object v13, v5

    .line 77
    invoke-virtual/range {p1 .. p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getHost()Ljava/lang/String;

    move-result-object v14

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long v15, v5, v1

    move-object v9, v3

    invoke-direct/range {v9 .. v16}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;-><init>(Ljava/lang/String;JLcom/tencent/qcloud/network/sonar/command/CommandStatus;Ljava/lang/String;J)V

    .line 80
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getTracerouteNodeResults()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 81
    new-instance v1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v2, Lcom/tencent/qcloud/network/sonar/SonarType;->TRACEROUTE:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-direct {v1, v2, v3}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Object;)V

    return-object v1
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->isUserStop:Z

    .line 87
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteSonar;->task:Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->stop()V

    :cond_0
    return-void
.end method
