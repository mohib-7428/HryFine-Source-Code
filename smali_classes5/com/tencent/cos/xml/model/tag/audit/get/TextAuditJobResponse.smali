.class public Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse;
.super Ljava/lang/Object;
.source "TextAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse$Section;,
        Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse$TextAuditJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Lcom/tencent/cos/xml/model/tag/audit/get/TextAuditJobResponse$TextAuditJobsDetail;

.field public requestId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
