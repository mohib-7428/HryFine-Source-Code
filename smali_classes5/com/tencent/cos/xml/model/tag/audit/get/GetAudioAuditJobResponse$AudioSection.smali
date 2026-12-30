.class public Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse$AudioSection;
.super Lcom/tencent/cos/xml/model/tag/audit/bean/AuditSection;
.source "GetAudioAuditJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/get/GetAudioAuditJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioSection"
.end annotation


# instance fields
.field public duration:I

.field public label:Ljava/lang/String;

.field public languageResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$Results;",
            ">;"
        }
    .end annotation
.end field

.field public offsetTime:I

.field public result:I

.field public subLabel:Ljava/lang/String;

.field public text:Ljava/lang/String;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditSection;-><init>()V

    return-void
.end method
