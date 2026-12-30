.class public Lcom/tencent/cos/xml/model/ci/media/SubmitMediaSegmentJobResponse$SubmitMediaSegmentJobResponseJobsDetail;
.super Ljava/lang/Object;
.source "SubmitMediaSegmentJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitMediaSegmentJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmitMediaSegmentJobResponseJobsDetail"
.end annotation


# instance fields
.field public code:Ljava/lang/String;

.field public creationTime:Ljava/lang/String;

.field public endTime:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/media/SubmitMediaSegmentJobResponse$SubmitMediaSegmentJobResponseInput;

.field public jobId:Ljava/lang/String;

.field public message:Ljava/lang/String;

.field public operation:Lcom/tencent/cos/xml/model/ci/media/SubmitMediaSegmentJobResponse$SubmitMediaSegmentJobResponseOperation;

.field public queueId:Ljava/lang/String;

.field public startTime:Ljava/lang/String;

.field public state:Ljava/lang/String;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
