.class public Lcom/tencent/cos/xml/model/tag/DescribeMediaBucketsResult$MediaBucketList;
.super Ljava/lang/Object;
.source "DescribeMediaBucketsResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/DescribeMediaBucketsResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaBucketList"
.end annotation


# instance fields
.field public bucketId:Ljava/lang/String;

.field public createTime:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public region:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
