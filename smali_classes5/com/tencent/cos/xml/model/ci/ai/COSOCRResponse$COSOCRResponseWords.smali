.class public Lcom/tencent/cos/xml/model/ci/ai/COSOCRResponse$COSOCRResponseWords;
.super Ljava/lang/Object;
.source "COSOCRResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/COSOCRResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "COSOCRResponseWords"
.end annotation


# instance fields
.field public character:Ljava/lang/String;

.field public confidence:I

.field public wordCoordPoint:Lcom/tencent/cos/xml/model/ci/ai/COSOCRResponse$COSOCRResponseWordCoordPoint;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
