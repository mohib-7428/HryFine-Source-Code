.class public abstract Lme/panpf/sketch/uri/AbsBitmapDiskCacheUriModel;
.super Lme/panpf/sketch/uri/AbsDiskCacheUriModel;
.source "AbsBitmapDiskCacheUriModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/panpf/sketch/uri/AbsDiskCacheUriModel<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;-><init>()V

    return-void
.end method


# virtual methods
.method protected final closeContent(Landroid/graphics/Bitmap;Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-static {p2}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p2

    invoke-virtual {p2}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p2

    invoke-virtual {p2}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p2

    invoke-static {p1, p2}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    return-void
.end method

.method protected bridge synthetic closeContent(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0

    .line 29
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/AbsBitmapDiskCacheUriModel;->closeContent(Landroid/graphics/Bitmap;Landroid/content/Context;)V

    return-void
.end method

.method protected final outContent(Landroid/graphics/Bitmap;Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->bitmapConfigToCompressFormat(Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    return-void
.end method

.method protected bridge synthetic outContent(Ljava/lang/Object;Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/AbsBitmapDiskCacheUriModel;->outContent(Landroid/graphics/Bitmap;Ljava/io/OutputStream;)V

    return-void
.end method
