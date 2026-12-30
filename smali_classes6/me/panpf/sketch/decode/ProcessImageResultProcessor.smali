.class public Lme/panpf/sketch/decode/ProcessImageResultProcessor;
.super Ljava/lang/Object;
.source "ProcessImageResultProcessor.java"

# interfaces
.implements Lme/panpf/sketch/decode/ResultProcessor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public process(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/DecodeResult;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/ProcessException;
        }
    .end annotation

    .line 32
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->isBanProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 36
    :cond_0
    instance-of v0, p2, Lme/panpf/sketch/decode/BitmapDecodeResult;

    if-nez v0, :cond_1

    return-void

    .line 40
    :cond_1
    move-object v0, p2

    check-cast v0, Lme/panpf/sketch/decode/BitmapDecodeResult;

    .line 41
    invoke-virtual {v0}, Lme/panpf/sketch/decode/BitmapDecodeResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 46
    :cond_2
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v2

    .line 47
    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->getProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v3

    if-nez v3, :cond_3

    return-void

    .line 52
    :cond_3
    sget-object v4, Lme/panpf/sketch/request/BaseRequest$Status;->PROCESSING:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p1, v4}, Lme/panpf/sketch/request/LoadRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 56
    :try_start_0
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getSketch()Lme/panpf/sketch/Sketch;

    move-result-object v4

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v5

    invoke-virtual {v2}, Lme/panpf/sketch/request/LoadOptions;->isLowQualityImage()Z

    move-result v2

    invoke-interface {v3, v4, v1, v5, v2}, Lme/panpf/sketch/process/ImageProcessor;->process(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 58
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 59
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v4

    invoke-virtual {v4}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v4

    .line 60
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v5, v3}, Lme/panpf/sketch/ErrorTracker;->onProcessImageError(Ljava/lang/Throwable;Ljava/lang/String;Lme/panpf/sketch/process/ImageProcessor;)V

    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_5

    .line 63
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_5

    if-eq v2, v1, :cond_4

    .line 65
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    invoke-static {v1, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 66
    invoke-virtual {v0, v2}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_4
    const/4 p1, 0x1

    .line 68
    invoke-interface {p2, p1}, Lme/panpf/sketch/decode/DecodeResult;->setProcessed(Z)Lme/panpf/sketch/decode/DecodeResult;

    return-void

    .line 70
    :cond_5
    new-instance p1, Lme/panpf/sketch/decode/ProcessException;

    const-string p2, "Process result bitmap null or recycled"

    invoke-direct {p1, p2}, Lme/panpf/sketch/decode/ProcessException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
