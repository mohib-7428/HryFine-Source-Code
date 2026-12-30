.class public Lme/panpf/sketch/zoom/block/Block;
.super Ljava/lang/Object;
.source "Block.java"


# instance fields
.field public bitmap:Landroid/graphics/Bitmap;

.field public bitmapDrawSrcRect:Landroid/graphics/Rect;

.field public decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

.field public drawRect:Landroid/graphics/Rect;

.field public inSampleSize:I

.field private keyCounter:Lme/panpf/sketch/util/KeyCounter;

.field public scale:F

.field public srcRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    .line 31
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    const/high16 v0, -0x40800000    # -1.0f

    .line 33
    iput v0, p0, Lme/panpf/sketch/zoom/block/Block;->scale:F

    .line 38
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->bitmapDrawSrcRect:Landroid/graphics/Rect;

    .line 43
    new-instance v0, Lme/panpf/sketch/util/KeyCounter;

    invoke-direct {v0}, Lme/panpf/sketch/util/KeyCounter;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    return-void
.end method


# virtual methods
.method public clean(Lme/panpf/sketch/cache/BitmapPool;)V
    .locals 2

    .line 62
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 63
    invoke-static {v0, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPoolForRegionDecoder(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 64
    iput-object v1, p0, Lme/panpf/sketch/zoom/block/Block;->bitmap:Landroid/graphics/Bitmap;

    .line 66
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/Block;->bitmapDrawSrcRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 68
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 69
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    const/4 p1, 0x0

    .line 71
    iput p1, p0, Lme/panpf/sketch/zoom/block/Block;->inSampleSize:I

    const/high16 p1, -0x40800000    # -1.0f

    .line 72
    iput p1, p0, Lme/panpf/sketch/zoom/block/Block;->scale:F

    .line 73
    iput-object v1, p0, Lme/panpf/sketch/zoom/block/Block;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    return-void
.end method

.method public getInfo()Ljava/lang/String;
    .locals 2

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(drawRect:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    const-string v1, ",srcRect:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    const-string v1, ",inSampleSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget v1, p0, Lme/panpf/sketch/zoom/block/Block;->inSampleSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    const-string v1, ",scale:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    iget v1, p0, Lme/panpf/sketch/zoom/block/Block;->scale:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 95
    const-string v1, ",key:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/Block;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-virtual {v1}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    const-string v1, ",hashCode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()I
    .locals 1

    .line 77
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-virtual {v0}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result v0

    return v0
.end method

.method public isDecodeParamEmpty()Z
    .locals 2

    .line 50
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    .line 51
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lme/panpf/sketch/zoom/block/Block;->inSampleSize:I

    if-eqz v0, :cond_1

    iget v0, p0, Lme/panpf/sketch/zoom/block/Block;->scale:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 46
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/Block;->isDecodeParamEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isExpired(I)Z
    .locals 1

    .line 57
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-virtual {v0}, Lme/panpf/sketch/util/KeyCounter;->getKey()I

    move-result v0

    if-eq v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public refreshKey()V
    .locals 1

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/Block;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-virtual {v0}, Lme/panpf/sketch/util/KeyCounter;->refresh()V

    return-void
.end method
