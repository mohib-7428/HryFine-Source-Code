.class public Lme/panpf/sketch/drawable/SketchBitmapDrawable;
.super Landroid/graphics/drawable/BitmapDrawable;
.source "SketchBitmapDrawable.java"

# interfaces
.implements Lme/panpf/sketch/drawable/SketchRefDrawable;


# instance fields
.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;

.field private refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V
    .locals 2

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 32
    invoke-virtual {p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 36
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    .line 37
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 41
    invoke-virtual {p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getDensity()I

    move-result p1

    invoke-virtual {p0, p1}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->setTargetDensity(I)V

    return-void

    .line 33
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refBitmap recycled. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 91
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getBitmapConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    return-object v0
.end method

.method public getByteCount()I
    .locals 1

    .line 86
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getByteCount()I

    move-result v0

    return v0
.end method

.method public getExifOrientation()I
    .locals 1

    .line 71
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getExifOrientation()I

    move-result v0

    return v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 76
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public getInfo()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getMimeType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginHeight()I
    .locals 1

    .line 61
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getHeight()I

    move-result v0

    return v0
.end method

.method public getOriginWidth()I
    .locals 1

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getWidth()I

    move-result v0

    return v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isRecycled()Z
    .locals 1

    .line 106
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v0

    return v0
.end method

.method public setIsDisplayed(Ljava/lang/String;Z)V
    .locals 1

    .line 96
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsDisplayed(Ljava/lang/String;Z)V

    return-void
.end method

.method public setIsWaitingUse(Ljava/lang/String;Z)V
    .locals 1

    .line 101
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;->refBitmap:Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsWaitingUse(Ljava/lang/String;Z)V

    return-void
.end method
