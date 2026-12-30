.class Lcom/tencent/cos/xml/CosTrackSonarService$1;
.super Ljava/lang/Object;
.source "CosTrackSonarService.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/NetworkSonarCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/CosTrackSonarService;->sonar(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/CosTrackSonarService;

.field final synthetic val$eventCode:Ljava/lang/String;

.field final synthetic val$params:Ljava/util/Map;

.field final synthetic val$periodic:Z


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/CosTrackSonarService;Ljava/util/Map;Ljava/lang/String;Z)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->this$0:Lcom/tencent/cos/xml/CosTrackSonarService;

    iput-object p2, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iput-object p3, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$eventCode:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$periodic:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Lcom/tencent/qcloud/network/sonar/SonarResult;)V
    .locals 0

    return-void
.end method

.method public onFinish(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/network/sonar/SonarResult;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 123
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 124
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string/jumbo v1, "traceroute_ip"

    const-string v2, "ping_ip"

    const-string v3, "dns_ip"

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/network/sonar/SonarResult;

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/SonarResult;->isSuccess()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/SonarResult;->getResult()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 126
    :cond_1
    sget-object v4, Lcom/tencent/cos/xml/CosTrackSonarService$2;->$SwitchMap$com$tencent$qcloud$network$sonar$SonarType:[I

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/SonarResult;->getType()Lcom/tencent/qcloud/network/sonar/SonarType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/tencent/qcloud/network/sonar/SonarType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v5, 0x1

    if-eq v4, v5, :cond_4

    const/4 v3, 0x2

    if-eq v4, v3, :cond_3

    const/4 v2, 0x3

    if-eq v4, v2, :cond_2

    goto :goto_0

    .line 149
    :cond_2
    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/SonarResult;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;

    .line 150
    iget-object v2, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getTargetIp()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getCommandStatus()Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->getName()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "traceroute_status"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getHopCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "traceroute_hop_count"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getTotalDelay()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "traceroute_total_delay"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getLossRate()F

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "traceroute_avg_loss_rate"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    const-string/jumbo v2, "traceroute_nodes"

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/traceroute/TracerouteResult;->getNodeResultsString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 136
    :cond_3
    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/SonarResult;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;

    .line 137
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget-object v3, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->ip:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v2, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->size:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_size"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v2, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->interval:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_interval"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v2, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_count"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->getLoss()F

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_loss"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->getResponseNum()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_response_num"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v2, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->avg:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_avg"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v2, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->max:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_max"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v2, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->min:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ping_min"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget v0, v0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->stddev:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    const-string v2, "ping_stddev"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 128
    :cond_4
    invoke-virtual {v0}, Lcom/tencent/qcloud/network/sonar/SonarResult;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;

    .line 129
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget-object v2, v0, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->ip:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    iget-wide v2, v0, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->lookupTime:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "dns_lookupTime"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    const-string v2, "dns_a"

    iget-object v3, v0, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->a:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    const-string v2, "dns_cname"

    iget-object v3, v0, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->cname:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    const-string v2, "dns_result"

    iget-object v0, v0, Lcom/tencent/qcloud/network/sonar/dns/DnsResult;->response:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 160
    :cond_5
    iget-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 161
    :cond_6
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p1

    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$eventCode:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {p1, v0, v1}, Lcom/tencent/qcloud/track/QCloudTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V

    .line 162
    iget-boolean p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$periodic:Z

    if-nez p1, :cond_7

    .line 163
    iget-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$1;->val$params:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FailSonar"

    invoke-static {v0, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iProbe(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public onStart(Lcom/tencent/qcloud/network/sonar/SonarType;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lcom/tencent/qcloud/network/sonar/SonarResult;)V
    .locals 0

    return-void
.end method
