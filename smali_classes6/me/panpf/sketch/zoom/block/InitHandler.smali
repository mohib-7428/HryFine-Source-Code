.class Lme/panpf/sketch/zoom/block/InitHandler;
.super Landroid/os/Handler;
.source "InitHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "InitHandler"

.field private static final WHAT_INIT:I = 0x3ea


# instance fields
.field private reference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lme/panpf/sketch/zoom/block/BlockExecutor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/os/Looper;Lme/panpf/sketch/zoom/block/BlockExecutor;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 39
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/InitHandler;->reference:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private init(Lme/panpf/sketch/zoom/block/BlockExecutor;Ljava/lang/String;ZILme/panpf/sketch/util/KeyCounter;)V
    .locals 2

    .line 71
    const-string v0, "InitHandler"

    if-nez p1, :cond_0

    .line 72
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "weak reference break. key: %d, imageUri: %s"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 76
    :cond_0
    invoke-virtual {p5}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result v1

    if-eq p4, v1, :cond_1

    .line 78
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p3, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "init key expired. before init. key: %d, newKey: %d, imageUri: %s"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 84
    :cond_1
    :try_start_0
    iget-object v1, p1, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {v1}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2, p3}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->build(Landroid/content/Context;Ljava/lang/String;Z)Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    move-result-object p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p3, :cond_4

    .line 91
    invoke-virtual {p3}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->isReady()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 96
    :cond_2
    invoke-virtual {p5}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result v1

    if-eq p4, v1, :cond_3

    .line 98
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    filled-new-array {p1, p4, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "init key expired. after init. key: %d, newKey: %d, imageUri: %s"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 99
    invoke-virtual {p3}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->recycle()V

    return-void

    .line 103
    :cond_3
    iget-object p1, p1, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {p1, p3, p2, p4, p5}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postInitCompleted(Lme/panpf/sketch/zoom/block/ImageRegionDecoder;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V

    return-void

    .line 92
    :cond_4
    :goto_0
    iget-object p1, p1, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance p3, Ljava/lang/Exception;

    const-string v0, "decoder is null or not ready"

    invoke-direct {p3, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, p2, p4, p5}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postInitError(Ljava/lang/Exception;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V

    return-void

    :catch_0
    move-exception p3

    .line 86
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V

    .line 87
    iget-object p1, p1, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {p1, p3, p2, p4, p5}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postInitError(Ljava/lang/Exception;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V

    return-void
.end method


# virtual methods
.method public clean(Ljava/lang/String;)V
    .locals 2

    const v0, 0x100002

    .line 107
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    const-string v0, "clean. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "InitHandler"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    const/16 p1, 0x3ea

    .line 111
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/block/InitHandler;->removeMessages(I)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 44
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/InitHandler;->reference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    if-eqz v0, :cond_0

    .line 46
    iget-object v1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/block/CallbackHandler;->cancelDelayDestroyThread()V

    .line 49
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x3ea

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 51
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;

    .line 52
    iget-object v3, v1, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;->imageUri:Ljava/lang/String;

    iget-boolean v4, v1, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;->correctImageOrientationDisabled:Z

    iget v5, p1, Landroid/os/Message;->arg1:I

    iget-object v6, v1, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    move-object v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lme/panpf/sketch/zoom/block/InitHandler;->init(Lme/panpf/sketch/zoom/block/BlockExecutor;Ljava/lang/String;ZILme/panpf/sketch/util/KeyCounter;)V

    :goto_0
    if-eqz v0, :cond_2

    .line 57
    iget-object p1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDelayRecycleDecodeThread()V

    :cond_2
    return-void
.end method

.method public postInit(Ljava/lang/String;ZILme/panpf/sketch/util/KeyCounter;)V
    .locals 1

    const/16 v0, 0x3ea

    .line 62
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/InitHandler;->removeMessages(I)V

    .line 64
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/InitHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 65
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 66
    new-instance p3, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;-><init>(Ljava/lang/String;ZLme/panpf/sketch/util/KeyCounter;)V

    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 67
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
