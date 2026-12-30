.class public Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse$NotifyConfig;
.super Ljava/lang/Object;
.source "BaseDescribeQueuesResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NotifyConfig"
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

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
