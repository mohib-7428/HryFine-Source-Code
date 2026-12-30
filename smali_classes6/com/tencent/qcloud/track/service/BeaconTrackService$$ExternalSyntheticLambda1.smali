.class public final synthetic Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/tencent/qcloud/track/service/BeaconTrackService;


# direct methods
.method public synthetic constructor <init>(Lcom/tencent/qcloud/track/service/BeaconTrackService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda1;->f$0:Lcom/tencent/qcloud/track/service/BeaconTrackService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/tencent/qcloud/track/service/BeaconTrackService$$ExternalSyntheticLambda1;->f$0:Lcom/tencent/qcloud/track/service/BeaconTrackService;

    invoke-virtual {v0}, Lcom/tencent/qcloud/track/service/BeaconTrackService;->lambda$report$1$com-tencent-qcloud-track-service-BeaconTrackService()V

    return-void
.end method
