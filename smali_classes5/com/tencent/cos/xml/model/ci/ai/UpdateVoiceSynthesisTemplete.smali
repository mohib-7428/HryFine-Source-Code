.class public Lcom/tencent/cos/xml/model/ci/ai/UpdateVoiceSynthesisTemplete;
.super Ljava/lang/Object;
.source "UpdateVoiceSynthesisTemplete.java"


# instance fields
.field public codec:Ljava/lang/String;

.field public emotion:Ljava/lang/String;

.field public mode:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public speed:Ljava/lang/String;

.field public tag:Ljava/lang/String;

.field public voiceType:Ljava/lang/String;

.field public volume:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "Tts"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/UpdateVoiceSynthesisTemplete;->tag:Ljava/lang/String;

    return-void
.end method
