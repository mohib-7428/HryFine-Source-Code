.class public Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse;
.super Ljava/lang/Object;
.source "PostSoundHoundResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseSongList;,
        Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseSoundHoundResult;,
        Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseOperation;,
        Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseJobsDetail;
    }
.end annotation


# instance fields
.field public jobsDetail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseJobsDetail;",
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
