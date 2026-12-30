.class public Lcom/tencent/cos/xml/model/ci/media/TemplateSnapshot;
.super Ljava/lang/Object;
.source "TemplateSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/TemplateSnapshot$TemplateSnapshotSpriteSnapshotConfig;,
        Lcom/tencent/cos/xml/model/ci/media/TemplateSnapshot$TemplateSnapshotSnapshot;
    }
.end annotation


# instance fields
.field public name:Ljava/lang/String;

.field public snapshot:Lcom/tencent/cos/xml/model/ci/media/TemplateSnapshot$TemplateSnapshotSnapshot;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "Snapshot"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateSnapshot;->tag:Ljava/lang/String;

    return-void
.end method
