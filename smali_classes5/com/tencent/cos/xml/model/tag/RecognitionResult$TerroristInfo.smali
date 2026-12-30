.class public Lcom/tencent/cos/xml/model/tag/RecognitionResult$TerroristInfo;
.super Ljava/lang/Object;
.source "RecognitionResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/RecognitionResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TerroristInfo"
.end annotation


# instance fields
.field public category:Ljava/lang/String;

.field public code:I

.field public hitFlag:I

.field public label:Ljava/lang/String;

.field public libResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/bean/AuditLibResults;",
            ">;"
        }
    .end annotation
.end field

.field public msg:Ljava/lang/String;

.field public ocrResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/audit/bean/AuditOcrResults;",
            ">;"
        }
    .end annotation
.end field

.field public score:I

.field public subLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
