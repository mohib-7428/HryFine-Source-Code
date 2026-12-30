.class public Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionTemplete;
.super Ljava/lang/Object;
.source "PostNoiseReductionTemplete.java"


# instance fields
.field public name:Ljava/lang/String;

.field public noiseReduction:Lcom/tencent/cos/xml/model/ci/common/NoiseReduction;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "NoiseReduction"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionTemplete;->tag:Ljava/lang/String;

    return-void
.end method
