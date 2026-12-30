.class public Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditReport;
.super Ljava/lang/Object;
.source "PostTextAuditReport.java"


# instance fields
.field public contentType:I

.field public jobId:Ljava/lang/String;

.field public label:Ljava/lang/String;

.field public moderationTime:Ljava/lang/String;

.field public suggestedLabel:Ljava/lang/String;

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostTextAuditReport;->contentType:I

    return-void
.end method
