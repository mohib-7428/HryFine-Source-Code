.class public Lcom/tencent/qcloud/core/logger/channel/ClsChannel;
.super Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;
.source "ClsChannel.java"


# static fields
.field private static final EVENT_CODE_TRACK_COS_SDK_LOG:Ljava/lang/String; = "qcloud_track_cos_sdk_log"


# instance fields
.field private final clsTrackService:Lcom/tencent/qcloud/track/service/ClsTrackService;


# direct methods
.method public constructor <init>(Lcom/tencent/qcloud/track/service/ClsTrackService;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;->clsTrackService:Lcom/tencent/qcloud/track/service/ClsTrackService;

    return-void
.end method

.method private isLoggable(Lcom/tencent/qcloud/core/logger/LogEntity;)Z
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;->getMinLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/logger/LogLevel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogLevel;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public log(Lcom/tencent/qcloud/core/logger/LogEntity;)V
    .locals 3

    .line 26
    invoke-direct {p0, p1}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogEntity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 30
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getExtras()Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 31
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/logger/LogLevel;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "level"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getCategory()Lcom/tencent/qcloud/core/logger/LogCategory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/qcloud/core/logger/LogCategory;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "category"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    const-string v1, "tag"

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    const-string v1, "message"

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    const-string v1, "threadName"

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getThrowable()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 38
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getThrowable()Ljava/lang/Throwable;

    move-result-object p1

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "throwable"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    :cond_1
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;->clsTrackService:Lcom/tencent/qcloud/track/service/ClsTrackService;

    const-string v1, "qcloud_track_cos_sdk_log"

    invoke-virtual {p1, v1, v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;->report(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
