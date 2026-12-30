.class public Lme/panpf/sketch/state/MakerStateImage;
.super Ljava/lang/Object;
.source "MakerStateImage.java"

# interfaces
.implements Lme/panpf/sketch/state/StateImage;


# instance fields
.field private resId:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p1, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    return-void
.end method

.method private makeDrawable(Lme/panpf/sketch/Sketch;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;
    .locals 13

    .line 80
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    .line 82
    invoke-virtual {p2}, Lme/panpf/sketch/request/DisplayOptions;->getProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v1

    .line 83
    invoke-virtual {p2}, Lme/panpf/sketch/request/DisplayOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v2

    .line 84
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v8

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    .line 88
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p2, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 92
    :cond_0
    iget v3, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    invoke-static {v3}, Lme/panpf/sketch/uri/DrawableUriModel;->makeUri(I)Ljava/lang/String;

    move-result-object v3

    .line 93
    invoke-static {p1, v3}, Lme/panpf/sketch/uri/UriModel;->match(Lme/panpf/sketch/Sketch;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 96
    invoke-virtual {p2}, Lme/panpf/sketch/request/DisplayOptions;->makeStateImageKey()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v4, v6}, Lme/panpf/sketch/util/SketchUtils;->makeRequestKey(Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v9, v3

    goto :goto_0

    :cond_1
    move-object v9, v5

    .line 98
    :goto_0
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v10

    if-eqz v9, :cond_2

    .line 101
    invoke-interface {v10, v9}, Lme/panpf/sketch/cache/MemoryCache;->get(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v5

    :goto_1
    if-eqz v3, :cond_4

    .line 104
    invoke-virtual {v3}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_3

    .line 105
    new-instance p1, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    sget-object p2, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, v3, p2}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p1

    .line 107
    :cond_3
    invoke-interface {v10, v9}, Lme/panpf/sketch/cache/MemoryCache;->remove(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    .line 114
    :cond_4
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->isLowQualityImageEnabled()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v6, 0x1

    if-nez v3, :cond_6

    invoke-virtual {p2}, Lme/panpf/sketch/request/DisplayOptions;->isLowQualityImage()Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    move p2, v4

    goto :goto_3

    :cond_6
    :goto_2
    move p2, v6

    .line 116
    :goto_3
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget v7, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 117
    instance-of v7, v3, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v7, :cond_7

    .line 118
    move-object v7, v3

    check-cast v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v7}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v7

    move v11, v4

    goto :goto_4

    .line 120
    :cond_7
    invoke-static {v3, p2, v8}, Lme/panpf/sketch/util/SketchUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;ZLme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;

    move-result-object v7

    move v11, v6

    :goto_4
    if-eqz v7, :cond_e

    .line 123
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v12

    if-eqz v12, :cond_8

    goto/16 :goto_6

    :cond_8
    if-nez v1, :cond_9

    if-eqz v2, :cond_9

    .line 130
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getResizeProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v1

    .line 134
    :cond_9
    :try_start_0
    invoke-interface {v1, p1, v7, v2, p2}, Lme/panpf/sketch/process/ImageProcessor;->process(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    if-eq p1, v7, :cond_c

    if-eqz v11, :cond_a

    .line 148
    invoke-static {v7, v8}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 152
    :cond_a
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-eqz p2, :cond_b

    return-object v5

    :cond_b
    move v11, v6

    goto :goto_5

    :cond_c
    move-object p1, v7

    :goto_5
    if-eqz v11, :cond_d

    .line 162
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 163
    iput-boolean v6, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 164
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    invoke-static {v0, v1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 166
    iget v0, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    invoke-static {v0}, Lme/panpf/sketch/uri/DrawableUriModel;->makeUri(I)Ljava/lang/String;

    move-result-object v6

    .line 167
    new-instance v7, Lme/panpf/sketch/decode/ImageAttrs;

    iget-object v0, p2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget v1, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget p2, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {v7, v0, v1, p2, v4}, Lme/panpf/sketch/decode/ImageAttrs;-><init>(Ljava/lang/String;III)V

    .line 169
    new-instance p2, Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-object v3, p2

    move-object v4, p1

    move-object v5, v9

    invoke-direct/range {v3 .. v8}, Lme/panpf/sketch/drawable/SketchRefBitmap;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)V

    .line 170
    invoke-interface {v10, v9, p2}, Lme/panpf/sketch/cache/MemoryCache;->put(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)V

    .line 171
    new-instance p1, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    sget-object v0, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p1, p2, v0}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p1

    :cond_d
    return-object v3

    :catch_0
    move-exception p2

    .line 136
    invoke-virtual {p2}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 137
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object p1

    .line 138
    iget v0, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    invoke-static {v0}, Lme/panpf/sketch/uri/DrawableUriModel;->makeUri(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0, v1}, Lme/panpf/sketch/ErrorTracker;->onProcessImageError(Ljava/lang/Throwable;Ljava/lang/String;Lme/panpf/sketch/process/ImageProcessor;)V

    if-eqz v11, :cond_e

    .line 140
    invoke-static {v7, v8}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    :cond_e
    :goto_6
    return-object v5
.end method


# virtual methods
.method public getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 67
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p2

    invoke-direct {p0, p2, p3}, Lme/panpf/sketch/state/MakerStateImage;->makeDrawable(Lme/panpf/sketch/Sketch;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 69
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v0

    .line 70
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object p3

    if-nez v0, :cond_0

    if-eqz p3, :cond_1

    :cond_0
    if-eqz p2, :cond_1

    .line 71
    instance-of v1, p2, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_1

    .line 73
    new-instance v1, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, p1, p2, v0, p3}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    move-object p2, v1

    :cond_1
    return-object p2
.end method

.method public getResId()I
    .locals 1

    .line 61
    iget v0, p0, Lme/panpf/sketch/state/MakerStateImage;->resId:I

    return v0
.end method
