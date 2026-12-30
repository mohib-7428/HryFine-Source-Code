.class public Lme/panpf/sketch/state/MemoryCacheStateImage;
.super Ljava/lang/Object;
.source "MemoryCacheStateImage.java"

# interfaces
.implements Lme/panpf/sketch/state/StateImage;


# instance fields
.field private memoryCacheKey:Ljava/lang/String;

.field private whenEmptyImage:Lme/panpf/sketch/state/StateImage;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lme/panpf/sketch/state/StateImage;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->memoryCacheKey:Ljava/lang/String;

    .line 45
    iput-object p2, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->whenEmptyImage:Lme/panpf/sketch/state/StateImage;

    return-void
.end method


# virtual methods
.method public getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 51
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v0

    .line 52
    iget-object v1, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->memoryCacheKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/MemoryCache;->get(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 54
    invoke-virtual {v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 55
    iget-object v1, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->memoryCacheKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/MemoryCache;->remove(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    goto :goto_1

    .line 57
    :cond_0
    new-instance p2, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    sget-object v0, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p2, v1, v0}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    .line 58
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v0

    .line 59
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object p3

    if-nez v0, :cond_2

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    return-object p2

    .line 61
    :cond_2
    :goto_0
    new-instance v1, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    invoke-direct {v1, p1, p2, v0, p3}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    return-object v1

    .line 68
    :cond_3
    :goto_1
    iget-object v0, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->whenEmptyImage:Lme/panpf/sketch/state/StateImage;

    if-eqz v0, :cond_4

    invoke-interface {v0, p1, p2, p3}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_2
    return-object p1
.end method

.method public getMemoryCacheKey()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->memoryCacheKey:Ljava/lang/String;

    return-object v0
.end method

.method public getWhenEmptyImage()Lme/panpf/sketch/state/StateImage;
    .locals 1

    .line 76
    iget-object v0, p0, Lme/panpf/sketch/state/MemoryCacheStateImage;->whenEmptyImage:Lme/panpf/sketch/state/StateImage;

    return-object v0
.end method
