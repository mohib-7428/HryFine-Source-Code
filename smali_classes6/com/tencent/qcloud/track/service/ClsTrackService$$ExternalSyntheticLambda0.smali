.class public final synthetic Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/tencentcloudapi/cls/android/producer/Callback;


# instance fields
.field public final synthetic f$0:Lcom/tencent/qcloud/track/service/ClsTrackService;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/tencent/qcloud/track/service/ClsTrackService;Ljava/util/Map;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;->f$0:Lcom/tencent/qcloud/track/service/ClsTrackService;

    iput-object p2, p0, Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onCompletion(Lcom/tencentcloudapi/cls/android/producer/Result;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;->f$0:Lcom/tencent/qcloud/track/service/ClsTrackService;

    iget-object v1, p0, Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lcom/tencent/qcloud/track/service/ClsTrackService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/tencent/qcloud/track/service/ClsTrackService;->lambda$putLogs$1$com-tencent-qcloud-track-service-ClsTrackService(Ljava/util/Map;Ljava/lang/String;Lcom/tencentcloudapi/cls/android/producer/Result;)V

    return-void
.end method
