.class public Lcom/tencent/cos/xml/model/ci/audit/PostImageAuditReport;
.super Ljava/lang/Object;
.source "PostImageAuditReport.java"


# instance fields
.field public contentType:I

.field public jobId:Ljava/lang/String;

.field public label:Ljava/lang/String;

.field public moderationTime:Ljava/lang/String;

.field public suggestedLabel:Ljava/lang/String;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 33
    iput v0, p0, Lcom/tencent/cos/xml/model/ci/audit/PostImageAuditReport;->contentType:I

    return-void
.end method
