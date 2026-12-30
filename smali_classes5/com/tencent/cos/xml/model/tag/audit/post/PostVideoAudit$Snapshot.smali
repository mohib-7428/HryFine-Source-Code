.class public Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit$Snapshot;
.super Ljava/lang/Object;
.source "PostVideoAudit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/post/PostVideoAudit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Snapshot"
.end annotation


# instance fields
.field public count:I

.field public mode:Ljava/lang/String;

.field public timeInterval:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
