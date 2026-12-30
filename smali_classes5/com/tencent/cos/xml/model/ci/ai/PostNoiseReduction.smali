.class public Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction;
.super Ljava/lang/Object;
.source "PostNoiseReduction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOutput;,
        Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;,
        Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionInput;
    }
.end annotation


# instance fields
.field public callBack:Ljava/lang/String;

.field public callBackFormat:Ljava/lang/String;

.field public callBackMqConfig:Lcom/tencent/cos/xml/model/ci/common/CallBackMqConfig;

.field public callBackType:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionInput;

.field public operation:Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOperation;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string v0, "NoiseReduction"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction;->tag:Ljava/lang/String;

    return-void
.end method
