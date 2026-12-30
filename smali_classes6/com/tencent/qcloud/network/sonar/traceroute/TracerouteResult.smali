.class public Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;
.super Ljava/lang/Object;
.source "TracerouteResult.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/command/JsonSerializable;


# instance fields
.field private host:Ljava/lang/String;

.field private status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field private targetIp:Ljava/lang/String;

.field private timeConsuming:J

.field private timestamp:J

.field private tracerouteNodeResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;JLcom/tencent/qcloud/network/sonar/command/CommandStatus;Ljava/lang/String;J)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->targetIp:Ljava/lang/String;

    .line 24
    iput-wide p2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->timestamp:J

    .line 25
    iput-object p4, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 26
    iput-object p5, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->host:Ljava/lang/String;

    .line 27
    iput-wide p6, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->timeConsuming:J

    .line 28
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCommandStatus()Lcom/tencent/qcloud/network/sonar/command/CommandStatus;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    return-object v0
.end method

.method public getHopCount()I
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 53
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getLossRate()F
    .locals 4

    .line 76
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 79
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 83
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->lossRate()F

    move-result v3

    add-float/2addr v2, v3

    goto :goto_0

    :cond_1
    int-to-float v0, v1

    div-float/2addr v2, v0

    return v2

    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getNodeResultsString()Ljava/lang/String;
    .locals 5

    .line 93
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 94
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 95
    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 96
    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    if-eqz v3, :cond_0

    .line 97
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->toJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 100
    :cond_1
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 104
    :cond_2
    :try_start_0
    const-string v2, "traceroute_node_results"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 106
    sget-boolean v2, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v2, :cond_3

    .line 107
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 111
    :cond_3
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTargetIp()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->targetIp:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeConsuming()J
    .locals 2

    .line 48
    iget-wide v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->timeConsuming:J

    return-wide v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->timestamp:J

    return-wide v0
.end method

.method public getTotalDelay()I
    .locals 5

    .line 60
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 62
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    if-nez v2, :cond_0

    goto :goto_0

    .line 65
    :cond_0
    invoke-virtual {v2}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->averageDelay()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_1

    goto :goto_0

    .line 67
    :cond_1
    invoke-virtual {v2}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->averageDelay()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_2
    return v1
.end method

.method public getTracerouteNodeResults()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    return-object v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 5

    .line 122
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 123
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 124
    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 125
    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->tracerouteNodeResults:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    if-eqz v3, :cond_0

    .line 126
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->toJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 129
    :cond_1
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 133
    :cond_2
    :try_start_0
    const-string v2, "host"

    iget-object v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->host:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 134
    const-string v2, "host_ip"

    iget-object v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->targetIp:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    const-string v2, "timestamp"

    iget-wide v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->timestamp:J

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 136
    const-string v2, "command_status"

    iget-object v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 137
    const-string v2, "hopCount"

    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getHopCount()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 138
    const-string v2, "totalDelay"

    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getTotalDelay()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 139
    const-string v2, "lossRate"

    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getLossRate()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 140
    const-string v2, "timeConsuming"

    iget-wide v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->timeConsuming:J

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 141
    const-string v2, "traceroute_node_results"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 143
    sget-boolean v2, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v2, :cond_3

    .line 144
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    :goto_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 117
    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
