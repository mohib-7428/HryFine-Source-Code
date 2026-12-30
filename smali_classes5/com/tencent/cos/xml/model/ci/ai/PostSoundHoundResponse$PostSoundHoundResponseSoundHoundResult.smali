.class public Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseSoundHoundResult;
.super Ljava/lang/Object;
.source "PostSoundHoundResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PostSoundHoundResponseSoundHoundResult"
.end annotation


# instance fields
.field public songList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseSongList;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
