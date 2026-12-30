.class public Lcom/tencent/cos/xml/model/ci/ai/UpdateSpeechRecognitionTemplete;
.super Ljava/lang/Object;
.source "UpdateSpeechRecognitionTemplete.java"


# instance fields
.field public name:Ljava/lang/String;

.field public speechRecognition:Lcom/tencent/cos/xml/model/ci/common/SpeechRecognition;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "SpeechRecognition"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/UpdateSpeechRecognitionTemplete;->tag:Ljava/lang/String;

    return-void
.end method
