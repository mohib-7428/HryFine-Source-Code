.class final Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;
.super Lcom/tencent/qcloud/network/sonar/command/NetCommandTask;
.source "TracerouteTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tencent/qcloud/network/sonar/command/NetCommandTask<",
        "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;",
        ">;"
    }
.end annotation


# instance fields
.field private final count:I

.field private final hop:I

.field private stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/tencent/qcloud/network/sonar/SonarCallback$Step<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;",
            ">;"
        }
    .end annotation
.end field

.field private final targetIp:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;IILcom/tencent/qcloud/network/sonar/SonarCallback$Step;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Lcom/tencent/qcloud/network/sonar/SonarCallback$Step<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Lcom/tencent/qcloud/network/sonar/command/NetCommandTask;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->targetIp:Ljava/lang/String;

    .line 25
    iput p2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->hop:I

    .line 26
    iput p3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->count:I

    .line 27
    iput-object p4, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    return-void
.end method


# virtual methods
.method protected parseErrorInfo(Ljava/lang/String;)V
    .locals 3

    .line 118
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[hop]:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->hop:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " [error data]:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method protected parseInputInfo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected parseSingleNodeInfoInput(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;
    .locals 4

    .line 81
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[hop]:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->hop:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " [org data]:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    .line 82
    new-instance v0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    iget-object v1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->targetIp:Ljava/lang/String;

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->hop:I

    invoke-direct {v0, v1, v2}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;-><init>(Ljava/lang/String;I)V

    .line 84
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 85
    sget-object p1, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_NETWORK_ERROR:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setStatus(Lcom/tencent/qcloud/network/sonar/command/CommandStatus;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    .line 86
    invoke-virtual {v0, v2}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setDelay(F)V

    return-object v0

    .line 90
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->matcherRouteNode(Ljava/lang/String;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 92
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 93
    invoke-virtual {p0, v1}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->getIpFromMatcher(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setRouteIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    .line 94
    sget-object p1, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setStatus(Lcom/tencent/qcloud/network/sonar/command/CommandStatus;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->matcherIp(Ljava/lang/String;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 97
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 98
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setRouteIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    .line 99
    sget-object v1, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-virtual {v0, v1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setStatus(Lcom/tencent/qcloud/network/sonar/command/CommandStatus;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    .line 100
    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->matcherTime(Ljava/lang/String;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->getPingDelayFromMatcher(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object p1

    .line 101
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setDelay(F)V

    goto :goto_0

    .line 103
    :cond_2
    sget-object p1, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_FAILED:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-virtual {v0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setStatus(Lcom/tencent/qcloud/network/sonar/command/CommandStatus;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    .line 104
    invoke-virtual {v0, v2}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setDelay(F)V

    :goto_0
    return-object v0
.end method

.method protected run()Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;
    .locals 12

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->isRunning:Z

    .line 34
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->hop:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->targetIp:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ping -c 1 -W 1 -t %d %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->command:Ljava/lang/String;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 39
    :goto_0
    iget-boolean v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->isRunning:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->count:I

    if-ge v1, v2, :cond_2

    .line 41
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 42
    iget-object v4, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->command:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->execCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v2

    long-to-int v2, v5

    .line 52
    sget v3, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->COMMAND_ELAPSED_TIME:F

    :goto_1
    int-to-float v5, v2

    sub-float/2addr v5, v3

    float-to-double v6, v5

    int-to-double v8, v2

    const-wide v10, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v8, v10

    cmpg-double v6, v6, v8

    if-gez v6, :cond_0

    .line 53
    sget v6, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->COMMAND_ELAPSED_TIME:F

    const v7, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, v7

    cmpl-float v6, v3, v6

    if-lez v6, :cond_0

    float-to-double v5, v3

    const-wide v7, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v5, v7

    double-to-float v3, v5

    goto :goto_1

    .line 56
    :cond_0
    iget-object v6, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->TAG:Ljava/lang/String;

    const-string v7, "[traceroute delay]:%d [COMMAND_ELAPSED_TIME]:%f [tmpElapsed]%f"

    .line 57
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v8, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->COMMAND_ELAPSED_TIME:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v2, v8, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 56
    invoke-static {v7, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    float-to-int v2, v5

    .line 60
    invoke-virtual {p0, v4}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->parseSingleNodeInfoInput(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    move-result-object v3

    .line 61
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->isFinalRoute()Z

    move-result v4

    if-nez v4, :cond_1

    .line 62
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->getStatus()Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    move-result-object v4

    sget-object v5, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    if-ne v4, v5, :cond_1

    int-to-float v2, v2

    .line 63
    invoke-virtual {v3, v2}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setDelay(F)V

    .line 65
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 70
    throw v0

    :catch_0
    move-exception v2

    goto :goto_2

    :catch_1
    move-exception v2

    .line 67
    :goto_2
    iget-object v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->TAG:Ljava/lang/String;

    const-string v4, "traceroute[%d]: %s occur error: %s"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->command:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v5, v6, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 73
    :cond_2
    new-instance v1, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->targetIp:Ljava/lang/String;

    iget v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->hop:I

    invoke-direct {v1, v2, v3, v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;-><init>(Ljava/lang/String;ILjava/util/List;)V

    iput-object v1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->resultData:Ljava/lang/Object;

    .line 74
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v0, :cond_3

    .line 75
    iget-object v1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->resultData:Ljava/lang/Object;

    check-cast v1, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    invoke-interface {v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    .line 77
    :cond_3
    iget-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->isRunning:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->resultData:Ljava/lang/Object;

    check-cast v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    return-object v0
.end method

.method protected bridge synthetic run()Ljava/lang/Object;
    .locals 1

    .line 16
    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->run()Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    move-result-object v0

    return-object v0
.end method

.method protected stop()V
    .locals 1

    const/4 v0, 0x0

    .line 125
    iput-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteTask;->isRunning:Z

    return-void
.end method
