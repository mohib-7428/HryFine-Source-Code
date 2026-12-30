.class public Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob;
.super Ljava/lang/Object;
.source "SubmitSmartCoverJob.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob$SubmitSmartCoverJobOutput;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob$SubmitSmartCoverJobOperation;,
        Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob$SubmitSmartCoverJobInput;
    }
.end annotation


# instance fields
.field public callBack:Ljava/lang/String;

.field public callBackFormat:Ljava/lang/String;

.field public callBackMqConfig:Lcom/tencent/cos/xml/model/tag/CallBackMqConfig;

.field public callBackType:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob$SubmitSmartCoverJobInput;

.field public operation:Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob$SubmitSmartCoverJobOperation;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "SmartCover"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/SubmitSmartCoverJob;->tag:Ljava/lang/String;

    return-void
.end method
