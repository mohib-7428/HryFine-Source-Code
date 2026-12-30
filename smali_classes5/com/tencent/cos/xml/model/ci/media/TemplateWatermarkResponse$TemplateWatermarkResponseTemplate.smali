.class public Lcom/tencent/cos/xml/model/ci/media/TemplateWatermarkResponse$TemplateWatermarkResponseTemplate;
.super Ljava/lang/Object;
.source "TemplateWatermarkResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/TemplateWatermarkResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TemplateWatermarkResponseTemplate"
.end annotation


# instance fields
.field public bucketId:Ljava/lang/String;

.field public category:Ljava/lang/String;

.field public createTime:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public tag:Ljava/lang/String;

.field public templateId:Ljava/lang/String;

.field public updateTime:Ljava/lang/String;

.field public watermark:Lcom/tencent/cos/xml/model/ci/media/TemplateWatermark$Watermark;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
