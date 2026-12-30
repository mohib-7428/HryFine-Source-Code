.class Lme/panpf/sketch/zoom/block/CallbackHandler;
.super Landroid/os/Handler;
.source "CallbackHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;,
        Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;,
        Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;,
        Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "CallbackHandler"

.field private static final WHAT_DECODE_COMPLETED:I = 0x7d4

.field private static final WHAT_DECODE_FAILED:I = 0x7d5

.field private static final WHAT_INIT_COMPLETED:I = 0x7d2

.field private static final WHAT_INIT_FAILED:I = 0x7d3

.field private static final WHAT_RECYCLE_DECODE_THREAD:I = 0x7d1


# instance fields
.field private bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

.field private executorReference:Ljava/lang/ref/WeakReference;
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

    .line 48
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 49
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->executorReference:Ljava/lang/ref/WeakReference;

    .line 50
    iget-object p1, p2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {p1}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method private decodeCompleted(ILme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 168
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->executorReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    if-nez v0, :cond_0

    .line 170
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "CallbackHandler"

    const-string p4, "weak reference break. decodeCompleted. key: %d, block=%s"

    invoke-static {p2, p4, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 171
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-static {p3, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPoolForRegionDecoder(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    return-void

    .line 175
    :cond_0
    invoke-virtual {p2, p1}, Lme/panpf/sketch/zoom/block/Block;->isExpired(I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 176
    iget-object p1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {p1, p2, p3, p4}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->onDecodeCompleted(Lme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V

    goto :goto_0

    .line 178
    :cond_1
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-static {p3, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPoolForRegionDecoder(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 179
    iget-object p1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    new-instance p3, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 p4, 0x450

    invoke-direct {p3, p4}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-interface {p1, p2, p3}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->onDecodeError(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    :goto_0
    return-void
.end method

.method private decodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V
    .locals 1

    .line 185
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->executorReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    if-nez v0, :cond_0

    .line 187
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "CallbackHandler"

    const-string p3, "weak reference break. decodeError. key: %d, block=%s"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 191
    :cond_0
    iget-object p1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {p1, p2, p3}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->onDecodeError(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void
.end method

.method private initCompleted(Lme/panpf/sketch/zoom/block/ImageRegionDecoder;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V
    .locals 2

    .line 134
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->executorReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    .line 135
    const-string v1, "CallbackHandler"

    if-nez v0, :cond_0

    .line 136
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageUri()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "weak reference break. initCompleted. key: %d, imageUri: %s"

    invoke-static {v1, p3, p2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 137
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->recycle()V

    return-void

    .line 141
    :cond_0
    invoke-virtual {p4}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result p4

    if-eq p3, p4, :cond_1

    .line 143
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageUri()Ljava/lang/String;

    move-result-object p4

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "init key expired. initCompleted. key: %d. newKey: %d, imageUri: %s"

    invoke-static {v1, p3, p2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 144
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->recycle()V

    return-void

    .line 148
    :cond_1
    iget-object p3, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {p3, p2, p1}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->onInitCompleted(Ljava/lang/String;Lme/panpf/sketch/zoom/block/ImageRegionDecoder;)V

    return-void
.end method

.method private initError(Ljava/lang/Exception;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V
    .locals 2

    .line 152
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->executorReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    .line 153
    const-string v1, "CallbackHandler"

    if-nez v0, :cond_0

    .line 154
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "weak reference break. initError. key: %d, imageUri: %s"

    invoke-static {v1, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 158
    :cond_0
    invoke-virtual {p4}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result p4

    if-eq p3, p4, :cond_1

    .line 160
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p3, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "key expire. initError. key: %d. newKey: %d, imageUri: %s"

    invoke-static {v1, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 164
    :cond_1
    iget-object p3, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {p3, p2, p1}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->onInitError(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method private recycleDecodeThread()V
    .locals 1

    .line 90
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/CallbackHandler;->executorReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockExecutor;->recycleDecodeThread()V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancelDelayDestroyThread()V
    .locals 1

    const/16 v0, 0x7d1

    .line 100
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->removeMessages(I)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 55
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 72
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;

    .line 73
    iget p1, p1, Landroid/os/Message;->arg1:I

    iget-object v1, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;->block:Lme/panpf/sketch/zoom/block/Block;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;->exception:Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    invoke-direct {p0, p1, v1, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->decodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    goto :goto_0

    .line 68
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;

    .line 69
    iget p1, p1, Landroid/os/Message;->arg1:I

    iget-object v1, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;->block:Lme/panpf/sketch/zoom/block/Block;

    iget-object v2, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;->bitmap:Landroid/graphics/Bitmap;

    iget v0, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;->useTime:I

    invoke-direct {p0, p1, v1, v2, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->decodeCompleted(ILme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V

    goto :goto_0

    .line 64
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;

    .line 65
    iget-object v1, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;->exception:Ljava/lang/Exception;

    iget-object v2, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;->imageUrl:Ljava/lang/String;

    iget p1, p1, Landroid/os/Message;->arg1:I

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-direct {p0, v1, v2, p1, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->initError(Ljava/lang/Exception;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V

    goto :goto_0

    .line 60
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;

    .line 61
    iget-object v1, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;->imageRegionDecoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    iget-object v2, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;->imageUrl:Ljava/lang/String;

    iget p1, p1, Landroid/os/Message;->arg1:I

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-direct {p0, v1, v2, p1, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->initCompleted(Lme/panpf/sketch/zoom/block/ImageRegionDecoder;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V

    goto :goto_0

    .line 57
    :pswitch_4
    invoke-direct {p0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->recycleDecodeThread()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7d1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public postDecodeCompleted(ILme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V
    .locals 1

    const/16 v0, 0x7d4

    .line 119
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 120
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 121
    new-instance p1, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;

    invoke-direct {p1, p3, p2, p4}, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;-><init>(Landroid/graphics/Bitmap;Lme/panpf/sketch/zoom/block/Block;I)V

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 122
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V
    .locals 1

    const/16 v0, 0x7d5

    .line 126
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 127
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 128
    new-instance p1, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;

    invoke-direct {p1, p2, p3}, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;-><init>(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 129
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public postDelayRecycleDecodeThread()V
    .locals 3

    .line 83
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->cancelDelayDestroyThread()V

    const/16 v0, 0x7d1

    .line 85
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x7530

    .line 86
    invoke-virtual {p0, v0, v1, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public postInitCompleted(Lme/panpf/sketch/zoom/block/ImageRegionDecoder;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V
    .locals 1

    const/16 v0, 0x7d2

    .line 105
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 106
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 107
    new-instance p3, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;-><init>(Lme/panpf/sketch/zoom/block/ImageRegionDecoder;Ljava/lang/String;Lme/panpf/sketch/util/KeyCounter;)V

    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public postInitError(Ljava/lang/Exception;Ljava/lang/String;ILme/panpf/sketch/util/KeyCounter;)V
    .locals 1

    const/16 v0, 0x7d3

    .line 112
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/CallbackHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 113
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 114
    new-instance p3, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;

    invoke-direct {p3, p1, p2, p4}, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;-><init>(Ljava/lang/Exception;Ljava/lang/String;Lme/panpf/sketch/util/KeyCounter;)V

    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 115
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
