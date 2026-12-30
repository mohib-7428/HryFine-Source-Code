.class public Lcom/tencent/cos/xml/model/ci/audit/PostLiveVideoAuditResponse$PostLiveVideoAuditResponseJobsDetail;
.super Ljava/lang/Object;
.source "PostLiveVideoAuditResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/audit/PostLiveVideoAuditResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PostLiveVideoAuditResponseJobsDetail"
.end annotation


# instance fields
.field public creationTime:Ljava/lang/String;

.field public dataId:Ljava/lang/String;

.field public jobId:Ljava/lang/String;

.field public state:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
