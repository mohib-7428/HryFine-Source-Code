.class public Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo$Results;
.super Ljava/lang/Object;
.source "TextAuditScenarioInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/bean/TextAuditScenarioInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Results"
.end annotation


# instance fields
.field public endTime:I

.field public label:Ljava/lang/String;

.field public score:I

.field public startTime:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
