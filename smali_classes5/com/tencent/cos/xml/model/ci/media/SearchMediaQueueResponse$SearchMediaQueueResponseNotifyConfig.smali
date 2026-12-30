.class public Lcom/tencent/cos/xml/model/ci/media/SearchMediaQueueResponse$SearchMediaQueueResponseNotifyConfig;
.super Ljava/lang/Object;
.source "SearchMediaQueueResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SearchMediaQueueResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SearchMediaQueueResponseNotifyConfig"
.end annotation


# instance fields
.field public event:Ljava/lang/String;

.field public resultFormat:Ljava/lang/String;

.field public state:Ljava/lang/String;

.field public type:Ljava/lang/String;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
