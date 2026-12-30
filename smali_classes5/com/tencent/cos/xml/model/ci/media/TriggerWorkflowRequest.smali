.class public Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "TriggerWorkflowRequest.java"


# instance fields
.field private name:Ljava/lang/String;

.field private final object:Ljava/lang/String;

.field private final workflowId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 66
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->workflowId:Ljava/lang/String;

    .line 67
    iput-object p3, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->object:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 96
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 86
    const-string p1, "/triggerworkflow"

    return-object p1
.end method

.method public getQueryString()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 76
    const-string/jumbo v0, "workflowId"

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->workflowId:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->addQuery(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v0, "object"

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->object:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->addQuery(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->name:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 79
    const-string v0, "name"

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->name:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->addQuery(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_0
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 91
    new-array v0, v0, [B

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/media/TriggerWorkflowRequest;->name:Ljava/lang/String;

    return-void
.end method
