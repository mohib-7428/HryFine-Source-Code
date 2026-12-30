.class public Lcom/tencent/cos/xml/model/ci/common/MediaInfoStream;
.super Ljava/lang/Object;
.source "MediaInfoStream.java"


# instance fields
.field public audio:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/common/MediaInfoStreamAudio;",
            ">;"
        }
    .end annotation
.end field

.field public subtitle:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/common/MediaInfoStreamSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field public video:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/common/MediaInfoStreamVideo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
