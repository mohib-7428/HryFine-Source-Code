.class public Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;
.super Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;
.source "SingleNodeResult.java"


# instance fields
.field protected delay:F

.field private hop:I

.field private isFinalRoute:Z

.field private routeIp:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;-><init>(Ljava/lang/String;)V

    .line 20
    iput p2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->hop:I

    .line 21
    const-string p1, "*"

    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->setRouteIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    return-void
.end method


# virtual methods
.method public getDelay()F
    .locals 1

    .line 42
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    return v0
.end method

.method public getHop()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->hop:I

    return v0
.end method

.method public getRouteIp()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->routeIp:Ljava/lang/String;

    return-object v0
.end method

.method public isFinalRoute()Z
    .locals 1

    .line 34
    iget-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->isFinalRoute:Z

    return v0
.end method

.method public setDelay(F)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    return-void
.end method

.method setFinalRoute(Z)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->isFinalRoute:Z

    return-object p0
.end method

.method setHop(I)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;
    .locals 0

    .line 46
    iput p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->hop:I

    return-object p0
.end method

.method setRouteIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;
    .locals 1

    .line 51
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->routeIp:Ljava/lang/String;

    .line 52
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->targetIp:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->isFinalRoute:Z

    return-object p0
.end method

.method setStatus(Lcom/tencent/qcloud/network/sonar/command/CommandStatus;)Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    return-object p0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 4

    .line 73
    invoke-super {p0}, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    .line 75
    :try_start_0
    const-string v1, "hop"

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->hop:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 76
    const-string v1, "route_ip"

    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->routeIp:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    const-string v1, "delay"

    const-string v2, "%.2f"

    iget v3, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->delay:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 78
    const-string v1, "is_final_route"

    iget-boolean v2, p0, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->isFinalRoute:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 80
    sget-boolean v2, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v2, :cond_0

    .line 81
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/traceroute/SingleNodeResult;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
