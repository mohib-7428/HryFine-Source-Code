.class public Lcom/tencent/cos/xml/model/ci/media/TemplateConcat;
.super Ljava/lang/Object;
.source "TemplateConcat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatSceneChangeInfo;,
        Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatConcatFragment;,
        Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatContainer;,
        Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatVideo;,
        Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatAudio;,
        Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatConcatTemplate;
    }
.end annotation


# instance fields
.field public concatTemplate:Lcom/tencent/cos/xml/model/ci/media/TemplateConcat$TemplateConcatConcatTemplate;

.field public name:Ljava/lang/String;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const-string v0, "Concat"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateConcat;->tag:Ljava/lang/String;

    return-void
.end method
