.class public Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJobResponse$SubmitVoiceSeparateJobResponseOperation;
.super Ljava/lang/Object;
.source "SubmitVoiceSeparateJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmitVoiceSeparateJobResponseOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public mediaInfo:Lcom/tencent/cos/xml/model/tag/MediaInfo;

.field public mediaResult:Lcom/tencent/cos/xml/model/ci/common/MediaResult;

.field public output:Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$SubmitVoiceSeparateJobOutput;

.field public templateId:Ljava/lang/String;

.field public templateName:Ljava/lang/String;

.field public userData:Ljava/lang/String;

.field public voiceSeparate:Lcom/tencent/cos/xml/model/ci/media/SubmitVoiceSeparateJob$VoiceSeparate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
