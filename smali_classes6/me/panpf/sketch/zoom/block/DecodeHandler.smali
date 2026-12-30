.class public Lme/panpf/sketch/zoom/block/DecodeHandler;
.super Landroid/os/Handler;
.source "DecodeHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "DecodeHandler"

.field private static final WHAT_DECODE:I = 0x3e9


# instance fields
.field private bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

.field private disableInBitmap:Z

.field private errorTracker:Lme/panpf/sketch/ErrorTracker;

.field private orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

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

    .line 54
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 55
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/DecodeHandler;->reference:Ljava/lang/ref/WeakReference;

    .line 57
    iget-object p1, p2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {p1}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    .line 58
    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p2

    iput-object p2, p0, Lme/panpf/sketch/zoom/block/DecodeHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    .line 59
    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object p2

    iput-object p2, p0, Lme/panpf/sketch/zoom/block/DecodeHandler;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    .line 60
    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getOrientationCorrector()Lme/panpf/sketch/decode/ImageOrientationCorrector;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/DecodeHandler;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    return-void
.end method

.method private decode(Lme/panpf/sketch/zoom/block/BlockExecutor;ILme/panpf/sketch/zoom/block/Block;)V
    .locals 24

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    if-nez v2, :cond_0

    .line 90
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "DecodeHandler"

    const-string v3, "weak reference break. key: %d, block=%s"

    invoke-static {v2, v3, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 94
    :cond_0
    invoke-virtual {v4, v3}, Lme/panpf/sketch/zoom/block/Block;->isExpired(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 95
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x44e

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void

    .line 99
    :cond_1
    invoke-virtual/range {p3 .. p3}, Lme/panpf/sketch/zoom/block/Block;->isDecodeParamEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 100
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x451

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void

    .line 104
    :cond_2
    iget-object v5, v4, Lme/panpf/sketch/zoom/block/Block;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    if-eqz v5, :cond_e

    .line 105
    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->isReady()Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_4

    .line 110
    :cond_3
    new-instance v12, Landroid/graphics/Rect;

    iget-object v0, v4, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    invoke-direct {v12, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 111
    iget v0, v4, Lme/panpf/sketch/zoom/block/Block;->inSampleSize:I

    .line 114
    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v6

    .line 115
    iget-object v7, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    iget v8, v6, Landroid/graphics/Point;->x:I

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getExifOrientation()I

    move-result v9

    invoke-virtual {v7, v12, v8, v6, v9}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->reverseRotate(Landroid/graphics/Rect;III)V

    .line 117
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 118
    iput v0, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 119
    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageType()Lme/panpf/sketch/decode/ImageType;

    move-result-object v0

    if-eqz v0, :cond_4

    const/4 v7, 0x0

    .line 121
    invoke-virtual {v0, v7}, Lme/panpf/sketch/decode/ImageType;->getConfig(Z)Landroid/graphics/Bitmap$Config;

    move-result-object v0

    iput-object v0, v6, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 124
    :cond_4
    iget-boolean v0, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->disableInBitmap:Z

    if-nez v0, :cond_5

    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmapForRegionDecoder()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 125
    iget-object v0, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-static {v6, v12, v0}, Lme/panpf/sketch/cache/BitmapPoolUtils;->setInBitmapFromPoolForRegionDecoder(Landroid/graphics/BitmapFactory$Options;Landroid/graphics/Rect;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 128
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    .line 131
    :try_start_0
    invoke-virtual {v5, v12, v6}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    move-object v11, v0

    .line 133
    invoke-virtual {v11}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x1

    .line 135
    invoke-static {v11, v6, v0}, Lme/panpf/sketch/decode/ImageDecodeUtils;->isInBitmapDecodeError(Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 136
    iput-boolean v0, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->disableInBitmap:Z

    .line 138
    iget-object v13, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    iget-object v14, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageUri()Ljava/lang/String;

    move-result-object v15

    .line 139
    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Point;->y:I

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageType()Lme/panpf/sketch/decode/ImageType;

    move-result-object v8

    invoke-virtual {v8}, Lme/panpf/sketch/decode/ImageType;->getMimeType()Ljava/lang/String;

    move-result-object v18

    const/16 v21, 0x1

    move/from16 v16, v0

    move/from16 v17, v7

    move-object/from16 v19, v11

    move-object/from16 v20, v6

    .line 138
    invoke-static/range {v13 .. v21}, Lme/panpf/sketch/decode/ImageDecodeUtils;->recycleInBitmapOnDecodeError(Lme/panpf/sketch/ErrorTracker;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/BitmapFactory$Options;Z)V

    .line 142
    :try_start_1
    invoke-virtual {v5, v12, v6}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v6, v0

    .line 144
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 146
    :cond_6
    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Point;->y:I

    invoke-static {v11, v0, v7, v12}, Lme/panpf/sketch/decode/ImageDecodeUtils;->isSrcRectDecodeError(Ljava/lang/Throwable;IILandroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 147
    iget-object v0, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->errorTracker:Lme/panpf/sketch/ErrorTracker;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageUri()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Point;->x:I

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Point;->y:I

    .line 148
    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageType()Lme/panpf/sketch/decode/ImageType;

    move-result-object v10

    invoke-virtual {v10}, Lme/panpf/sketch/decode/ImageType;->getMimeType()Ljava/lang/String;

    move-result-object v10

    iget v13, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    move-object v6, v0

    .line 147
    invoke-virtual/range {v6 .. v13}, Lme/panpf/sketch/ErrorTracker;->onDecodeRegionError(Ljava/lang/String;IILjava/lang/String;Ljava/lang/Throwable;Landroid/graphics/Rect;I)V

    :cond_7
    :goto_0
    const/4 v0, 0x0

    .line 152
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long v6, v6, v22

    long-to-int v6, v6

    if-eqz v0, :cond_d

    .line 154
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_3

    .line 159
    :cond_8
    invoke-virtual {v4, v3}, Lme/panpf/sketch/zoom/block/Block;->isExpired(I)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 160
    iget-object v5, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callback:Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;

    invoke-interface {v5}, Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v5

    invoke-virtual {v5}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v5

    invoke-virtual {v5}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v5

    invoke-static {v0, v5}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPoolForRegionDecoder(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 161
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x44f

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void

    .line 166
    :cond_9
    iget-object v7, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->orientationCorrector:Lme/panpf/sketch/decode/ImageOrientationCorrector;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getExifOrientation()I

    move-result v5

    iget-object v8, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-virtual {v7, v0, v5, v8}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->rotate(Landroid/graphics/Bitmap;ILme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_b

    if-eq v5, v0, :cond_b

    .line 168
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v7

    if-nez v7, :cond_a

    .line 169
    iget-object v7, v1, Lme/panpf/sketch/zoom/block/DecodeHandler;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-static {v0, v7}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    move-object v0, v5

    goto :goto_2

    .line 172
    :cond_a
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x453

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void

    .line 177
    :cond_b
    :goto_2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 178
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x44c

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void

    .line 182
    :cond_c
    iget-object v2, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {v2, v3, v4, v0, v6}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeCompleted(ILme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V

    return-void

    .line 155
    :cond_d
    :goto_3
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x44d

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void

    .line 106
    :cond_e
    :goto_4
    iget-object v0, v2, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    new-instance v2, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    const/16 v5, 0x452

    invoke-direct {v2, v5}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;-><init>(I)V

    invoke-virtual {v0, v3, v4, v2}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDecodeError(ILme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V

    return-void
.end method


# virtual methods
.method public clean(Ljava/lang/String;)V
    .locals 2

    const v0, 0x100002

    .line 186
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    const-string v0, "clean. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "DecodeHandler"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    const/16 p1, 0x3e9

    .line 190
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/block/DecodeHandler;->removeMessages(I)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 65
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/DecodeHandler;->reference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/BlockExecutor;

    if-eqz v0, :cond_0

    .line 67
    iget-object v1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/block/CallbackHandler;->cancelDelayDestroyThread()V

    .line 70
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x3e9

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 72
    :cond_1
    iget v1, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lme/panpf/sketch/zoom/block/Block;

    invoke-direct {p0, v0, v1, p1}, Lme/panpf/sketch/zoom/block/DecodeHandler;->decode(Lme/panpf/sketch/zoom/block/BlockExecutor;ILme/panpf/sketch/zoom/block/Block;)V

    :goto_0
    if-eqz v0, :cond_2

    .line 77
    iget-object p1, v0, Lme/panpf/sketch/zoom/block/BlockExecutor;->callbackHandler:Lme/panpf/sketch/zoom/block/CallbackHandler;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/CallbackHandler;->postDelayRecycleDecodeThread()V

    :cond_2
    return-void
.end method

.method public postDecode(ILme/panpf/sketch/zoom/block/Block;)V
    .locals 1

    const/16 v0, 0x3e9

    .line 82
    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/DecodeHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 83
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 84
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 85
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
