.class public Lcom/tencent/cos/xml/model/tag/DescribeDocProcessBuckets;
.super Ljava/lang/Object;
.source "DescribeDocProcessBuckets.java"


# instance fields
.field public docBucketList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/BucketDocumentPreviewState;",
            ">;"
        }
    .end annotation
.end field

.field public pageNumber:I

.field public pageSize:I

.field public requestId:Ljava/lang/String;

.field public totalCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
