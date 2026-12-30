.class public Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse;
.super Ljava/lang/Object;
.source "VocalScoreResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseRhythemScoreSentenceScores;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseRhythemScore;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseSentenceScores;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponsePitchScore;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseVocalScoreResult;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseOperation;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseJobsDetail;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
