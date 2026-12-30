.class public Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo;
.super Ljava/lang/Object;
.source "TextAuditScenarioInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$Results;,
        Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$LibResults;
    }
.end annotation


# instance fields
.field public category:Ljava/lang/String;

.field public hitFlag:I

.field public keywords:Ljava/lang/String;

.field public libResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$LibResults;",
            ">;"
        }
    .end annotation
.end field

.field public recognitionResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$Results;",
            ">;"
        }
    .end annotation
.end field

.field public score:I

.field public speakerResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$Results;",
            ">;"
        }
    .end annotation
.end field

.field public subLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
