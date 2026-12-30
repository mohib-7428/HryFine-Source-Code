.class public Lcom/tencent/cos/xml/model/ci/ai/GetAIQueueResponse$GetAIQueueResponseQueueList;
.super Ljava/lang/Object;
.source "GetAIQueueResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/GetAIQueueResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GetAIQueueResponseQueueList"
.end annotation


# instance fields
.field public category:Ljava/lang/String;

.field public createTime:Ljava/lang/String;

.field public maxConcurrent:I

.field public maxSize:I

.field public name:Ljava/lang/String;

.field public notifyConfig:Lcom/tencent/cos/xml/model/ci/ai/GetAIQueueResponse$GetAIQueueResponseNotifyConfig;

.field public queueId:Ljava/lang/String;

.field public state:Ljava/lang/String;

.field public updateTime:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
