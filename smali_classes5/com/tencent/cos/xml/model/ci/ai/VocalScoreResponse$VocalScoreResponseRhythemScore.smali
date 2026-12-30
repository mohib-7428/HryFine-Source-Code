.class public Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseRhythemScore;
.super Ljava/lang/Object;
.source "VocalScoreResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VocalScoreResponseRhythemScore"
.end annotation


# instance fields
.field public sentenceScores:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/VocalScoreResponse$VocalScoreResponseRhythemScoreSentenceScores;",
            ">;"
        }
    .end annotation
.end field

.field public totalScore:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
