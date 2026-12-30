.class public final synthetic Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/tencent/qcloud/track/service/BeaconTrackService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/tencent/qcloud/track/service/BeaconTrackService;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;->f$0:Lcom/tencent/qcloud/track/service/BeaconTrackService;

    iput-object p2, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;->f$0:Lcom/tencent/qcloud/track/service/BeaconTrackService;

    iget-object v1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    invoke-virtual {v0, v1, v2}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->lambda$report$0$com-tencent-qcloud-track-service-BeaconTrackService(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
