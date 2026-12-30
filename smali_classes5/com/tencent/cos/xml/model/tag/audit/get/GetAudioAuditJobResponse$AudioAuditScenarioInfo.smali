.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse$AudioAuditScenarioInfo;
.super Ljava/lang/Object;
.source "GetAudioAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioAuditScenarioInfo"
.end annotation


# instance fields
.field public category:Ljava/lang/String;

.field public hitFlag:I

.field public label:Ljava/lang/String;

.field public score:I

.field public subLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
