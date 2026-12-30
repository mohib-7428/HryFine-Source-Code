.class public Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;
.super Lcom/tencent/qcloud/network/sonar/command/CommandResult;
.source "NetCommandResult.java"


# instance fields
.field protected targetIp:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/tencent/qcloud/network/sonar/command/CommandResult;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;->targetIp:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getTargetIp()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;->targetIp:Ljava/lang/String;

    return-object v0
.end method

.method protected setTargetIp(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;->targetIp:Ljava/lang/String;

    return-object p0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 3

    .line 26
    invoke-super {p0}, Lcom/tencent/qcloud/network/sonar/command/CommandResult;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    .line 28
    :try_start_0
    const-string v1, "targetIp"

    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/command/NetCommandResult;->targetIp:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 30
    sget-boolean v2, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v2, :cond_0

    .line 31
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method
