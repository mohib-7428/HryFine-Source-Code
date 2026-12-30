.class public Lcom/tencent/cos/xml/model/ci/ai/UpdateVoiceSeparateTemplete;
.super Ljava/lang/Object;
.source "UpdateVoiceSeparateTemplete.java"


# instance fields
.field public audioConfig:Lcom/tencent/cos/xml/model/ci/common/AudioConfig;

.field public audioMode:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "VoiceSeparate"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/UpdateVoiceSeparateTemplete;->tag:Ljava/lang/String;

    return-void
.end method
