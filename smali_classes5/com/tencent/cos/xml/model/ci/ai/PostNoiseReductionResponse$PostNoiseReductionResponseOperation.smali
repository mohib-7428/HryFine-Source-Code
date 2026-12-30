.class public Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse$PostNoiseReductionResponseOperation;
.super Ljava/lang/Object;
.source "PostNoiseReductionResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PostNoiseReductionResponseOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public noiseReduction:Lcom/tencent/cos/xml/model/ci/common/NoiseReduction;

.field public output:Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReduction$PostNoiseReductionOutput;

.field public templateId:Ljava/lang/String;

.field public templateName:Ljava/lang/String;

.field public userData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
