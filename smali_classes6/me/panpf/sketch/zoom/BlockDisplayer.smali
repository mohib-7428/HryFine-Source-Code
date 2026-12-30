.class public Lme/panpf/sketch/zoom/BlockDisplayer;
.super Ljava/lang/Object;
.source "BlockDisplayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;,
        Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "BlockDisplayer"


# instance fields
.field private blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

.field private blockExecutor:Lme/panpf/sketch/zoom/block/BlockExecutor;

.field private blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

.field private context:Landroid/content/Context;

.field private drawBlockPaint:Landroid/graphics/Paint;

.field private drawBlockRectPaint:Landroid/graphics/Paint;

.field private drawLoadingBlockRectPaint:Landroid/graphics/Paint;

.field private imageUri:Ljava/lang/String;

.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private lastZoomScale:F

.field private matrix:Landroid/graphics/Matrix;

.field private onBlockChangedListener:Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;

.field private paused:Z

.field private running:Z

.field private showBlockBounds:Z

.field private tempDrawMatrix:Landroid/graphics/Matrix;

.field private tempVisibleRect:Landroid/graphics/Rect;

.field private zoomScale:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V
    .locals 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 81
    iput-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->context:Landroid/content/Context;

    .line 82
    iput-object p2, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 84
    new-instance p2, Lme/panpf/sketch/zoom/block/BlockExecutor;

    new-instance v0, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lme/panpf/sketch/zoom/BlockDisplayer$ExecutorCallback;-><init>(Lme/panpf/sketch/zoom/BlockDisplayer;Lme/panpf/sketch/zoom/BlockDisplayer$1;)V

    invoke-direct {p2, v0}, Lme/panpf/sketch/zoom/block/BlockExecutor;-><init>(Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;)V

    iput-object p2, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockExecutor:Lme/panpf/sketch/zoom/block/BlockExecutor;

    .line 85
    new-instance p2, Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-direct {p2, p1, p0}, Lme/panpf/sketch/zoom/block/BlockManager;-><init>(Landroid/content/Context;Lme/panpf/sketch/zoom/BlockDisplayer;)V

    iput-object p2, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    .line 86
    new-instance p1, Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-direct {p1, p0}, Lme/panpf/sketch/zoom/block/BlockDecoder;-><init>(Lme/panpf/sketch/zoom/BlockDisplayer;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    .line 88
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->matrix:Landroid/graphics/Matrix;

    .line 89
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawBlockPaint:Landroid/graphics/Paint;

    .line 91
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result p1

    if-nez p1, :cond_0

    .line 92
    const-string p1, "BlockDisplayer"

    const-string p2, "BlockDisplayer minimum support to GINGERBREAD_MR1"

    invoke-static {p1, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method static synthetic access$100(Lme/panpf/sketch/zoom/BlockDisplayer;)Landroid/content/Context;
    .locals 0

    .line 52
    iget-object p0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lme/panpf/sketch/zoom/BlockDisplayer;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    return p0
.end method

.method static synthetic access$300(Lme/panpf/sketch/zoom/BlockDisplayer;)Lme/panpf/sketch/zoom/block/BlockDecoder;
    .locals 0

    .line 52
    iget-object p0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    return-object p0
.end method

.method static synthetic access$400(Lme/panpf/sketch/zoom/BlockDisplayer;)Lme/panpf/sketch/zoom/block/BlockManager;
    .locals 0

    .line 52
    iget-object p0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    return-object p0
.end method

.method private clean(Ljava/lang/String;)V
    .locals 1

    .line 170
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockExecutor:Lme/panpf/sketch/zoom/block/BlockExecutor;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/BlockExecutor;->cleanDecode(Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    const/4 v0, 0x0

    .line 177
    iput v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->lastZoomScale:F

    .line 178
    iput v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->zoomScale:F

    .line 180
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/BlockManager;->clean(Ljava/lang/String;)V

    .line 182
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->invalidateView()V

    return-void
.end method


# virtual methods
.method public getAllocationByteCount()J
    .locals 2

    .line 478
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockManager;->getAllocationByteCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public getBlockBaseNumber()I
    .locals 1

    .line 485
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockBaseNumber:I

    return v0
.end method

.method public getBlockDecoder()Lme/panpf/sketch/zoom/block/BlockDecoder;
    .locals 1

    .line 310
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    return-object v0
.end method

.method public getBlockExecutor()Lme/panpf/sketch/zoom/block/BlockExecutor;
    .locals 1

    .line 314
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockExecutor:Lme/panpf/sketch/zoom/block/BlockExecutor;

    return-object v0
.end method

.method public getBlockList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lme/panpf/sketch/zoom/block/Block;",
            ">;"
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    return-object v0
.end method

.method public getBlockSize()I
    .locals 1

    .line 470
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getDecodeRect()Landroid/graphics/Rect;
    .locals 1

    .line 448
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDecodeSrcRect()Landroid/graphics/Rect;
    .locals 1

    .line 455
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeSrcRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDrawRect()Landroid/graphics/Rect;
    .locals 1

    .line 434
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->drawRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDrawSrcRect()Landroid/graphics/Rect;
    .locals 1

    .line 441
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->drawSrcRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getImageSize()Landroid/graphics/Point;
    .locals 1

    .line 411
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->getDecoder()Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageSize()Landroid/graphics/Point;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getImageType()Lme/panpf/sketch/decode/ImageType;
    .locals 1

    .line 419
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->getDecoder()Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->getImageType()Lme/panpf/sketch/decode/ImageType;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getImageUri()Ljava/lang/String;
    .locals 1

    .line 426
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    return-object v0
.end method

.method public getLastZoomScale()F
    .locals 1

    .line 404
    iget v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->lastZoomScale:F

    return v0
.end method

.method public getOnBlockChangedListener()Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;
    .locals 1

    .line 493
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->onBlockChangedListener:Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;

    return-object v0
.end method

.method public getZoomScale()F
    .locals 1

    .line 397
    iget v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->zoomScale:F

    return v0
.end method

.method public invalidateView()V
    .locals 1

    .line 306
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method

.method public isInitializing()Z
    .locals 1

    .line 374
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->isInitializing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPaused()Z
    .locals 1

    .line 352
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->paused:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 367
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShowBlockBounds()Z
    .locals 1

    .line 381
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->showBlockBounds:Z

    return v0
.end method

.method public isWorking()Z
    .locals 1

    .line 360
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 190
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 194
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v0, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 195
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 196
    iget-object v1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 198
    iget-object v1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    iget-object v1, v1, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lme/panpf/sketch/zoom/block/Block;

    .line 199
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/block/Block;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 200
    iget-object v3, v2, Lme/panpf/sketch/zoom/block/Block;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v2, Lme/panpf/sketch/zoom/block/Block;->bitmapDrawSrcRect:Landroid/graphics/Rect;

    iget-object v5, v2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget-object v6, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawBlockPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 201
    iget-boolean v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->showBlockBounds:Z

    if-eqz v3, :cond_1

    .line 202
    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawBlockRectPaint:Landroid/graphics/Paint;

    if-nez v3, :cond_2

    .line 203
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawBlockRectPaint:Landroid/graphics/Paint;

    .line 204
    const-string v4, "#88FF0000"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 206
    :cond_2
    iget-object v2, v2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawBlockRectPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 208
    :cond_3
    invoke-virtual {v2}, Lme/panpf/sketch/zoom/block/Block;->isDecodeParamEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 209
    iget-boolean v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->showBlockBounds:Z

    if-eqz v3, :cond_1

    .line 210
    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawLoadingBlockRectPaint:Landroid/graphics/Paint;

    if-nez v3, :cond_4

    .line 211
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawLoadingBlockRectPaint:Landroid/graphics/Paint;

    .line 212
    const-string v4, "#880000FF"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 214
    :cond_4
    iget-object v2, v2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->drawLoadingBlockRectPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 219
    :cond_5
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_6
    :goto_1
    return-void
.end method

.method public onMatrixChanged()V
    .locals 9

    .line 224
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->isReady()Z

    move-result v0

    const v1, 0x100002

    const-string v2, "BlockDisplayer"

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->isInitializing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 229
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "BlockDisplayer not available. onMatrixChanged. %s"

    invoke-static {v2, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return-void

    .line 235
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v0

    rem-int/lit8 v0, v0, 0x5a

    if-eqz v0, :cond_3

    .line 236
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "rotate degrees must be in multiples of 90. %s"

    invoke-static {v2, v1, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 240
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempDrawMatrix:Landroid/graphics/Matrix;

    if-nez v0, :cond_4

    .line 241
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempDrawMatrix:Landroid/graphics/Matrix;

    .line 242
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempVisibleRect:Landroid/graphics/Rect;

    .line 245
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempDrawMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 246
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempVisibleRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    .line 248
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempDrawMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v3}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawMatrix(Landroid/graphics/Matrix;)V

    .line 249
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempVisibleRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v3}, Lme/panpf/sketch/zoom/ImageZoomer;->getVisibleRect(Landroid/graphics/Rect;)V

    .line 251
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempDrawMatrix:Landroid/graphics/Matrix;

    .line 252
    iget-object v4, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->tempVisibleRect:Landroid/graphics/Rect;

    .line 253
    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawableSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v5

    .line 254
    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v6

    .line 255
    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v3}, Lme/panpf/sketch/zoom/ImageZoomer;->isZooming()Z

    move-result v8

    .line 258
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->isReady()Z

    move-result v3

    if-nez v3, :cond_6

    .line 259
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 260
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "not ready. %s"

    invoke-static {v2, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_5
    return-void

    .line 266
    :cond_6
    iget-boolean v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->paused:Z

    if-eqz v3, :cond_8

    .line 267
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 268
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "paused. %s"

    invoke-static {v2, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_7
    return-void

    .line 274
    :cond_8
    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/Size;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v6}, Lme/panpf/sketch/zoom/Size;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_0

    .line 282
    :cond_9
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v7

    if-ne v3, v7, :cond_b

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v7

    if-ne v3, v7, :cond_b

    .line 283
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 285
    invoke-virtual {v4}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 284
    const-string v1, "full display. update. newVisibleRect=%s. %s"

    invoke-static {v2, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 287
    :cond_a
    const-string v0, "full display"

    invoke-direct {p0, v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->clean(Ljava/lang/String;)V

    return-void

    .line 292
    :cond_b
    iget v1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->zoomScale:F

    iput v1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->lastZoomScale:F

    .line 293
    iget-object v1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 294
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->matrix:Landroid/graphics/Matrix;

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lme/panpf/sketch/util/SketchUtils;->formatFloat(FI)F

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->zoomScale:F

    .line 296
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->invalidateView()V

    .line 298
    iget-object v3, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getImageSize()Landroid/graphics/Point;

    move-result-object v7

    invoke-virtual/range {v3 .. v8}, Lme/panpf/sketch/zoom/block/BlockManager;->update(Landroid/graphics/Rect;Lme/panpf/sketch/zoom/Size;Lme/panpf/sketch/zoom/Size;Landroid/graphics/Point;Z)V

    return-void

    .line 276
    :cond_c
    :goto_0
    invoke-virtual {v4}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/Size;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6}, Lme/panpf/sketch/zoom/Size;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {v0, v1, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 275
    const-string v1, "update params is empty. update. newVisibleRect=%s, drawableSize=%s, viewSize=%s. %s"

    invoke-static {v2, v1, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 277
    const-string v0, "update param is empty"

    invoke-direct {p0, v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->clean(Ljava/lang/String;)V

    return-void
.end method

.method public recycle(Ljava/lang/String;)V
    .locals 1

    .line 155
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 159
    iput-boolean v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    .line 160
    invoke-direct {p0, p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->clean(Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockExecutor:Lme/panpf/sketch/zoom/block/BlockExecutor;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/BlockExecutor;->recycle(Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockManager:Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/BlockManager;->recycle(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/block/BlockDecoder;->recycle(Ljava/lang/String;)V

    return-void
.end method

.method public reset()V
    .locals 19

    move-object/from16 v0, p0

    .line 101
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 105
    :cond_0
    iget-object v1, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v1

    .line 107
    iget-object v2, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v2}, Lme/panpf/sketch/util/SketchUtils;->getLastDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    .line 110
    instance-of v6, v2, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v6, :cond_4

    instance-of v6, v2, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    if-nez v6, :cond_4

    .line 111
    move-object v6, v2

    check-cast v6, Lme/panpf/sketch/drawable/SketchDrawable;

    .line 112
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v7

    .line 113
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 114
    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginWidth()I

    move-result v8

    .line 115
    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginHeight()I

    move-result v9

    if-lt v7, v8, :cond_2

    if-ge v2, v9, :cond_1

    goto :goto_0

    :cond_1
    move v10, v5

    goto :goto_1

    :cond_2
    :goto_0
    move v10, v3

    .line 118
    :goto_1
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v11

    and-int/2addr v10, v11

    .line 119
    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getMimeType()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lme/panpf/sketch/decode/ImageType;->valueOfMimeType(Ljava/lang/String;)Lme/panpf/sketch/decode/ImageType;

    move-result-object v11

    invoke-static {v11}, Lme/panpf/sketch/util/SketchUtils;->formatSupportBitmapRegionDecoder(Lme/panpf/sketch/decode/ImageType;)Z

    move-result v11

    and-int/2addr v10, v11

    .line 121
    const-string v11, "BlockDisplayer"

    const v12, 0x100002

    if-eqz v10, :cond_3

    .line 122
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 124
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getMimeType()Ljava/lang/String;

    move-result-object v17

    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getKey()Ljava/lang/String;

    move-result-object v18

    filled-new-array/range {v13 .. v18}, [Ljava/lang/Object;

    move-result-object v2

    .line 123
    const-string v7, "Use BlockDisplayer. previewDrawableSize: %dx%d, imageSize: %dx%d, mimeType: %s. %s"

    invoke-static {v11, v7, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_2

    .line 127
    :cond_3
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 129
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getMimeType()Ljava/lang/String;

    move-result-object v17

    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getKey()Ljava/lang/String;

    move-result-object v18

    filled-new-array/range {v13 .. v18}, [Ljava/lang/Object;

    move-result-object v2

    .line 128
    const-string v7, "Don\'t need to use BlockDisplayer. previewDrawableSize: %dx%d, imageSize: %dx%d, mimeType: %s. %s"

    invoke-static {v11, v7, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_2

    :cond_4
    move-object v6, v4

    move v10, v5

    .line 134
    :cond_5
    :goto_2
    instance-of v2, v1, Lme/panpf/sketch/viewfun/FunctionPropertyView;

    if-eqz v2, :cond_7

    check-cast v1, Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 135
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->isCorrectImageOrientationDisabled()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move v1, v5

    goto :goto_4

    :cond_7
    :goto_3
    move v1, v3

    .line 136
    :goto_4
    const-string v2, "setImage"

    if-eqz v10, :cond_8

    .line 137
    invoke-direct {v0, v2}, Lme/panpf/sketch/zoom/BlockDisplayer;->clean(Ljava/lang/String;)V

    .line 139
    invoke-interface {v6}, Lme/panpf/sketch/drawable/SketchDrawable;->getUri()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    .line 140
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v2, v3

    iput-boolean v2, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    .line 141
    iget-object v2, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    iget-object v3, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lme/panpf/sketch/zoom/block/BlockDecoder;->setImage(Ljava/lang/String;Z)V

    goto :goto_5

    .line 143
    :cond_8
    invoke-direct {v0, v2}, Lme/panpf/sketch/zoom/BlockDisplayer;->clean(Ljava/lang/String;)V

    .line 145
    iput-object v4, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    .line 146
    iput-boolean v5, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    .line 147
    iget-object v2, v0, Lme/panpf/sketch/zoom/BlockDisplayer;->blockDecoder:Lme/panpf/sketch/zoom/block/BlockDecoder;

    invoke-virtual {v2, v4, v1}, Lme/panpf/sketch/zoom/block/BlockDecoder;->setImage(Ljava/lang/String;Z)V

    :goto_5
    return-void
.end method

.method public setOnBlockChangedListener(Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;)V
    .locals 0

    .line 500
    iput-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->onBlockChangedListener:Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;

    return-void
.end method

.method public setPause(Z)V
    .locals 2

    .line 322
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->sdkSupportBitmapRegionDecoder()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 326
    :cond_0
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->paused:Z

    if-ne p1, v0, :cond_1

    return-void

    .line 329
    :cond_1
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->paused:Z

    .line 331
    const-string v0, "BlockDisplayer"

    const v1, 0x100002

    if-eqz p1, :cond_3

    .line 332
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 333
    iget-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "pause. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 336
    :cond_2
    iget-boolean p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    if-eqz p1, :cond_5

    .line 337
    const-string p1, "pause"

    invoke-direct {p0, p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->clean(Ljava/lang/String;)V

    goto :goto_0

    .line 340
    :cond_3
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 341
    iget-object p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->imageUri:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "resume. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 344
    :cond_4
    iget-boolean p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->running:Z

    if-eqz p1, :cond_5

    .line 345
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->onMatrixChanged()V

    :cond_5
    :goto_0
    return-void
.end method

.method public setShowBlockBounds(Z)V
    .locals 0

    .line 389
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/BlockDisplayer;->showBlockBounds:Z

    .line 390
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/BlockDisplayer;->invalidateView()V

    return-void
.end method
