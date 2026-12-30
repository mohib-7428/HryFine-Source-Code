.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse;
.super Ljava/lang/Object;
.source "GetAudioAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse$AudioSection;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse$AudioAuditScenarioInfo;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse$AudioAuditJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse$AudioAuditJobsDetail;

.field public requestId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
