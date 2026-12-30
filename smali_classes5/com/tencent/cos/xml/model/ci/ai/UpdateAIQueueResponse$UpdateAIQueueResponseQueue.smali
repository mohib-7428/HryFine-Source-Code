.class public Lcom/tencent/cos/xml/model/ci/ai/UpdateAIQueueResponse$UpdateAIQueueResponseQueue;
.super Ljava/lang/Object;
.source "UpdateAIQueueResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/UpdateAIQueueResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UpdateAIQueueResponseQueue"
.end annotation


# instance fields
.field public category:Ljava/lang/String;

.field public createTime:Ljava/lang/String;

.field public maxConcurrent:I

.field public maxSize:I

.field public name:Ljava/lang/String;

.field public notifyConfig:Lcom/tencent/cos/xml/model/ci/common/NotifyConfig;

.field public queueId:Ljava/lang/String;

.field public state:Ljava/lang/String;

.field public updateTime:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
