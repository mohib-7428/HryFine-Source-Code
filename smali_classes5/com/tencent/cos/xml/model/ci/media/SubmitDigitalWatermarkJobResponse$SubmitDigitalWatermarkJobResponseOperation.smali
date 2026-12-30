.class public Lcom/tencent/cos/xml/model/ci/media/SubmitDigitalWatermarkJobResponse$SubmitDigitalWatermarkJobResponseOperation;
.super Ljava/lang/Object;
.source "SubmitDigitalWatermarkJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitDigitalWatermarkJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmitDigitalWatermarkJobResponseOperation"
.end annotation


# instance fields
.field public digitalWatermark:Lcom/tencent/cos/xml/model/ci/common/DigitalWatermark;

.field public jobLevel:Ljava/lang/String;

.field public mediaInfo:Lcom/tencent/cos/xml/model/tag/MediaInfo;

.field public mediaResult:Lcom/tencent/cos/xml/model/ci/common/MediaResult;

.field public output:Lcom/tencent/cos/xml/model/ci/media/SubmitDigitalWatermarkJob$SubmitDigitalWatermarkJobOutput;

.field public userData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
