.class public Lcom/tencent/cos/xml/model/ci/media/TemplateSmartCover;
.super Ljava/lang/Object;
.source "TemplateSmartCover.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/TemplateSmartCover$TemplateSmartCoverSmartCover;
    }
.end annotation


# instance fields
.field public name:Ljava/lang/String;

.field public smartCover:Lcom/tencent/cos/xml/model/ci/media/TemplateSmartCover$TemplateSmartCoverSmartCover;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "SmartCover"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateSmartCover;->tag:Ljava/lang/String;

    return-void
.end method
