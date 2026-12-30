.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetVideoAuditJobResponse$SnapshotAuditScenarioInfo;
.super Lcom/tencent/cos/xml/model/tag/audit/bean/ImageAuditScenarioInfo;
.source "GetVideoAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/get/GetVideoAuditJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SnapshotAuditScenarioInfo"
.end annotation


# instance fields
.field public label:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/audit/bean/ImageAuditScenarioInfo;-><init>()V

    return-void
.end method
