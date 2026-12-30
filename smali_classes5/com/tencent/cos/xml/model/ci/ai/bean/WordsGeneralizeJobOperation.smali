.class public Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;
.super Ljava/lang/Object;
.source "WordsGeneralizeJobOperation.java"


# instance fields
.field public jobLevel:I

.field public userData:Ljava/lang/String;

.field public wordsGeneralize:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;-><init>()V

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;->wordsGeneralize:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;

    return-void
.end method
