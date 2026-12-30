.class public Lme/panpf/sketch/decode/ProcessedResultCacheProcessor;
.super Ljava/lang/Object;
.source "ProcessedResultCacheProcessor.java"

# interfaces
.implements Lme/panpf/sketch/decode/ResultProcessor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public process(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/decode/DecodeResult;)V
    .locals 2

    .line 28
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->isBanProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 32
    :cond_0
    instance-of v0, p2, Lme/panpf/sketch/decode/BitmapDecodeResult;

    if-nez v0, :cond_1

    return-void

    .line 36
    :cond_1
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getProcessedImageCache()Lme/panpf/sketch/decode/ProcessedImageCache;

    move-result-object v0

    .line 37
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/decode/ProcessedImageCache;->canUse(Lme/panpf/sketch/request/LoadOptions;)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    .line 41
    :cond_2
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->isProcessed()Z

    move-result v1

    if-nez v1, :cond_3

    return-void

    .line 45
    :cond_3
    check-cast p2, Lme/panpf/sketch/decode/BitmapDecodeResult;

    .line 46
    invoke-virtual {p2}, Lme/panpf/sketch/decode/BitmapDecodeResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/decode/ProcessedImageCache;->saveToDiskCache(Lme/panpf/sketch/request/LoadRequest;Landroid/graphics/Bitmap;)V

    return-void
.end method
