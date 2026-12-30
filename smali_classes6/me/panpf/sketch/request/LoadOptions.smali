.class public Lme/panpf/sketch/request/LoadOptions;
.super Lme/panpf/sketch/request/DownloadOptions;
.source "LoadOptions.java"


# instance fields
.field private bitmapConfig:Landroid/graphics/Bitmap$Config;

.field private bitmapPoolDisabled:Z

.field private cacheProcessedImageInDisk:Z

.field private correctImageOrientationDisabled:Z

.field private decodeGifImage:Z

.field private inPreferQualityOverSpeed:Z

.field private lowQualityImage:Z

.field private maxSize:Lme/panpf/sketch/request/MaxSize;

.field private processor:Lme/panpf/sketch/process/ImageProcessor;

.field private resize:Lme/panpf/sketch/request/Resize;

.field private thumbnailMode:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 95
    invoke-direct {p0}, Lme/panpf/sketch/request/DownloadOptions;-><init>()V

    .line 96
    invoke-virtual {p0}, Lme/panpf/sketch/request/LoadOptions;->reset()V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/request/LoadOptions;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Lme/panpf/sketch/request/DownloadOptions;-><init>()V

    .line 101
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->copy(Lme/panpf/sketch/request/LoadOptions;)V

    return-void
.end method


# virtual methods
.method public copy(Lme/panpf/sketch/request/LoadOptions;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 416
    :cond_0
    invoke-super {p0, p1}, Lme/panpf/sketch/request/DownloadOptions;->copy(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 418
    iget-object v0, p1, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    .line 419
    iget-object v0, p1, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    .line 420
    iget-boolean v0, p1, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    .line 421
    iget-object v0, p1, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    .line 422
    iget-boolean v0, p1, Lme/panpf/sketch/request/LoadOptions;->decodeGifImage:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->decodeGifImage:Z

    .line 423
    iget-object v0, p1, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    .line 424
    iget-boolean v0, p1, Lme/panpf/sketch/request/LoadOptions;->inPreferQualityOverSpeed:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->inPreferQualityOverSpeed:Z

    .line 425
    iget-boolean v0, p1, Lme/panpf/sketch/request/LoadOptions;->thumbnailMode:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->thumbnailMode:Z

    .line 426
    iget-boolean v0, p1, Lme/panpf/sketch/request/LoadOptions;->cacheProcessedImageInDisk:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->cacheProcessedImageInDisk:Z

    .line 427
    iget-boolean v0, p1, Lme/panpf/sketch/request/LoadOptions;->bitmapPoolDisabled:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapPoolDisabled:Z

    .line 428
    iget-boolean p1, p1, Lme/panpf/sketch/request/LoadOptions;->correctImageOrientationDisabled:Z

    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->correctImageOrientationDisabled:Z

    return-void
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 273
    iget-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method public getMaxSize()Lme/panpf/sketch/request/MaxSize;
    .locals 1

    .line 129
    iget-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    return-object v0
.end method

.method public getProcessor()Lme/panpf/sketch/process/ImageProcessor;
    .locals 1

    .line 213
    iget-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    return-object v0
.end method

.method public getResize()Lme/panpf/sketch/request/Resize;
    .locals 1

    .line 164
    iget-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    return-object v0
.end method

.method public isBitmapPoolDisabled()Z
    .locals 1

    .line 354
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapPoolDisabled:Z

    return v0
.end method

.method public isCacheProcessedImageInDisk()Z
    .locals 1

    .line 335
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->cacheProcessedImageInDisk:Z

    return v0
.end method

.method public isCorrectImageOrientationDisabled()Z
    .locals 1

    .line 373
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->correctImageOrientationDisabled:Z

    return v0
.end method

.method public isDecodeGifImage()Z
    .locals 1

    .line 232
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->decodeGifImage:Z

    return v0
.end method

.method public isInPreferQualityOverSpeed()Z
    .locals 1

    .line 297
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->inPreferQualityOverSpeed:Z

    return v0
.end method

.method public isLowQualityImage()Z
    .locals 1

    .line 251
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    return v0
.end method

.method public isThumbnailMode()Z
    .locals 1

    .line 316
    iget-boolean v0, p0, Lme/panpf/sketch/request/LoadOptions;->thumbnailMode:Z

    return v0
.end method

.method public makeKey()Ljava/lang/String;
    .locals 4

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 435
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    const/16 v2, 0x2d

    if-eqz v1, :cond_1

    .line 436
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 437
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    invoke-virtual {v1}, Lme/panpf/sketch/request/MaxSize;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    if-eqz v1, :cond_4

    .line 440
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 441
    :cond_2
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    invoke-virtual {v1}, Lme/panpf/sketch/request/Resize;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->thumbnailMode:Z

    if-eqz v1, :cond_4

    .line 443
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 444
    :cond_3
    const-string v1, "thumbnailMode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 447
    :cond_4
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->correctImageOrientationDisabled:Z

    if-eqz v1, :cond_6

    .line 448
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 449
    :cond_5
    const-string v1, "ignoreOrientation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    :cond_6
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    if-eqz v1, :cond_8

    .line 452
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_7

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 453
    :cond_7
    const-string v1, "lowQuality"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    :cond_8
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->inPreferQualityOverSpeed:Z

    if-eqz v1, :cond_a

    .line 456
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_9

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 457
    :cond_9
    const-string v1, "preferQuality"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 459
    :cond_a
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->decodeGifImage:Z

    if-eqz v1, :cond_c

    .line 460
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 461
    :cond_b
    const-string v1, "gif"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    :cond_c
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    if-eqz v1, :cond_e

    .line 464
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 465
    :cond_d
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1}, Landroid/graphics/Bitmap$Config;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 467
    :cond_e
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    if-eqz v1, :cond_10

    .line 469
    invoke-interface {v1}, Lme/panpf/sketch/process/ImageProcessor;->getKey()Ljava/lang/String;

    move-result-object v1

    .line 470
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_10

    .line 471
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 472
    :cond_f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public makeStateImageKey()Ljava/lang/String;
    .locals 4

    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 482
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    const/16 v2, 0x2d

    if-eqz v1, :cond_1

    .line 483
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 484
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    invoke-virtual {v1}, Lme/panpf/sketch/request/Resize;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    :cond_1
    iget-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    if-eqz v1, :cond_3

    .line 487
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 488
    :cond_2
    const-string v1, "lowQuality"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    if-eqz v1, :cond_5

    .line 492
    invoke-interface {v1}, Lme/panpf/sketch/process/ImageProcessor;->getKey()Ljava/lang/String;

    move-result-object v1

    .line 493
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 494
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 495
    :cond_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 498
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 2

    .line 390
    invoke-super {p0}, Lme/panpf/sketch/request/DownloadOptions;->reset()V

    const/4 v0, 0x0

    .line 392
    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    .line 393
    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    const/4 v1, 0x0

    .line 394
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    .line 395
    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    .line 396
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->decodeGifImage:Z

    .line 397
    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    .line 398
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->inPreferQualityOverSpeed:Z

    .line 399
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->thumbnailMode:Z

    .line 400
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->cacheProcessedImageInDisk:Z

    .line 401
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapPoolDisabled:Z

    .line 402
    iput-boolean v1, p0, Lme/panpf/sketch/request/LoadOptions;->correctImageOrientationDisabled:Z

    return-void
.end method

.method public setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/LoadOptions;
    .locals 1

    .line 284
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    if-ne p1, v0, :cond_0

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isDisabledARGB4444()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 285
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 287
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapConfig:Landroid/graphics/Bitmap$Config;

    return-object p0
.end method

.method public setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 365
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->bitmapPoolDisabled:Z

    return-object p0
.end method

.method public bridge synthetic setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DownloadOptions;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    return-object p1
.end method

.method public setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 119
    invoke-super {p0, p1}, Lme/panpf/sketch/request/DownloadOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DownloadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/LoadOptions;

    return-object p1
.end method

.method public setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 346
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->cacheProcessedImageInDisk:Z

    return-object p0
.end method

.method public setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 384
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->correctImageOrientationDisabled:Z

    return-object p0
.end method

.method public setDecodeGifImage(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 243
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->decodeGifImage:Z

    return-object p0
.end method

.method public setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 308
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->inPreferQualityOverSpeed:Z

    return-object p0
.end method

.method public setLowQualityImage(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 262
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->lowQualityImage:Z

    return-object p0
.end method

.method public setMaxSize(II)Lme/panpf/sketch/request/LoadOptions;
    .locals 1

    .line 153
    new-instance v0, Lme/panpf/sketch/request/MaxSize;

    invoke-direct {v0, p1, p2}, Lme/panpf/sketch/request/MaxSize;-><init>(II)V

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    return-object p0
.end method

.method public setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 140
    iput-object p1, p0, Lme/panpf/sketch/request/LoadOptions;->maxSize:Lme/panpf/sketch/request/MaxSize;

    return-object p0
.end method

.method public setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 224
    iput-object p1, p0, Lme/panpf/sketch/request/LoadOptions;->processor:Lme/panpf/sketch/process/ImageProcessor;

    return-object p0
.end method

.method public bridge synthetic setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadOptions;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    return-object p1
.end method

.method public setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 110
    invoke-super {p0, p1}, Lme/panpf/sketch/request/DownloadOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/LoadOptions;

    return-object p1
.end method

.method public setResize(II)Lme/panpf/sketch/request/LoadOptions;
    .locals 1

    .line 188
    new-instance v0, Lme/panpf/sketch/request/Resize;

    invoke-direct {v0, p1, p2}, Lme/panpf/sketch/request/Resize;-><init>(II)V

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    return-object p0
.end method

.method public setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/LoadOptions;
    .locals 1

    .line 202
    new-instance v0, Lme/panpf/sketch/request/Resize;

    invoke-direct {v0, p1, p2, p3}, Lme/panpf/sketch/request/Resize;-><init>(IILandroid/widget/ImageView$ScaleType;)V

    iput-object v0, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    return-object p0
.end method

.method public setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 175
    iput-object p1, p0, Lme/panpf/sketch/request/LoadOptions;->resize:Lme/panpf/sketch/request/Resize;

    return-object p0
.end method

.method public setThumbnailMode(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 327
    iput-boolean p1, p0, Lme/panpf/sketch/request/LoadOptions;->thumbnailMode:Z

    return-object p0
.end method
