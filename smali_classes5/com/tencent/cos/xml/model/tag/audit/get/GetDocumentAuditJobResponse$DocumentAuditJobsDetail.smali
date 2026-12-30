.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetDocumentAuditJobResponse$DocumentAuditJobsDetail;
.super Lcom/tencent/cos/xml/model/tag/audit/bean/AuditJobsDetail;
.source "GetDocumentAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/get/GetDocumentAuditJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DocumentAuditJobsDetail"
.end annotation


# instance fields
.field public labels:Lcom/tencent/cos/xml/model/tag/audit/get/GetDocumentAuditJobResponse$Labels;

.field public object:Ljava/lang/String;

.field public pageCount:I

.field public pageSegment:Lcom/tencent/cos/xml/model/tag/audit/get/GetDocumentAuditJobResponse$PageSegment;

.field public suggestion:I

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditJobsDetail;-><init>()V

    return-void
.end method
