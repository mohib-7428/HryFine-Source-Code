.class public Lcom/tencent/cos/xml/model/ci/ai/AIDetectPetResponse;
.super Ljava/lang/Object;
.source "AIDetectPetResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/AIDetectPetResponse$AIDetectPetResponseLocation;,
        Lcom/tencent/cos/xml/model/ci/ai/AIDetectPetResponse$AIDetectPetResponseResultInfo;
    }
.end annotation


# instance fields
.field public resultInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/AIDetectPetResponse$AIDetectPetResponseResultInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
