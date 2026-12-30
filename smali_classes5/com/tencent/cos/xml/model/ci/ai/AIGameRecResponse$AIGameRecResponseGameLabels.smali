.class public Lcom/tencent/cos/xml/model/ci/ai/AIGameRecResponse$AIGameRecResponseGameLabels;
.super Ljava/lang/Object;
.source "AIGameRecResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/AIGameRecResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AIGameRecResponseGameLabels"
.end annotation


# instance fields
.field public confidence:I

.field public firstCategory:Ljava/lang/String;

.field public gameName:Ljava/lang/String;

.field public secondCategory:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
