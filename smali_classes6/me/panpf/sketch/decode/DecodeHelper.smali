.class public abstract Lme/panpf/sketch/decode/DecodeHelper;
.super Ljava/lang/Object;
.source "DecodeHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected correctOrientation(Lme/panpf/sketch/decode/ImageOrientationCorrector;Lme/panpf/sketch/decode/DecodeResult;ILme/panpf/sketch/request/LoadRequest;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/CorrectOrientationException;
        }
    .end annotation

    .line 73
    instance-of v0, p2, Lme/panpf/sketch/decode/BitmapDecodeResult;

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    check-cast p2, Lme/panpf/sketch/decode/BitmapDecodeResult;

    .line 79
    invoke-virtual {p2}, Lme/panpf/sketch/decode/BitmapDecodeResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 80
    invoke-virtual {p4}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v1

    invoke-virtual {p1, v0, p3, v1}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->rotate(Landroid/graphics/Bitmap;ILme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_2

    if-eq p1, v0, :cond_2

    .line 82
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 83
    invoke-virtual {p4}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p3

    invoke-static {v0, p3}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    .line 84
    invoke-virtual {p2, p1}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x1

    .line 86
    invoke-virtual {p2, p1}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setProcessed(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;

    goto :goto_0

    .line 88
    :cond_1
    new-instance p1, Lme/panpf/sketch/decode/CorrectOrientationException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Bitmap recycled. exifOrientation="

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p3}, Lme/panpf/sketch/decode/ImageOrientationCorrector;->toName(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lme/panpf/sketch/decode/CorrectOrientationException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    return-void
.end method

.method abstract decode(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;Landroid/graphics/BitmapFactory$Options;I)Lme/panpf/sketch/decode/DecodeResult;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/DecodeException;
        }
    .end annotation
.end method

.method abstract match(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;)Z
.end method
