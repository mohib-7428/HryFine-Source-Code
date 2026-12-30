.class public Lcom/tencent/cos/xml/model/ci/ai/PostVoiceSynthesisResponse;
.super Ljava/lang/Object;
.source "PostVoiceSynthesisResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/PostVoiceSynthesisResponse$PostVoiceSynthesisResponseOperation;,
        Lcom/tencent/cos/xml/model/ci/ai/PostVoiceSynthesisResponse$PostVoiceSynthesisResponseJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/PostVoiceSynthesisResponse$PostVoiceSynthesisResponseJobsDetail;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
