.class public Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit$TextAuditInput;
.super Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;
.source "PostTextAudit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/post/PostTextAudit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextAuditInput"
.end annotation


# instance fields
.field public content:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditInput;-><init>()V

    return-void
.end method
