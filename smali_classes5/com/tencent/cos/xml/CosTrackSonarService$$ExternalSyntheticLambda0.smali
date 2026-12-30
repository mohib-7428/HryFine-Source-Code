.class public final synthetic Lcom/tencent/cos/xml/CosTrackSonarService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/tencent/cos/xml/CosTrackSonarService;


# direct methods
.method public synthetic constructor <init>(Lcom/tencent/cos/xml/CosTrackSonarService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/CosTrackSonarService$$ExternalSyntheticLambda0;->f$0:Lcom/tencent/cos/xml/CosTrackSonarService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackSonarService$$ExternalSyntheticLambda0;->f$0:Lcom/tencent/cos/xml/CosTrackSonarService;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/CosTrackSonarService;->lambda$periodicSonar$0$com-tencent-cos-xml-CosTrackSonarService()V

    return-void
.end method
