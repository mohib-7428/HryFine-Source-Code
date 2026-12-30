.class Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;
.super Landroid/os/Handler;
.source "FileChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/qcloud/core/logger/channel/FileChannel;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/qcloud/core/logger/channel/FileChannel;


# direct methods
.method constructor <init>(Lcom/tencent/qcloud/core/logger/channel/FileChannel;Landroid/os/Looper;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;->this$0:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 105
    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;->this$0:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-static {p1}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->access$100(Lcom/tencent/qcloud/core/logger/channel/FileChannel;)V

    goto :goto_0

    .line 107
    :cond_1
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;->this$0:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-static {p1}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->access$000(Lcom/tencent/qcloud/core/logger/channel/FileChannel;)V

    const/4 p1, 0x0

    const-wide/16 v0, 0x2710

    .line 108
    invoke-virtual {p0, p1, v0, v1}, Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;->sendEmptyMessageDelayed(IJ)Z

    :goto_0
    return-void
.end method
