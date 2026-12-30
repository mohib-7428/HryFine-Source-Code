.class Lcom/tencent/cos/xml/CosXmlBaseService$1;
.super Ljava/lang/Object;
.source "CosXmlBaseService.java"

# interfaces
.implements Lcom/tencent/qcloud/core/common/QCloudResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/core/common/QCloudResultListener<",
        "Lcom/tencent/qcloud/core/http/HttpResult<",
        "TT2;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

.field final synthetic val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

.field final synthetic val$cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

.field final synthetic val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

.field final synthetic val$internal:Z

.field final synthetic val$isNetworkSwitch:Z


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/CosXmlBaseService;Lcom/tencent/cos/xml/model/CosXmlRequest;ZLcom/tencent/cos/xml/listener/CosXmlResultListener;ZLcom/tencent/cos/xml/model/CosXmlResult;)V
    .locals 0

    .line 560
    iput-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iput-object p2, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iput-boolean p3, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$internal:Z

    iput-object p4, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    iput-boolean p5, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$isNetworkSwitch:Z

    iput-object p6, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/tencent/qcloud/core/common/QCloudClientException;Lcom/tencent/qcloud/core/common/QCloudServiceException;)V
    .locals 8

    .line 571
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 572
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-static {v0, v1}, Lcom/tencent/cos/xml/CosXmlBaseService;->access$000(Lcom/tencent/cos/xml/CosXmlBaseService;Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 574
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/tencent/cos/xml/CosTrackService;->convertClientException(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p2

    .line 576
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v1, v1, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$isNetworkSwitch:Z

    if-nez v1, :cond_1

    iget v1, p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->POOR_NETWORK:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    if-eq v1, v2, :cond_0

    iget p2, p2, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    .line 577
    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    if-ne p2, v1, :cond_1

    .line 578
    :cond_0
    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-object v4, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

    iget-object v5, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    iget-boolean v6, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$internal:Z

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;ZZ)V

    .line 580
    :cond_1
    iget-object p2, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    .line 581
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-boolean v4, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$internal:Z

    iget-object v5, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v5, v5, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v5}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v2, v3, p1, v4, v5}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    .line 580
    invoke-interface {p2, v1, p1, v0}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_5

    .line 584
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/CosTrackService;->convertServerException(Lcom/tencent/qcloud/core/common/QCloudServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p1

    .line 586
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v1, v1, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->networkSwitchStrategy()Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$isNetworkSwitch:Z

    if-nez v1, :cond_4

    const-string v1, "RequestTimeout"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "UserNetworkTooSlow"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 587
    :cond_3
    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResult:Lcom/tencent/cos/xml/model/CosXmlResult;

    iget-object v4, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    iget-boolean v5, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$internal:Z

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/tencent/cos/xml/CosXmlBaseService;->schedule(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;Lcom/tencent/cos/xml/listener/CosXmlResultListener;ZZ)V

    .line 589
    :cond_4
    iget-object p1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    .line 590
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v2

    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-boolean v4, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$internal:Z

    iget-object v5, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v5, v5, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v5}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v2, v3, p2, v4, v5}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p2

    .line 589
    invoke-interface {p1, v1, v0, p2}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onSuccess(Lcom/tencent/qcloud/core/http/HttpResult;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/http/HttpResult<",
            "TT2;>;)V"
        }
    .end annotation

    .line 563
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    iget-boolean v2, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$internal:Z

    iget-object v3, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v3, v3, Lcom/tencent/cos/xml/CosXmlBaseService;->config:Lcom/tencent/cos/xml/CosXmlServiceConfig;

    invoke-virtual {v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getTrackParams()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;ZLjava/util/Map;)V

    .line 564
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-virtual {v0, v1}, Lcom/tencent/cos/xml/CosTrackService;->reportHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 565
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->this$0:Lcom/tencent/cos/xml/CosXmlBaseService;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-static {v0, v1}, Lcom/tencent/cos/xml/CosXmlBaseService;->access$000(Lcom/tencent/cos/xml/CosXmlBaseService;Lcom/tencent/cos/xml/model/CosXmlRequest;)V

    .line 566
    iget-object v0, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlResultListener:Lcom/tencent/cos/xml/listener/CosXmlResultListener;

    iget-object v1, p0, Lcom/tencent/cos/xml/CosXmlBaseService$1;->val$cosXmlRequest:Lcom/tencent/cos/xml/model/CosXmlRequest;

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResult;->content()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tencent/cos/xml/model/CosXmlResult;

    invoke-interface {v0, v1, p1}, Lcom/tencent/cos/xml/listener/CosXmlResultListener;->onSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 560
    check-cast p1, Lcom/tencent/qcloud/core/http/HttpResult;

    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosXmlBaseService$1;->onSuccess(Lcom/tencent/qcloud/core/http/HttpResult;)V

    return-void
.end method
