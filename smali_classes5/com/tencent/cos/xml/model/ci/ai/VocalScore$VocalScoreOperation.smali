.class public Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreOperation;
.super Ljava/lang/Object;
.source "VocalScore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/VocalScore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VocalScoreOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public userData:Ljava/lang/String;

.field public vocalScore:Lcom/tencent/cos/xml/model/ci/ai/VocalScore$VocalScoreVocalScore;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
