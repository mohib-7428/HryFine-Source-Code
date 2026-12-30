.class public Lcom/tencent/cos/xml/model/tag/audit/bean/ImageAuditScenarioInfo$ObjectResults;
.super Ljava/lang/Object;
.source "ImageAuditScenarioInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/bean/ImageAuditScenarioInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ObjectResults"
.end annotation


# instance fields
.field public location:Lcom/tencent/cos/xml/model/tag/audit/bean/AuditOcrLocation;

.field public name:Ljava/lang/String;

.field public subLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
