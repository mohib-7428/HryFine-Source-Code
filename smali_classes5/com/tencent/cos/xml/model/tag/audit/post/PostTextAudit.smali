.class public Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;
.super Ljava/lang/Object;
.source "PostTextAudit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;,
        Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;
    }
.end annotation


# instance fields
.field public conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

.field public input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->input:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;

    .line 45
    new-instance v0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;->conf:Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditConf;

    return-void
.end method
