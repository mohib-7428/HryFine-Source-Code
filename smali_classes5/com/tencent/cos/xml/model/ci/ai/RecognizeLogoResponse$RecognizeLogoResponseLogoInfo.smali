.class public Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse$RecognizeLogoResponseLogoInfo;
.super Ljava/lang/Object;
.source "RecognizeLogoResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RecognizeLogoResponseLogoInfo"
.end annotation


# instance fields
.field public location:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/RecognizeLogoResponse$RecognizeLogoResponseLocation;",
            ">;"
        }
    .end annotation
.end field

.field public name:Ljava/lang/String;

.field public score:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
