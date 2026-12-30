.class public Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse;
.super Ljava/lang/Object;
.source "DetectLabelResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse$DetectLabelResponseLabelsItem;,
        Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse$DetectLabelResponseLabels;
    }
.end annotation


# instance fields
.field public albumLabels:Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse$DetectLabelResponseLabels;

.field public cameraLabels:Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse$DetectLabelResponseLabels;

.field public newsLabels:Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse$DetectLabelResponseLabels;

.field public webLabels:Lcom/tencent/cos/xml/model/ci/ai/DetectLabelResponse$DetectLabelResponseLabels;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
