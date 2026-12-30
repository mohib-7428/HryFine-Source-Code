.class public Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob;
.super Ljava/lang/Object;
.source "SubmitConcatJob.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobConcatFragment;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobConcatTemplate;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobOutput;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobOperation;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobInput;
    }
.end annotation


# instance fields
.field public callBack:Ljava/lang/String;

.field public callBackFormat:Ljava/lang/String;

.field public callBackMqConfig:Lcom/tencent/cos/xml/model/tag/CallBackMqConfig;

.field public callBackType:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobInput;

.field public operation:Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob$SubmitConcatJobOperation;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const-string v0, "Concat"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitConcatJob;->tag:Ljava/lang/String;

    return-void
.end method
