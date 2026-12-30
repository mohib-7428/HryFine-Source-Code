.class public Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob;
.super Ljava/lang/Object;
.source "SubmitAnimationJob.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob$SubmitAnimationJobAnimation;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob$SubmitAnimationJobOutput;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob$SubmitAnimationJobOperation;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob$SubmitAnimationJobInput;
    }
.end annotation


# instance fields
.field public callBack:Ljava/lang/String;

.field public callBackFormat:Ljava/lang/String;

.field public callBackMqConfig:Lcom/tencent/cos/xml/model/tag/CallBackMqConfig;

.field public callBackType:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob$SubmitAnimationJobInput;

.field public operation:Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob$SubmitAnimationJobOperation;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "Animation"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitAnimationJob;->tag:Ljava/lang/String;

    return-void
.end method
