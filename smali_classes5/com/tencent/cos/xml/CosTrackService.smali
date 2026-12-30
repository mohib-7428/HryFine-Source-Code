.class public Lcom/tencent/cos/xml/CosTrackService;
.super Ljava/lang/Object;
.source "CosTrackService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/CosTrackService$SonarHost;,
        Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;,
        Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;,
        Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;
    }
.end annotation


# static fields
.field private static final EVENT_CODE_NEW_TRANSFER:Ljava/lang/String; = "qcloud_track_cos_sdk_transfer"

.field private static final EVENT_CODE_TRACK_COS_SDK:Ljava/lang/String; = "qcloud_track_cos_sdk"

.field private static final EVENT_CODE_TRACK_COS_SDK_HTTP:Ljava/lang/String; = "qcloud_track_cos_sdk_http"

.field public static final EVENT_CODE_TRACK_COS_SDK_SONAR:Ljava/lang/String; = "qcloud_track_cos_sdk_sonar"

.field public static final EVENT_CODE_TRACK_COS_SDK_SONAR_FAILURE:Ljava/lang/String; = "qcloud_track_cos_sdk_sonar_failure"

.field private static final EVENT_PARAMS_CLIENT:Ljava/lang/String; = "Client"

.field private static final EVENT_PARAMS_FAILURE:Ljava/lang/String; = "Failure"

.field private static final EVENT_PARAMS_SERVER:Ljava/lang/String; = "Server"

.field private static final EVENT_PARAMS_SUCCESS:Ljava/lang/String; = "Success"

.field private static final IS_DEBUG:Z = false

.field private static final SDK_NAME:Ljava/lang/String; = "cos"

.field private static final TAG:Ljava/lang/String; = "CosTrackService"

.field private static instance:Lcom/tencent/cos/xml/CosTrackService;


# instance fields
.field private bridge:Ljava/lang/String;

.field private isCloseReport:Z

.field private final sonarHosts:Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

.field private final sonarService:Lcom/tencent/cos/xml/CosTrackSonarService;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    new-instance v0, Lcom/tencent/cos/xml/CosTrackSonarService;

    invoke-direct {v0}, Lcom/tencent/cos/xml/CosTrackSonarService;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarService:Lcom/tencent/cos/xml/CosTrackSonarService;

    .line 104
    new-instance v0, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;-><init>(I)V

    iput-object v0, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarHosts:Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

    return-void
.end method

.method private createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 909
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 910
    const-string v1, "request_name"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 911
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "null"

    :goto_0
    const-string p2, "error_node"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getClientExceptionParams(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;
    .locals 4

    .line 780
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 781
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->convertClientException(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    .line 782
    invoke-static {p1}, Lcom/tencent/cos/xml/utils/ThrowableUtils;->getRootCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object v1

    .line 783
    iget v2, p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "error_code"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 784
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "error_name"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 785
    const-string v2, "error_message"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 786
    const-string v1, "error_type"

    const-string v2, "Client"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    new-instance v1, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;

    invoke-direct {v1, p1, v0}, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;-><init>(Lcom/tencent/cos/xml/exception/CosXmlClientException;Ljava/util/Map;)V

    return-object v1
.end method

.method private getCommonParams()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 709
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 710
    const-string v1, "sdk_version_name"

    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 711
    invoke-static {}, Lcom/tencent/cos/xml/common/VersionInfo;->getVersionCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "sdk_version_code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 712
    iget-object v1, p0, Lcom/tencent/cos/xml/CosTrackService;->bridge:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 713
    const-string v1, "sdk_bridge"

    iget-object v2, p0, Lcom/tencent/cos/xml/CosTrackService;->bridge:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public static getInstance()Lcom/tencent/cos/xml/CosTrackService;
    .locals 1

    .line 212
    sget-object v0, Lcom/tencent/cos/xml/CosTrackService;->instance:Lcom/tencent/cos/xml/CosTrackService;

    return-object v0
.end method

.method private static getRequestName(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 2

    .line 732
    instance-of v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;

    if-eqz v0, :cond_0

    .line 733
    const-string p0, "UploadTask"

    goto :goto_1

    .line 734
    :cond_0
    instance-of v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;

    if-nez v0, :cond_3

    instance-of v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectBytesRequest;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 736
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CopyObjectRequest"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 737
    const-string p0, "CopyTask"

    goto :goto_1

    .line 739
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 735
    :cond_3
    :goto_0
    const-string p0, "DownloadTask"

    :goto_1
    return-object p0
.end method

.method private getServiceExceptionParams(Lcom/tencent/qcloud/core/common/QCloudServiceException;)Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;
    .locals 4

    .line 748
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 749
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->convertServerException(Lcom/tencent/qcloud/core/common/QCloudServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p1

    .line 751
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "null"

    if-nez v1, :cond_0

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 752
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 753
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getStatusCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 750
    :goto_0
    const-string v3, "error_code"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 755
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 756
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 757
    :cond_1
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getHttpMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 754
    :goto_1
    const-string v2, "error_message"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 758
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getStatusCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_http_code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 759
    const-string v1, "error_http_message"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getHttpMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    const-string v1, "error_service_name"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getServiceName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 761
    const-string v1, "error_request_id"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getRequestId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 762
    const-string v1, "error_type"

    const-string v2, "Server"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 763
    new-instance v1, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;

    invoke-direct {v1, p1, v0}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;-><init>(Lcom/tencent/cos/xml/exception/CosXmlServiceException;Ljava/util/Map;)V

    return-object v1
.end method

.method public static init(Landroid/content/Context;ZLjava/lang/String;)V
    .locals 3

    .line 116
    const-class v0, Lcom/tencent/cos/xml/CosTrackService;

    monitor-enter v0

    .line 117
    :try_start_0
    sget-object v1, Lcom/tencent/cos/xml/CosTrackService;->instance:Lcom/tencent/cos/xml/CosTrackService;

    if-nez v1, :cond_1

    .line 118
    new-instance v1, Lcom/tencent/cos/xml/CosTrackService;

    invoke-direct {v1}, Lcom/tencent/cos/xml/CosTrackService;-><init>()V

    sput-object v1, Lcom/tencent/cos/xml/CosTrackService;->instance:Lcom/tencent/cos/xml/CosTrackService;

    .line 119
    iput-object p2, v1, Lcom/tencent/cos/xml/CosTrackService;->bridge:Ljava/lang/String;

    .line 120
    iput-boolean p1, v1, Lcom/tencent/cos/xml/CosTrackService;->isCloseReport:Z

    .line 121
    invoke-static {}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInclude()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 123
    new-instance p2, Lcom/tencent/qcloud/track/service/BeaconTrackService;

    invoke-direct {p2}, Lcom/tencent/qcloud/track/service/BeaconTrackService;-><init>()V

    .line 124
    invoke-virtual {p2, p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->setContext(Landroid/content/Context;)V

    .line 125
    const-string v1, "0AND063SCYC5856Q"

    invoke-virtual {p2, v1}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->init(Ljava/lang/String;)V

    .line 126
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object v1

    const-string v2, "qcloud_track_cos_sdk"

    invoke-virtual {v1, v2, p2}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    .line 127
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object v1

    const-string v2, "qcloud_track_cos_sdk_http"

    invoke-virtual {v1, v2, p2}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    .line 128
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object v1

    const-string v2, "qcloud_track_cos_sdk_sonar"

    invoke-virtual {v1, v2, p2}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    .line 129
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object v1

    const-string v2, "qcloud_track_cos_sdk_sonar_failure"

    invoke-virtual {v1, v2, p2}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    .line 132
    new-instance p2, Lcom/tencent/qcloud/track/service/BeaconTrackService;

    invoke-direct {p2}, Lcom/tencent/qcloud/track/service/BeaconTrackService;-><init>()V

    .line 133
    invoke-virtual {p2, p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->setContext(Landroid/content/Context;)V

    .line 134
    const-string v1, "0AND05O9HW5YY29Z"

    invoke-virtual {p2, v1}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->init(Ljava/lang/String;)V

    .line 135
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object v1

    const-string v2, "qcloud_track_cos_sdk_transfer"

    invoke-virtual {v1, v2, p2}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    .line 143
    :cond_0
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p2

    invoke-virtual {p2, p0}, Lcom/tencent/qcloud/track/QCloudTrackService;->init(Landroid/content/Context;)V

    .line 144
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p2

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/tencent/qcloud/track/QCloudTrackService;->setDebug(Z)V

    .line 145
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/tencent/qcloud/track/QCloudTrackService;->setIsCloseReport(Z)V

    .line 147
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosTrackService;->reportSdkStart()V

    .line 148
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/CosTrackService;->getSonarService()Lcom/tencent/cos/xml/CosTrackSonarService;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/tencent/cos/xml/CosTrackSonarService;->setContext(Landroid/content/Context;)V

    .line 149
    invoke-static {}, Lcom/tencent/cos/xml/CosTrackService;->getInstance()Lcom/tencent/cos/xml/CosTrackService;

    move-result-object p0

    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosTrackService;->getSonarService()Lcom/tencent/cos/xml/CosTrackSonarService;

    move-result-object p0

    invoke-virtual {p0}, Lcom/tencent/cos/xml/CosTrackSonarService;->periodicSonar()V

    .line 151
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static initCLs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 162
    invoke-static {}, Lcom/tencent/qcloud/track/service/ClsTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    new-instance v0, Lcom/tencent/qcloud/track/service/ClsTrackService;

    invoke-direct {v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;-><init>()V

    .line 166
    invoke-virtual {v0, p0, p1, p2}, Lcom/tencent/qcloud/track/service/ClsTrackService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string p0, "secretId"

    const-string p1, "secretKey"

    invoke-virtual {v0, p0, p1}, Lcom/tencent/qcloud/track/service/ClsTrackService;->setSecurityCredential(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p0

    const-string p1, "qcloud_track_cos_sdk"

    invoke-virtual {p0, p1, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    return-void

    .line 163
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Please quote the cls library first: com.tencentcloudapi.cls:tencentcloud-cls-sdk-android:x.x.x"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static initCLs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;)V
    .locals 1

    .line 202
    invoke-static {}, Lcom/tencent/qcloud/track/service/ClsTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    new-instance v0, Lcom/tencent/qcloud/track/service/ClsTrackService;

    invoke-direct {v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;-><init>()V

    .line 206
    invoke-virtual {v0, p0, p1, p2}, Lcom/tencent/qcloud/track/service/ClsTrackService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-virtual {v0, p3}, Lcom/tencent/qcloud/track/service/ClsTrackService;->setCredentialProvider(Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;)V

    .line 208
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p0

    const-string p1, "qcloud_track_cos_sdk"

    invoke-virtual {p0, p1, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    return-void

    .line 203
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Please quote the cls library first: com.tencentcloudapi.cls:tencentcloud-cls-sdk-android:x.x.x"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static initCLs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 183
    invoke-static {}, Lcom/tencent/qcloud/track/service/ClsTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    new-instance v0, Lcom/tencent/qcloud/track/service/ClsTrackService;

    invoke-direct {v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;-><init>()V

    .line 187
    invoke-virtual {v0, p0, p1, p2}, Lcom/tencent/qcloud/track/service/ClsTrackService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v0, p3, p4}, Lcom/tencent/qcloud/track/service/ClsTrackService;->setSecurityCredential(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p0

    const-string p1, "qcloud_track_cos_sdk"

    invoke-virtual {p0, p1, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->addTrackService(Ljava/lang/String;Lcom/tencent/qcloud/track/service/ATrackService;)V

    return-void

    .line 184
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Please quote the cls library first: com.tencentcloudapi.cls:tencentcloud-cls-sdk-android:x.x.x"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private isReport(Lcom/tencent/cos/xml/exception/CosXmlClientException;)Z
    .locals 2

    .line 841
    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->getMessage()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "canceled"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    xor-int/2addr p1, v1

    return p1
.end method

.method private isReport(Lcom/tencent/cos/xml/exception/CosXmlServiceException;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method private parseClientExceptionParams(Lcom/tencent/cos/xml/exception/CosXmlClientException;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/exception/CosXmlClientException;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 997
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 998
    const-string v1, "error_message"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 999
    iget p1, p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "error_code"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1000
    const-string p1, "error_type"

    const-string v1, "Client"

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private parseCosXmlRequestBaseParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 641
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 646
    :cond_0
    const-string v1, "bucket"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getBucket()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getRegion()Ljava/lang/String;

    move-result-object v1

    const-string v2, "region"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 650
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 652
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object v1

    const-string v3, "User-Agent"

    invoke-virtual {v1, v3}, Lcom/tencent/qcloud/core/http/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 653
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "android-quic-sdk"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 654
    const-string v1, "quic"

    goto :goto_0

    .line 656
    :cond_1
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpRequest;->url()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    .line 658
    :goto_0
    const-string v3, "network_protocol"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpRequest;->method()Ljava/lang/String;

    move-result-object v1

    const-string v3, "http_method"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 663
    :cond_2
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseHost(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object p1

    .line 664
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 665
    const-string v1, "host"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 667
    :try_start_0
    const-string v1, ".*\\.cos\\.(.*)\\.myqcloud.com"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 668
    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 669
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    .line 670
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 671
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 672
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-object v0
.end method

.method private parseCosXmlRequestParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 685
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 690
    :cond_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseCosXmlRequestBaseParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 692
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 693
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 694
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object p1

    const-string v1, "User-Agent"

    invoke-virtual {p1, v1}, Lcom/tencent/qcloud/core/http/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 695
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 696
    const-string/jumbo v1, "user_agent"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private parseHost(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;
    .locals 0

    .line 719
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getHttpTask()Lcom/tencent/qcloud/core/http/HttpTask;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 722
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTask;->request()Lcom/tencent/qcloud/core/http/HttpRequest;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 724
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpRequest;->host()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private parseHttpTaskMetricsBaseParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/http/HttpTaskMetrics;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 586
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 592
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskFullTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_took_time"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_dns"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_connect"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_secure_connect"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseHeaderTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_read_header"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->readResponseBodyTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_read_body"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 598
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestHeaderTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_write_header"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->writeRequestBodyTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http_write_body"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 600
    const-string v1, "UploadTask"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    const-string v4, "http_speed"

    const-string v5, "http_size"

    if-nez v1, :cond_3

    const-string v1, "CopyTask"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 604
    :cond_1
    const-string v1, "DownloadTask"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 605
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount()J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v2

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskFullTime()D

    move-result-wide v1

    div-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 609
    :cond_2
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount()J

    move-result-wide v6

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount()J

    move-result-wide v8

    add-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount()J

    move-result-wide v5

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->responseBodyByteCount()J

    move-result-wide v7

    add-long/2addr v5, v7

    long-to-double v5, v5

    div-double/2addr v5, v2

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskFullTime()D

    move-result-wide v1

    div-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 601
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->requestBodyByteCount()J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v2

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskFullTime()D

    move-result-wide v1

    div-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    :goto_1
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object p2

    const-string v1, "null"

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_4
    move-object p2, v1

    :goto_2
    const-string v2, "http_connect_ip"

    invoke-interface {v0, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getRemoteAddress()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getRemoteAddress()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5
    const-string p1, "http_dns_ips"

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private parseHttpTaskMetricsParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/http/HttpTaskMetrics;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 622
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 628
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/CosTrackService;->parseHttpTaskMetricsBaseParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 630
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->calculateMD5STookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    const-string v1, "http_md5"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->signRequestTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    const-string v1, "http_sign"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->fullTaskTookTime()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    const-string v1, "http_full_time"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 633
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->getRetryCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "http_retry_times"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private parseServiceExceptionParams(Lcom/tencent/cos/xml/exception/CosXmlServiceException;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/exception/CosXmlServiceException;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1005
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1006
    const-string v1, "error_message"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    const-string v1, "error_code"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    const-string v1, "request_id"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getRequestId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1009
    const-string p1, "error_type"

    const-string v1, "Server"

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private parseSimplePerfParams(Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 982
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 987
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->getSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "transfer_size"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->getConnectAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    const-string v2, "ip"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 989
    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->getTookTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "took_time"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 990
    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->getWaitTookTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "wait_took_time"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 991
    invoke-virtual {p1}, Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;->getFirstProgressTookTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const-string v1, "first_progress_took_time"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private reportClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlClientException;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudClientException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/tencent/cos/xml/exception/CosXmlClientException;"
        }
    .end annotation

    .line 480
    invoke-direct {p0, p2}, Lcom/tencent/cos/xml/CosTrackService;->getClientExceptionParams(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;

    move-result-object p2

    if-nez p4, :cond_5

    .line 482
    :try_start_0
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;->access$000(Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/tencent/cos/xml/CosTrackService;->isReport(Lcom/tencent/cos/xml/exception/CosXmlClientException;)Z

    move-result p4

    if-eqz p4, :cond_5

    .line 483
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object p4

    .line 486
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseCosXmlRequestParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 488
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 490
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;->access$100(Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 492
    const-string v1, "request_name"

    if-eqz p3, :cond_0

    :try_start_1
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 493
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    :cond_1
    const-string v2, "request_result"

    const-string v3, "Failure"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_2

    .line 500
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 503
    :cond_2
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-direct {p0, p4, p3}, Lcom/tencent/cos/xml/CosTrackService;->parseHttpTaskMetricsParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 504
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    .line 505
    const-string p3, "client_trace_id"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p4

    invoke-interface {v0, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 507
    :cond_3
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p3

    const-string p4, "qcloud_track_cos_sdk"

    invoke-virtual {p3, p4, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V

    .line 510
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;->access$000(Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p3

    iget p3, p3, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object p4, Lcom/tencent/cos/xml/common/ClientErrorCode;->POOR_NETWORK:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {p4}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result p4

    if-eq p3, p4, :cond_4

    .line 511
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;->access$000(Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p3

    iget p3, p3, Lcom/tencent/cos/xml/exception/CosXmlClientException;->errorCode:I

    sget-object p4, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {p4}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result p4

    if-ne p3, p4, :cond_5

    .line 512
    :cond_4
    iget-object p3, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarService:Lcom/tencent/cos/xml/CosTrackSonarService;

    if-eqz p3, :cond_5

    .line 513
    const-string p4, "host"

    .line 514
    invoke-interface {v0, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    const-string v1, "region"

    .line 515
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "bucket"

    .line 516
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 517
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p1

    .line 513
    invoke-virtual {p3, p4, v1, v0, p1}, Lcom/tencent/cos/xml/CosTrackSonarService;->failSonar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 527
    :catch_0
    :cond_5
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;->access$000(Lcom/tencent/cos/xml/CosTrackService$ReturnClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    return-object p1
.end method

.method private reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p3, :cond_0

    return-void

    .line 439
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object p3

    .line 442
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseCosXmlRequestParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 444
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 446
    const-string v1, "request_name"

    if-eqz p2, :cond_1

    :try_start_1
    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 447
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    :cond_2
    const-string v2, "request_result"

    const-string v3, "Success"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_3

    .line 453
    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 456
    :cond_3
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-direct {p0, p3, p2}, Lcom/tencent/cos/xml/CosTrackService;->parseHttpTaskMetricsParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 457
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 458
    const-string p2, "client_trace_id"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    :cond_4
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p1

    const-string p2, "qcloud_track_cos_sdk"

    invoke-virtual {p1, p2, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V

    .line 462
    iget-object p1, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarHosts:Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

    new-instance p2, Lcom/tencent/cos/xml/CosTrackService$SonarHost;

    const-string p3, "host"

    .line 464
    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    const-string v1, "region"

    .line 465
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "bucket"

    .line 466
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p2, p3, v1, v0}, Lcom/tencent/cos/xml/CosTrackService$SonarHost;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    invoke-virtual {p1, p2}, Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;->add(Lcom/tencent/cos/xml/CosTrackService$SonarHost;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void
.end method

.method private reportServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlServiceException;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudServiceException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/tencent/cos/xml/exception/CosXmlServiceException;"
        }
    .end annotation

    .line 534
    invoke-direct {p0, p2}, Lcom/tencent/cos/xml/CosTrackService;->getServiceExceptionParams(Lcom/tencent/qcloud/core/common/QCloudServiceException;)Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;

    move-result-object p2

    if-nez p4, :cond_5

    .line 536
    :try_start_0
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;->access$200(Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/tencent/cos/xml/CosTrackService;->isReport(Lcom/tencent/cos/xml/exception/CosXmlServiceException;)Z

    move-result p4

    if-eqz p4, :cond_5

    .line 538
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseCosXmlRequestParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object p4

    .line 540
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 542
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;->access$300(Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 544
    const-string v0, "request_name"

    if-eqz p3, :cond_0

    :try_start_1
    invoke-interface {p3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 545
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    :cond_1
    const-string v1, "request_result"

    const-string v2, "Failure"

    invoke-interface {p4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_2

    .line 552
    invoke-interface {p4, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 555
    :cond_2
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object p3

    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, p3, v0}, Lcom/tencent/cos/xml/CosTrackService;->parseHttpTaskMetricsParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p3

    invoke-interface {p4, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 556
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    .line 557
    const-string p3, "client_trace_id"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    :cond_3
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p3

    const-string v0, "qcloud_track_cos_sdk"

    invoke-virtual {p3, v0, p4}, Lcom/tencent/qcloud/track/QCloudTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V

    .line 562
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;->access$200(Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p3

    if-eqz p3, :cond_5

    const-string p3, "RequestTimeout"

    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;->access$200(Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    const-string p3, "UserNetworkTooSlow"

    .line 563
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;->access$200(Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 564
    :cond_4
    iget-object p3, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarService:Lcom/tencent/cos/xml/CosTrackSonarService;

    if-eqz p3, :cond_5

    .line 565
    const-string v0, "host"

    .line 566
    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "region"

    .line 567
    invoke-interface {p4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "bucket"

    .line 568
    invoke-interface {p4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    .line 569
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p1

    .line 565
    invoke-virtual {p3, v0, v1, p4, p1}, Lcom/tencent/cos/xml/CosTrackSonarService;->failSonar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 579
    :catch_0
    :cond_5
    invoke-static {p2}, Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;->access$200(Lcom/tencent/cos/xml/CosTrackService$ReturnServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p1

    return-object p1
.end method

.method private reportTransferTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;ZZLjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;",
            "ZZ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 958
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseCosXmlRequestParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 960
    const-string v1, "request_name"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 962
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 964
    invoke-direct {p0, p2}, Lcom/tencent/cos/xml/CosTrackService;->parseSimplePerfParams(Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 966
    const-string p1, "encrypted"

    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 968
    const-string p1, "request_result"

    if-eqz p4, :cond_0

    const-string p2, "Success"

    goto :goto_0

    :cond_0
    const-string p2, "Failure"

    :goto_0
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_1

    .line 970
    invoke-interface {v0, p5}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 972
    :cond_1
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p1

    const-string p2, "qcloud_track_cos_sdk_transfer"

    invoke-virtual {p1, p2, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public convertClientException(Lcom/tencent/qcloud/core/common/QCloudClientException;)Lcom/tencent/cos/xml/exception/CosXmlClientException;
    .locals 2

    .line 807
    instance-of v0, p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    if-eqz v0, :cond_0

    .line 808
    check-cast p1, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    goto :goto_1

    .line 810
    :cond_0
    invoke-static {p1}, Lcom/tencent/cos/xml/utils/ThrowableUtils;->getRootCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object v0

    .line 811
    instance-of v1, v0, Ljava/lang/IllegalArgumentException;

    if-eqz v1, :cond_1

    .line 812
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    :goto_0
    move-object p1, v0

    goto :goto_1

    .line 813
    :cond_1
    instance-of v1, v0, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;

    if-eqz v1, :cond_2

    .line 814
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_CREDENTIALS:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    goto :goto_0

    .line 815
    :cond_2
    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_3

    .line 816
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->IO_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    goto :goto_0

    .line 818
    :cond_3
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INTERNAL_ERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    goto :goto_0

    :goto_1
    return-object p1
.end method

.method public convertServerException(Lcom/tencent/qcloud/core/common/QCloudServiceException;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;
    .locals 1

    .line 801
    instance-of v0, p1, Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    goto :goto_0

    .line 802
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    invoke-direct {v0, p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;-><init>(Lcom/tencent/qcloud/core/common/QCloudServiceException;)V

    move-object p1, v0

    :goto_0
    return-object p1
.end method

.method public getSonarHosts()Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarHosts:Lcom/tencent/cos/xml/CosTrackService$SonarHostsRandomQueue;

    return-object v0
.end method

.method public getSonarService()Lcom/tencent/cos/xml/CosTrackSonarService;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService;->sonarService:Lcom/tencent/cos/xml/CosTrackSonarService;

    return-object v0
.end method

.method public isCloseReport()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/tencent/cos/xml/CosTrackService;->isCloseReport:Z

    return v0
.end method

.method public reportCopyTaskClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/cos/xml/exception/CosXmlClientException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 416
    const-string v0, "CopyTask"

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosTrackService;->createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 417
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p3, 0x0

    .line 418
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    return-void
.end method

.method public reportCopyTaskServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlServiceException;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/cos/xml/exception/CosXmlServiceException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 426
    const-string v0, "CopyTask"

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosTrackService;->createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 427
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p3, 0x0

    .line 428
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    return-void
.end method

.method public reportCopyTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 405
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 406
    const-string v1, "request_name"

    const-string v2, "CopyTask"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p2, 0x0

    .line 408
    invoke-direct {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;Z)V

    return-void
.end method

.method public reportDownloadTaskClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudClientException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 382
    const-string v0, "DownloadTask"

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosTrackService;->createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 383
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p3, 0x0

    .line 384
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    return-void
.end method

.method public reportDownloadTaskServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudServiceException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 392
    const-string v0, "DownloadTask"

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosTrackService;->createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 393
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p3, 0x0

    .line 394
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    return-void
.end method

.method public reportDownloadTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 371
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 372
    const-string v1, "request_name"

    const-string v2, "DownloadTask"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p2, 0x0

    .line 374
    invoke-direct {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;Z)V

    return-void
.end method

.method public reportError(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 240
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 242
    :try_start_0
    invoke-static {p2}, Lcom/tencent/cos/xml/utils/ThrowableUtils;->getRootCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p2

    .line 243
    const-string v1, "sdk_name"

    const-string v2, "cos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    const-string v1, "qcloud_error_source"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    const-string p1, "qcloud_error_name"

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    const-string p1, "qcloud_error_message"

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 249
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p1

    const-string p2, "qcloud_track_sd_sdk_error"

    invoke-virtual {p1, p2, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->reportSimpleData(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public reportHttpMetrics(Lcom/tencent/cos/xml/model/CosXmlRequest;)V
    .locals 4

    if-eqz p1, :cond_2

    .line 261
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 263
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->httpTaskFullTime()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->dnsLookupTookTime()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    .line 264
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->connectTookTime()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/HttpTaskMetrics;->secureConnectTookTime()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    .line 270
    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/CosTrackService;->parseCosXmlRequestBaseParams(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 272
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getMetrics()Lcom/tencent/qcloud/core/http/HttpTaskMetrics;

    move-result-object v1

    .line 273
    invoke-static {p1}, Lcom/tencent/cos/xml/CosTrackService;->getRequestName(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/tencent/cos/xml/CosTrackService;->parseHttpTaskMetricsBaseParams(Lcom/tencent/qcloud/core/http/HttpTaskMetrics;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 275
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 276
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 277
    const-string v1, "client_trace_id"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/CosXmlRequest;->getClientTraceId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    :cond_1
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object p1

    const-string v1, "qcloud_track_cos_sdk_http"

    invoke-virtual {p1, v1, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method public reportRequestClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlClientException;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudClientException;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/tencent/cos/xml/exception/CosXmlClientException;"
        }
    .end annotation

    .line 307
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 308
    const-string v1, "request_name"

    invoke-static {p1}, Lcom/tencent/cos/xml/CosTrackService;->getRequestName(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    invoke-interface {v0, p4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 310
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    move-result-object p1

    return-object p1
.end method

.method public reportRequestServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;ZLjava/util/Map;)Lcom/tencent/cos/xml/exception/CosXmlServiceException;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudServiceException;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/tencent/cos/xml/exception/CosXmlServiceException;"
        }
    .end annotation

    .line 322
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 323
    const-string v1, "request_name"

    invoke-static {p1}, Lcom/tencent/cos/xml/CosTrackService;->getRequestName(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    invoke-interface {v0, p4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 325
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    move-result-object p1

    return-object p1
.end method

.method public reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;ZLjava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 293
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 294
    const-string v1, "request_name"

    invoke-static {p1}, Lcom/tencent/cos/xml/CosTrackService;->getRequestName(Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 296
    invoke-direct {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;Z)V

    return-void
.end method

.method public reportSdkStart()V
    .locals 3

    .line 219
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 221
    :try_start_0
    const-string v1, "sdk_name"

    const-string v2, "cos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    invoke-direct {p0}, Lcom/tencent/cos/xml/CosTrackService;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 224
    invoke-static {}, Lcom/tencent/qcloud/track/QCloudTrackService;->getInstance()Lcom/tencent/qcloud/track/QCloudTrackService;

    move-result-object v1

    const-string v2, "qcloud_track_sd_sdk_start"

    invoke-virtual {v1, v2, v0}, Lcom/tencent/qcloud/track/QCloudTrackService;->reportSimpleData(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public reportTransferClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;Lcom/tencent/cos/xml/exception/CosXmlClientException;Z)V
    .locals 7

    .line 933
    invoke-direct {p0, p3}, Lcom/tencent/cos/xml/CosTrackService;->isReport(Lcom/tencent/cos/xml/exception/CosXmlClientException;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v5, 0x0

    .line 934
    invoke-direct {p0, p3}, Lcom/tencent/cos/xml/CosTrackService;->parseClientExceptionParams(Lcom/tencent/cos/xml/exception/CosXmlClientException;)Ljava/util/Map;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v1 .. v6}, Lcom/tencent/cos/xml/CosTrackService;->reportTransferTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;ZZLjava/util/Map;)V

    :cond_0
    return-void
.end method

.method public reportTransferServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;Lcom/tencent/cos/xml/exception/CosXmlServiceException;Z)V
    .locals 7

    .line 950
    invoke-direct {p0, p3}, Lcom/tencent/cos/xml/CosTrackService;->isReport(Lcom/tencent/cos/xml/exception/CosXmlServiceException;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v5, 0x0

    .line 951
    invoke-direct {p0, p3}, Lcom/tencent/cos/xml/CosTrackService;->parseServiceExceptionParams(Lcom/tencent/cos/xml/exception/CosXmlServiceException;)Ljava/util/Map;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v1 .. v6}, Lcom/tencent/cos/xml/CosTrackService;->reportTransferTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;ZZLjava/util/Map;)V

    :cond_0
    return-void
.end method

.method public reportTransferSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;Z)V
    .locals 6

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 919
    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/CosTrackService;->reportTransferTask(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/transfer/TransferTaskMetrics;ZZLjava/util/Map;)V

    return-void
.end method

.method public reportUploadTaskClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudClientException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 350
    const-string v0, "UploadTask"

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosTrackService;->createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 351
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p3, 0x0

    .line 352
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportClientException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudClientException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlClientException;

    return-void
.end method

.method public reportUploadTaskServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Lcom/tencent/qcloud/core/common/QCloudServiceException;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 359
    const-string v0, "UploadTask"

    invoke-direct {p0, v0, p1}, Lcom/tencent/cos/xml/CosTrackService;->createTransferExtra(Ljava/lang/String;Lcom/tencent/cos/xml/model/CosXmlRequest;)Ljava/util/Map;

    move-result-object v0

    .line 360
    invoke-interface {v0, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p3, 0x0

    .line 361
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/tencent/cos/xml/CosTrackService;->reportServiceException(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/qcloud/core/common/QCloudServiceException;Ljava/util/Map;Z)Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    return-void
.end method

.method public reportUploadTaskSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/CosXmlRequest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 340
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 341
    const-string v1, "request_name"

    const-string v2, "UploadTask"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 p2, 0x0

    .line 343
    invoke-direct {p0, p1, v0, p2}, Lcom/tencent/cos/xml/CosTrackService;->reportRequestSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Ljava/util/Map;Z)V

    return-void
.end method
