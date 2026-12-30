.class public Lcom/tencent/cos/xml/model/tag/DescribeMediaBucketsResult;
.super Ljava/lang/Object;
.source "DescribeMediaBucketsResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/DescribeMediaBucketsResult$MediaBucketList;
    }
.end annotation


# instance fields
.field public mediaBucketList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/DescribeMediaBucketsResult$MediaBucketList;",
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

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
