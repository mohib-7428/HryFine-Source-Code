.class public Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse$TextAuditJobsDetail;
.super Lcom/tencent/cos/xml/model/tag/audit/bean/AuditJobsDetail;
.source "TextAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextAuditJobsDetail"
.end annotation


# instance fields
.field public abuseInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditScenarioInfo;

.field public adsInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditScenarioInfo;

.field public content:Ljava/lang/String;

.field public illegalInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditScenarioInfo;

.field public politicsInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditScenarioInfo;

.field public pornInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditScenarioInfo;

.field public section:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse$Section;",
            ">;"
        }
    .end annotation
.end field

.field public sectionCount:I

.field public terrorismInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditScenarioInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditJobsDetail;-><init>()V

    return-void
.end method
