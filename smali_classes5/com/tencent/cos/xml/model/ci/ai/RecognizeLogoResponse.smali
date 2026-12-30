.class public Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse;
.super Ljava/lang/Object;
.source "RecognizeLogoResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse$RecognizeLogoResponseLocation;,
        Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse$RecognizeLogoResponseLogoInfo;
    }
.end annotation


# instance fields
.field public logoInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse$RecognizeLogoResponseLogoInfo;",
            ">;"
        }
    .end annotation
.end field

.field public status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
