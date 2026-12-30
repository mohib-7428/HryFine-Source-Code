.class public abstract Lcom/tencent/qcloud/network/sonar/command/CommandResult;
.super Ljava/lang/Object;
.source "CommandResult.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/command/JsonSerializable;


# instance fields
.field protected status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getStatus()Lcom/tencent/qcloud/network/sonar/command/CommandStatus;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandResult;->status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    return-object v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 3

    .line 17
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 19
    :try_start_0
    const-string v1, "status"

    iget-object v2, p0, Lcom/tencent/qcloud/network/sonar/command/CommandResult;->status:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->name()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 21
    sget-boolean v2, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v2, :cond_1

    .line 22
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_1
    return-object v0
.end method
