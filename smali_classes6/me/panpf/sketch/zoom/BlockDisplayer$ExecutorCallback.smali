.class Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;
.super Ljava/lang/Object;
.source "BlockDisplayer.java"

# interfaces
.implements Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/BlockDisplayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExecutorCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/zoom/BlockDisplayer;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/zoom/BlockDisplayer;)V
    .locals 0

    .line 507
    iput-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/zoom/BlockDisplayer;Lme/panpf/sketch/zoom/BlockDisplayer$1;)V
    .locals 0

    .line 507
    invoke-direct {p0, p1}, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;-><init>(Lme/panpf/sketch/zoom/BlockDisplayer;)V

    return-void
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .locals 1

    .line 511
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$100(Lme/panpf/sketch/zoom/BlockDisplayer;)Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public onDecodeCompleted(Lme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 538
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$200(Lme/panpf/sketch/zoom/BlockDisplayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 539
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "BlockDisplayer"

    const-string v0, "stop running. decodeCompleted. block=%s"

    invoke-static {p3, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 540
    iget-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$100(Lme/panpf/sketch/zoom/BlockDisplayer;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    invoke-static {p2, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPoolForRegionDecoder(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    return-void

    .line 544
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$400(Lme/panpf/sketch/zoom/BlockDisplayer;)Lme/panpf/sketch/zoom/block/BlockManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/zoom/block/BlockManager;->decodeCompleted(Lme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V

    return-void
.end method

.method public onDecodeError(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V
    .locals 1

    .line 549
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$200(Lme/panpf/sketch/zoom/BlockDisplayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 550
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "BlockDisplayer"

    const-string v0, "stop running. decodeError. block=%s"

    invoke-static {p2, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 554
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$400(Lme/panpf/sketch/zoom/BlockDisplayer;)Lme/panpf/sketch/zoom/block/BlockManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/zoom/block/BlockManager;->decodeError(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void
.end method

.method public onInitCompleted(Ljava/lang/String;Lme/panpf/sketch/zoom/block/ImageRegionDecoder;)V
    .locals 1

    .line 516
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$200(Lme/panpf/sketch/zoom/BlockDisplayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 517
    const-string p2, "stop running. initCompleted. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "BlockDisplayer"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 521
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$300(Lme/panpf/sketch/zoom/BlockDisplayer;)Lme/panpf/sketch/zoom/block/BlockDecoder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/zoom/block/BlockDecoder;->initCompleted(Ljava/lang/String;Lme/panpf/sketch/zoom/block/ImageRegionDecoder;)V

    .line 523
    iget-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->onMatrixChanged()V

    return-void
.end method

.method public onInitError(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 1

    .line 528
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$200(Lme/panpf/sketch/zoom/BlockDisplayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 529
    const-string p2, "stop running. initError. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "BlockDisplayer"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 533
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;->this$0:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-static {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->access$300(Lme/panpf/sketch/zoom/BlockDisplayer;)Lme/panpf/sketch/zoom/block/BlockDecoder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/zoom/block/BlockDecoder;->initError(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method
