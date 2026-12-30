.class public Lcom/tencent/cos/xml/model/ci/ai/VocalScore;
.super Ljava/lang/Object;
.source "VocalScore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/VocalScore$CallBackMqConfig;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreVocalScore;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreOperation;,
        Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreInput;
    }
.end annotation


# instance fields
.field public callBack:Ljava/lang/String;

.field public callBackFormat:Ljava/lang/String;

.field public callBackMqConfig:Lcom/tencent/cos/xml/model/ci/ai/VocalScore$CallBackMqConfig;

.field public callBackType:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreInput;

.field public operation:Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreOperation;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "VocalScore"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/VocalScore;->tag:Ljava/lang/String;

    return-void
.end method
