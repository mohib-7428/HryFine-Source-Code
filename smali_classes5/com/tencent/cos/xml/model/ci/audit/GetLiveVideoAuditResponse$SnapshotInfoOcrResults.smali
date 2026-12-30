.class public Lcom/tencent/cos/xml/model/ci/audit/GetLiveVideoAuditResponse$SnapshotInfoOcrResults;
.super Ljava/lang/Object;
.source "GetLiveVideoAuditResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/audit/GetLiveVideoAuditResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SnapshotInfoOcrResults"
.end annotation


# instance fields
.field public keywords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public location:Lcom/tencent/cos/xml/model/ci/audit/GetLiveVideoAuditResponse$SnapshotInfoOcrResultsLocation;

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 383
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
