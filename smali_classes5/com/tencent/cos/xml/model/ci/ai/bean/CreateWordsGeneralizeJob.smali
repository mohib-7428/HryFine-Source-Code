.class public Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;
.super Ljava/lang/Object;
.source "CreateWordsGeneralizeJob.java"


# instance fields
.field public callBack:Ljava/lang/String;

.field public callBackFormat:Ljava/lang/String;

.field public input:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;

.field public operation:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

.field public queueId:Ljava/lang/String;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string v0, "WordsGeneralize"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->tag:Ljava/lang/String;

    .line 62
    new-instance v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->input:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;

    .line 63
    new-instance v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->operation:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

    return-void
.end method
