.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse$TextResult;
.super Ljava/lang/Object;
.source "GetWebPageAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/get/GetWebPageAuditJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextResult"
.end annotation


# instance fields
.field public adsInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo;

.field public label:Ljava/lang/String;

.field public politicsInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo;

.field public pornInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo;

.field public suggestion:I

.field public terrorismInfo:Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo;

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
