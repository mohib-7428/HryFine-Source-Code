.class public Lcom/tencent/qcloud/track/service/BeaconTrackService;
.super Lcom/tencent/qcloud/track/service/ATrackService;
.source "BeaconTrackService.java"


# static fields
.field public static CLOSE_BEACON:Z = false

.field private static final TAG:Ljava/lang/String; = "BeaconTrackService"


# instance fields
.field private beaconKey:Ljava/lang/String;

.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/tencent/qcloud/track/service/ATrackService;-><init>()V

    return-void
.end method

.method private directReport(Ljava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 78
    invoke-static {}, Lcom/tencent/beacon/event/open/BeaconEvent;->builder()Lcom/tencent/beacon/event/open/BeaconEvent$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->beaconKey:Ljava/lang/String;

    .line 79
    invoke-virtual {v0, v1}, Lcom/tencent/beacon/event/open/BeaconEvent$Builder;->withAppKey(Ljava/lang/String;)Lcom/tencent/beacon/event/open/BeaconEvent$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {v0, p1}, Lcom/tencent/beacon/event/open/BeaconEvent$Builder;->withCode(Ljava/lang/String;)Lcom/tencent/beacon/event/open/BeaconEvent$Builder;

    move-result-object v0

    sget-object v1, Lcom/tencent/beacon/event/open/EventType;->NORMAL:Lcom/tencent/beacon/event/open/EventType;

    .line 81
    invoke-virtual {v0, v1}, Lcom/tencent/beacon/event/open/BeaconEvent$Builder;->withType(Lcom/tencent/beacon/event/open/EventType;)Lcom/tencent/beacon/event/open/BeaconEvent$Builder;

    move-result-object v0

    .line 82
    invoke-virtual {v0, p2}, Lcom/tencent/beacon/event/open/BeaconEvent$Builder;->withParams(Ljava/util/Map;)Lcom/tencent/beacon/event/open/BeaconEvent$Builder;

    move-result-object v0

    .line 83
    invoke-static {}, Lcom/tencent/beacon/event/open/BeaconReport;->getInstance()Lcom/tencent/beacon/event/open/BeaconReport;

    move-result-object v1

    invoke-virtual {v0}, Lcom/tencent/beacon/event/open/BeaconEvent$Builder;->build()Lcom/tencent/beacon/event/open/BeaconEvent;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/tencent/beacon/event/open/BeaconReport;->report(Lcom/tencent/beacon/event/open/BeaconEvent;)Lcom/tencent/beacon/event/open/EventResult;

    move-result-object v0

    .line 84
    invoke-virtual {p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 85
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 86
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 87
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 89
    :cond_0
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    add-int/lit8 p2, p2, -0x2

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {v4, p2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "}"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget-object v2, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->beaconKey:Ljava/lang/String;

    iget-wide v5, v0, Lcom/tencent/beacon/event/open/EventResult;->eventID:J

    .line 91
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget p2, v0, Lcom/tencent/beacon/event/open/EventResult;->errorCode:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v0, Lcom/tencent/beacon/event/open/EventResult;->errMsg:Ljava/lang/String;

    move-object v3, p1

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object p1

    .line 90
    const-string p2, "beaconKey: %s, eventCode: %s, params: %s => result{ eventID: %s, errorCode: %d, errorMsg: %s}"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "BeaconTrackService"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public static isInclude()Z
    .locals 2

    .line 108
    sget-boolean v0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->CLOSE_BEACON:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 111
    :cond_0
    :try_start_0
    const-string v0, "com.tencent.beacon.event.open.BeaconReport"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    return v1
.end method

.method private isSimpleDataTrackService()Z
    .locals 2

    .line 48
    const-string v0, "0AND05KOZX0E3L2H"

    iget-object v1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->beaconKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public init(Ljava/lang/String;)V
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInit:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInit:Z

    .line 36
    iput-object p1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->beaconKey:Ljava/lang/String;

    .line 37
    invoke-static {}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInclude()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 39
    invoke-static {}, Lcom/tencent/beacon/event/open/BeaconReport;->getInstance()Lcom/tencent/beacon/event/open/BeaconReport;

    move-result-object p1

    invoke-virtual {p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isDebug()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tencent/beacon/event/open/BeaconReport;->setLogAble(Z)V

    :cond_1
    return-void
.end method

.method synthetic lambda$report$0$com-tencent-qcloud-track-service-BeaconTrackService(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->context:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/tencent/qcloud/track/utils/EventFileUtils;->appendEventToFile(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$report$1$com-tencent-qcloud-track-service-BeaconTrackService()V
    .locals 5

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 67
    iget-object v2, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->context:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/tencent/qcloud/track/utils/EventFileUtils;->readEventFromFile(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V

    const/4 v2, 0x0

    .line 68
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 69
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-direct {p0, v3, v4}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->directReport(Ljava/lang/String;Ljava/util/Map;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public report(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 54
    iget-boolean v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInit:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isSimpleDataTrackService()Z

    move-result v0

    if-nez v0, :cond_0

    .line 55
    sget-object v0, Lcom/tencent/qcloud/track/TrackExecutors;->COMMAND_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;-><init>(Lcom/tencent/qcloud/track/service/BeaconTrackService;Ljava/lang/String;Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isCloseReport()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInit:Z

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInclude()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 63
    :cond_1
    invoke-direct {p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isSimpleDataTrackService()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/tencent/qcloud/track/utils/EventFileUtils;->eventFileExists(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 64
    sget-object v0, Lcom/tencent/qcloud/track/TrackExecutors;->COMMAND_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda1;-><init>(Lcom/tencent/qcloud/track/service/BeaconTrackService;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 74
    :cond_2
    invoke-direct {p0, p1, p2}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->directReport(Ljava/lang/String;Ljava/util/Map;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService;->context:Landroid/content/Context;

    return-void
.end method

.method public setDebug(Z)V
    .locals 1

    .line 97
    invoke-super {p0, p1}, Lcom/tencent/qcloud/track/service/ATrackService;->setDebug(Z)V

    .line 98
    invoke-static {}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {}, Lcom/tencent/beacon/event/open/BeaconReport;->getInstance()Lcom/tencent/beacon/event/open/BeaconReport;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/tencent/beacon/event/open/BeaconReport;->setLogAble(Z)V

    :cond_0
    return-void
.end method
