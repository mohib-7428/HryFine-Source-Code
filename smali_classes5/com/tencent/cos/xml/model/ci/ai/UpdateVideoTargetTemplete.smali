.class public Lcom/tencent/cos/xml/model/ci/ai/UpdateVideoTargetTemplete;
.super Ljava/lang/Object;
.source "UpdateVideoTargetTemplete.java"


# instance fields
.field public name:Ljava/lang/String;

.field public tag:Ljava/lang/String;

.field public videoTargetRec:Lcom/tencent/cos/xml/model/ci/common/VideoTargetRec;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "VideoTargetRec"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/UpdateVideoTargetTemplete;->tag:Ljava/lang/String;

    return-void
.end method
