.class Lme/panpf/sketch/viewfun/ViewFunctions;
.super Ljava/lang/Object;
.source "ViewFunctions.java"


# instance fields
.field clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

.field clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

.field recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

.field requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

.field showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

.field showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

.field showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

.field showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

.field zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;


# direct methods
.method constructor <init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lme/panpf/sketch/viewfun/RequestFunction;

    invoke-direct {v0, p1}, Lme/panpf/sketch/viewfun/RequestFunction;-><init>(Lme/panpf/sketch/SketchView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    .line 45
    new-instance v0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    invoke-direct {v0, p1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;-><init>(Lme/panpf/sketch/SketchView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    return-void
.end method


# virtual methods
.method onAttachedToWindow()V
    .locals 1

    .line 49
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/RequestFunction;->onAttachedToWindow()V

    .line 52
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v0, :cond_1

    .line 53
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onAttachedToWindow()V

    .line 55
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v0, :cond_2

    .line 56
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onAttachedToWindow()V

    .line 58
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v0, :cond_3

    .line 59
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onAttachedToWindow()V

    .line 61
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v0, :cond_4

    .line 62
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onAttachedToWindow()V

    .line 64
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_5

    .line 65
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onAttachedToWindow()V

    .line 67
    :cond_5
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v0, :cond_6

    .line 68
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onAttachedToWindow()V

    .line 70
    :cond_6
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_7

    .line 71
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onAttachedToWindow()V

    .line 73
    :cond_7
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v0, :cond_8

    .line 74
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onAttachedToWindow()V

    :cond_8
    return-void
.end method

.method onDetachedFromWindow()Z
    .locals 2

    .line 247
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_0

    .line 249
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/RequestFunction;->onDetachedFromWindow()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 251
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_1

    .line 252
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 254
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_2

    .line 255
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 257
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_3

    .line 258
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 260
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_4

    .line 261
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 263
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v1, :cond_5

    .line 264
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 266
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_6

    .line 267
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 269
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 270
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    .line 272
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 273
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDetachedFromWindow()Z

    move-result v1

    or-int/2addr v0, v1

    :cond_8
    return v0
.end method

.method onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z
    .locals 2

    .line 437
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    .line 439
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 441
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_1

    .line 442
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 444
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_2

    .line 445
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 447
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_3

    .line 448
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 450
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_4

    .line 451
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 453
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v1, :cond_5

    .line 454
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/RequestFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 456
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_6

    .line 457
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 459
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 460
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 462
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 463
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_8
    return v0
.end method

.method onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z
    .locals 2

    .line 361
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    .line 363
    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 365
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_1

    .line 366
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 368
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_2

    .line 369
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 371
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_3

    .line 372
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 374
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_4

    .line 375
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 377
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v1, :cond_5

    .line 378
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/RequestFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 380
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_6

    .line 381
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 383
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 384
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 386
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 387
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_8
    return v0
.end method

.method onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z
    .locals 2

    .line 399
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    .line 401
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 403
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_1

    .line 404
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 406
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_2

    .line 407
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 409
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_3

    .line 410
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 412
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_4

    .line 413
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 415
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v1, :cond_5

    .line 416
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/RequestFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 418
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_6

    .line 419
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 421
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 422
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 424
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 425
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_8
    return v0
.end method

.method onDisplayStarted()Z
    .locals 2

    .line 323
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    .line 325
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDisplayStarted()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 327
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_1

    .line 328
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 330
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_2

    .line 331
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 333
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_3

    .line 334
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 336
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_4

    .line 337
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 339
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v1, :cond_5

    .line 340
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/RequestFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 342
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_6

    .line 343
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 345
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 346
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    .line 348
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 349
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDisplayStarted()Z

    move-result v1

    or-int/2addr v0, v1

    :cond_8
    return v0
.end method

.method onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 139
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 142
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v0, :cond_1

    .line 143
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 145
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v0, :cond_2

    .line 146
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 148
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_3

    .line 149
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 151
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v0, :cond_4

    .line 152
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 154
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v0, :cond_5

    .line 155
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 157
    :cond_5
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_6

    .line 158
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/RequestFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 160
    :cond_6
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v0, :cond_7

    .line 161
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDraw(Landroid/graphics/Canvas;)V

    .line 163
    :cond_7
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v0, :cond_8

    .line 164
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDraw(Landroid/graphics/Canvas;)V

    :cond_8
    return-void
.end method

.method onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z
    .locals 2

    .line 209
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_0

    .line 211
    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/viewfun/RequestFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 213
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_1

    .line 214
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 216
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v1, :cond_2

    .line 217
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 219
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_3

    .line 220
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 222
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_4

    .line 223
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 225
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_5

    .line 226
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 228
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_6

    .line 229
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 231
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 232
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 234
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 235
    invoke-virtual {v1, p1, p2, p3}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_8
    return v0
.end method

.method onLayout(ZIIII)V
    .locals 13

    move-object v0, p0

    .line 79
    iget-object v1, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v1, :cond_0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    .line 80
    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onLayout(ZIIII)V

    .line 82
    :cond_0
    iget-object v2, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v2, :cond_1

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    .line 83
    invoke-virtual/range {v2 .. v7}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onLayout(ZIIII)V

    .line 85
    :cond_1
    iget-object v3, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v3, :cond_2

    move v4, p1

    move v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    .line 86
    invoke-virtual/range {v3 .. v8}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onLayout(ZIIII)V

    .line 88
    :cond_2
    iget-object v4, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v4, :cond_3

    move v5, p1

    move v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    .line 89
    invoke-virtual/range {v4 .. v9}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onLayout(ZIIII)V

    .line 91
    :cond_3
    iget-object v5, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v5, :cond_4

    move v6, p1

    move v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    .line 92
    invoke-virtual/range {v5 .. v10}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onLayout(ZIIII)V

    .line 94
    :cond_4
    iget-object v6, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v6, :cond_5

    move v7, p1

    move v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, p5

    .line 95
    invoke-virtual/range {v6 .. v11}, Lme/panpf/sketch/viewfun/RequestFunction;->onLayout(ZIIII)V

    .line 97
    :cond_5
    iget-object v7, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v7, :cond_6

    move v8, p1

    move v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    .line 98
    invoke-virtual/range {v7 .. v12}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onLayout(ZIIII)V

    .line 100
    :cond_6
    iget-object v1, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    .line 101
    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onLayout(ZIIII)V

    .line 103
    :cond_7
    iget-object v2, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v2, :cond_8

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    .line 104
    invoke-virtual/range {v2 .. v7}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onLayout(ZIIII)V

    :cond_8
    return-void
.end method

.method onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z
    .locals 2

    .line 285
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_0

    .line 287
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/RequestFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 289
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_1

    .line 290
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 292
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_2

    .line 293
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 295
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_3

    .line 296
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 298
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_4

    .line 299
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 301
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v1, :cond_5

    .line 302
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 304
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_6

    .line 305
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 307
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 308
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 310
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 311
    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_8
    return v0
.end method

.method onSizeChanged(IIII)V
    .locals 1

    .line 109
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/RequestFunction;->onSizeChanged(IIII)V

    .line 112
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v0, :cond_1

    .line 113
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onSizeChanged(IIII)V

    .line 115
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v0, :cond_2

    .line 116
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onSizeChanged(IIII)V

    .line 118
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v0, :cond_3

    .line 119
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onSizeChanged(IIII)V

    .line 121
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v0, :cond_4

    .line 122
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onSizeChanged(IIII)V

    .line 124
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_5

    .line 125
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onSizeChanged(IIII)V

    .line 127
    :cond_5
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v0, :cond_6

    .line 128
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onSizeChanged(IIII)V

    .line 130
    :cond_6
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_7

    .line 131
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onSizeChanged(IIII)V

    .line 133
    :cond_7
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v0, :cond_8

    .line 134
    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onSizeChanged(IIII)V

    :cond_8
    return-void
.end method

.method onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 172
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 175
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 178
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 181
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 184
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    .line 187
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v0, :cond_5

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/RequestFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    .line 190
    :cond_5
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v0, :cond_6

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    return v1

    .line 193
    :cond_6
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_7

    return v1

    .line 197
    :cond_7
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_8

    return v1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method onUpdateDownloadProgress(II)Z
    .locals 2

    .line 475
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    .line 477
    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onUpdateDownloadProgress(II)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 479
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v1, :cond_1

    .line 480
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 482
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v1, :cond_2

    .line 483
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 485
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v1, :cond_3

    .line 486
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 488
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v1, :cond_4

    .line 489
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 491
    :cond_4
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    if-eqz v1, :cond_5

    .line 492
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/RequestFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 494
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->recyclerCompatFunction:Lme/panpf/sketch/viewfun/RecyclerCompatFunction;

    if-eqz v1, :cond_6

    .line 495
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 497
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v1, :cond_7

    .line 498
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onUpdateDownloadProgress(II)Z

    move-result v1

    or-int/2addr v0, v1

    .line 500
    :cond_7
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v1, :cond_8

    .line 501
    invoke-virtual {v1, p1, p2}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->onUpdateDownloadProgress(II)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_8
    return v0
.end method
