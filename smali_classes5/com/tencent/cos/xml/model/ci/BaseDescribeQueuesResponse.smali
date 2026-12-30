.class public Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse;
.super Ljava/lang/Object;
.source "BaseDescribeQueuesResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse$QueueID;,
        Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse$NotifyConfig;,
        Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse$Queue;
    }
.end annotation


# instance fields
.field public nonExistPIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse$QueueID;",
            ">;"
        }
    .end annotation
.end field

.field public pageNumber:I

.field public pageSize:I

.field public queueList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse$Queue;",
            ">;"
        }
    .end annotation
.end field

.field public requestId:Ljava/lang/String;

.field public totalCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
