.class public Lcom/tencent/cos/xml/model/ci/common/MediaResultOutputFile;
.super Ljava/lang/Object;
.source "MediaResultOutputFile.java"


# instance fields
.field public bucket:Ljava/lang/String;

.field public md5Info:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/common/MediaResultMd5Info;",
            ">;"
        }
    .end annotation
.end field

.field public objectName:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public region:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
