.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse;
.super Ljava/lang/Object;
.source "GetWebPageAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$TextResult;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$TextResults;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$ImageResult;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$ImageResults;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$WebPageAuditScenarioInfo;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$Labels;,
        Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$WebPageAuditJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$WebPageAuditJobsDetail;

.field public requestId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
