.class public Lcom/tencent/cos/xml/model/ci/media/TemplateVoiceSeparate;
.super Ljava/lang/Object;
.source "TemplateVoiceSeparate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/media/TemplateVoiceSeparate$AudioConfig;
    }
.end annotation


# instance fields
.field public audioConfig:Lcom/tencent/cos/xml/model/ci/media/TemplateVoiceSeparate$AudioConfig;

.field public audioMode:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "VoiceSeparate"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/TemplateVoiceSeparate;->tag:Ljava/lang/String;

    return-void
.end method
