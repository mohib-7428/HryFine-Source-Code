.class public Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse;
.super Ljava/lang/Object;
.source "PostNoiseReductionResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse$PostNoiseReductionResponseOperation;,
        Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse$PostNoiseReductionResponseInput;,
        Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse$PostNoiseReductionResponseJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/PostNoiseReductionResponse$PostNoiseReductionResponseJobsDetail;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
