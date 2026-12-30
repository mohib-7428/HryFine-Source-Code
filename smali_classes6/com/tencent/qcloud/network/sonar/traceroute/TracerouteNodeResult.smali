.class public Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;
.super Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;
.source "TracerouteNodeResult.java"


# instance fields
.field private hop:I

.field private isFinalRoute:Z

.field private routeIp:Ljava/lang/String;

.field private singleNodeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ljava/lang/String;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1}, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;-><init>(Ljava/lang/String;)V

    .line 22
    iput p2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->hop:I

    const/4 p1, 0x0

    .line 23
    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->isFinalRoute:Z

    .line 24
    const-string p1, "*"

    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->routeIp:Ljava/lang/String;

    .line 25
    invoke-virtual {p0, p3}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->setSingleNodeList(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public averageDelay()I
    .locals 6

    .line 74
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    if-nez v4, :cond_1

    goto :goto_0

    .line 82
    :cond_1
    iget v5, v4, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    cmpg-float v5, v5, v2

    if-gtz v5, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 86
    iget v4, v4, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    add-float/2addr v3, v4

    goto :goto_0

    :cond_3
    int-to-float v0, v1

    div-float/2addr v3, v0

    .line 89
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public getHop()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->hop:I

    return v0
.end method

.method public getRouteIp()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->routeIp:Ljava/lang/String;

    return-object v0
.end method

.method public getSingleNodeList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    return-object v0
.end method

.method public isFinalRoute()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->isFinalRoute:Z

    return v0
.end method

.method public lossRate()F
    .locals 6

    .line 93
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-float v0, v0

    .line 98
    iget-object v1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    if-eqz v3, :cond_2

    .line 99
    invoke-virtual {v3}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->getStatus()Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    move-result-object v4

    sget-object v5, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    if-ne v4, v5, :cond_2

    iget v3, v3, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    int-to-float v1, v2

    div-float/2addr v1, v0

    return v1

    :cond_4
    :goto_1
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method setFinalRoute(Z)Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->isFinalRoute:Z

    return-object p0
.end method

.method setHop(I)Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;
    .locals 0

    .line 41
    iput p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->hop:I

    return-object p0
.end method

.method setRouteIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;
    .locals 1

    .line 46
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->routeIp:Ljava/lang/String;

    .line 47
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->targetIp:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->isFinalRoute:Z

    return-object p0
.end method

.method setSingleNodeList(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;",
            ">;)V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->singleNodeList:Ljava/util/List;

    if-nez p1, :cond_0

    return-void

    .line 65
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    .line 66
    const-string v1, "*"

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->getRouteIp()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 67
    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->getRouteIp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->setRouteIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;

    :cond_2
    return-void
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 4

    .line 112
    invoke-super {p0}, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    .line 123
    :try_start_0
    const-string v1, "hop"

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->hop:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 124
    const-string v1, "route_ip"

    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->routeIp:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    const-string v1, "avg_delay"

    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->averageDelay()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 126
    const-string v1, "loss"

    const-string v2, "%.2f"

    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->lossRate()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    const-string v1, "is_final_route"

    iget-boolean v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->isFinalRoute:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 130
    sget-boolean v2, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v2, :cond_0

    .line 131
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 107
    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteNodeResult;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
