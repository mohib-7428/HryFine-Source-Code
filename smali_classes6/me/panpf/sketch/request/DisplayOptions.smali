.class public Lme/panpf/sketch/request/DisplayOptions;
.super Lme/panpf/sketch/request/LoadOptions;
.source "DisplayOptions.java"


# instance fields
.field private cacheInMemoryDisabled:Z

.field private displayer:Lme/panpf/sketch/display/ImageDisplayer;

.field private errorImage:Lme/panpf/sketch/state/StateImage;

.field private loadingImage:Lme/panpf/sketch/state/StateImage;

.field private pauseDownloadImage:Lme/panpf/sketch/state/StateImage;

.field private shapeSize:Lme/panpf/sketch/request/ShapeSize;

.field private shaper:Lme/panpf/sketch/shaper/ImageShaper;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Lme/panpf/sketch/request/LoadOptions;-><init>()V

    .line 74
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayOptions;->reset()V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/request/DisplayOptions;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lme/panpf/sketch/request/LoadOptions;-><init>()V

    .line 78
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->copy(Lme/panpf/sketch/request/DisplayOptions;)V

    return-void
.end method


# virtual methods
.method public copy(Lme/panpf/sketch/request/DisplayOptions;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 465
    :cond_0
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->copy(Lme/panpf/sketch/request/LoadOptions;)V

    .line 467
    iget-boolean v0, p1, Lme/panpf/sketch/request/DisplayOptions;->cacheInMemoryDisabled:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/DisplayOptions;->cacheInMemoryDisabled:Z

    .line 468
    iget-object v0, p1, Lme/panpf/sketch/request/DisplayOptions;->displayer:Lme/panpf/sketch/display/ImageDisplayer;

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->displayer:Lme/panpf/sketch/display/ImageDisplayer;

    .line 469
    iget-object v0, p1, Lme/panpf/sketch/request/DisplayOptions;->loadingImage:Lme/panpf/sketch/state/StateImage;

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->loadingImage:Lme/panpf/sketch/state/StateImage;

    .line 470
    iget-object v0, p1, Lme/panpf/sketch/request/DisplayOptions;->errorImage:Lme/panpf/sketch/state/StateImage;

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->errorImage:Lme/panpf/sketch/state/StateImage;

    .line 471
    iget-object v0, p1, Lme/panpf/sketch/request/DisplayOptions;->pauseDownloadImage:Lme/panpf/sketch/state/StateImage;

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->pauseDownloadImage:Lme/panpf/sketch/state/StateImage;

    .line 472
    iget-object v0, p1, Lme/panpf/sketch/request/DisplayOptions;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    .line 473
    iget-object p1, p1, Lme/panpf/sketch/request/DisplayOptions;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    return-void
.end method

.method public getDisplayer()Lme/panpf/sketch/display/ImageDisplayer;
    .locals 1

    .line 252
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->displayer:Lme/panpf/sketch/display/ImageDisplayer;

    return-object v0
.end method

.method public getErrorImage()Lme/panpf/sketch/state/StateImage;
    .locals 1

    .line 308
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->errorImage:Lme/panpf/sketch/state/StateImage;

    return-object v0
.end method

.method public getLoadingImage()Lme/panpf/sketch/state/StateImage;
    .locals 1

    .line 274
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->loadingImage:Lme/panpf/sketch/state/StateImage;

    return-object v0
.end method

.method public getPauseDownloadImage()Lme/panpf/sketch/state/StateImage;
    .locals 1

    .line 343
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->pauseDownloadImage:Lme/panpf/sketch/state/StateImage;

    return-object v0
.end method

.method public getShapeSize()Lme/panpf/sketch/request/ShapeSize;
    .locals 1

    .line 400
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    return-object v0
.end method

.method public getShaper()Lme/panpf/sketch/shaper/ImageShaper;
    .locals 1

    .line 378
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    return-object v0
.end method

.method public isCacheInMemoryDisabled()Z
    .locals 1

    .line 229
    iget-boolean v0, p0, Lme/panpf/sketch/request/DisplayOptions;->cacheInMemoryDisabled:Z

    return v0
.end method

.method public reset()V
    .locals 1

    .line 444
    invoke-super {p0}, Lme/panpf/sketch/request/LoadOptions;->reset()V

    const/4 v0, 0x0

    .line 445
    iput-boolean v0, p0, Lme/panpf/sketch/request/DisplayOptions;->cacheInMemoryDisabled:Z

    const/4 v0, 0x0

    .line 446
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->displayer:Lme/panpf/sketch/display/ImageDisplayer;

    .line 447
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->loadingImage:Lme/panpf/sketch/state/StateImage;

    .line 448
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->errorImage:Lme/panpf/sketch/state/StateImage;

    .line 449
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->pauseDownloadImage:Lme/panpf/sketch/state/StateImage;

    .line 450
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    .line 451
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayOptions;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    return-void
.end method

.method public setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 177
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 213
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 87
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DownloadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setCacheInMemoryDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 241
    iput-boolean p1, p0, Lme/panpf/sketch/request/DisplayOptions;->cacheInMemoryDisabled:Z

    return-object p0
.end method

.method public setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 204
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 222
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setDecodeGifImage(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 150
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setDecodeGifImage(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setDecodeGifImage(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setDecodeGifImage(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setDisplayer(Lme/panpf/sketch/display/ImageDisplayer;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 263
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->displayer:Lme/panpf/sketch/display/ImageDisplayer;

    return-object p0
.end method

.method public setErrorImage(I)Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 332
    new-instance v0, Lme/panpf/sketch/state/DrawableStateImage;

    invoke-direct {v0, p1}, Lme/panpf/sketch/state/DrawableStateImage;-><init>(I)V

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayOptions;->setErrorImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public setErrorImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 320
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->errorImage:Lme/panpf/sketch/state/StateImage;

    return-object p0
.end method

.method public setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 186
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setLoadingImage(I)Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 297
    new-instance v0, Lme/panpf/sketch/state/DrawableStateImage;

    invoke-direct {v0, p1}, Lme/panpf/sketch/state/DrawableStateImage;-><init>(I)V

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayOptions;->setLoadingImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public setLoadingImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 285
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->loadingImage:Lme/panpf/sketch/state/StateImage;

    return-object p0
.end method

.method public setLowQualityImage(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 159
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setLowQualityImage(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setLowQualityImage(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setLowQualityImage(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setMaxSize(II)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 114
    invoke-super {p0, p1, p2}, Lme/panpf/sketch/request/LoadOptions;->setMaxSize(II)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 105
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setMaxSize(II)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/request/DisplayOptions;->setMaxSize(II)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setPauseDownloadImage(I)Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 367
    new-instance v0, Lme/panpf/sketch/state/DrawableStateImage;

    invoke-direct {v0, p1}, Lme/panpf/sketch/state/DrawableStateImage;-><init>(I)V

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayOptions;->setPauseDownloadImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public setPauseDownloadImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 355
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->pauseDownloadImage:Lme/panpf/sketch/state/StateImage;

    return-object p0
.end method

.method public setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 168
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 96
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setResize(II)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 132
    invoke-super {p0, p1, p2}, Lme/panpf/sketch/request/LoadOptions;->setResize(II)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 141
    invoke-super {p0, p1, p2, p3}, Lme/panpf/sketch/request/LoadOptions;->setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 123
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setResize(II)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/request/DisplayOptions;->setResize(II)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2, p3}, Lme/panpf/sketch/request/DisplayOptions;->setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setShapeSize(II)Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 425
    new-instance v0, Lme/panpf/sketch/request/ShapeSize;

    invoke-direct {v0, p1, p2}, Lme/panpf/sketch/request/ShapeSize;-><init>(II)V

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(Lme/panpf/sketch/request/ShapeSize;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setShapeSize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 439
    new-instance v0, Lme/panpf/sketch/request/ShapeSize;

    invoke-direct {v0, p1, p2, p3}, Lme/panpf/sketch/request/ShapeSize;-><init>(IILandroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(Lme/panpf/sketch/request/ShapeSize;)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method

.method public setShapeSize(Lme/panpf/sketch/request/ShapeSize;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 411
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->shapeSize:Lme/panpf/sketch/request/ShapeSize;

    return-object p0
.end method

.method public setShaper(Lme/panpf/sketch/shaper/ImageShaper;)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 389
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayOptions;->shaper:Lme/panpf/sketch/shaper/ImageShaper;

    return-object p0
.end method

.method public setThumbnailMode(Z)Lme/panpf/sketch/request/DisplayOptions;
    .locals 0

    .line 195
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadOptions;->setThumbnailMode(Z)Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/DisplayOptions;

    return-object p1
.end method

.method public bridge synthetic setThumbnailMode(Z)Lme/panpf/sketch/request/LoadOptions;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setThumbnailMode(Z)Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    return-object p1
.end method
