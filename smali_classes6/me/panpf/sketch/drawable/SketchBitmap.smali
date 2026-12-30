.class public abstract Lme/panpf/sketch/drawable/SketchBitmap;
.super Ljava/lang/Object;
.source "SketchBitmap.java"


# instance fields
.field private attrs:Lme/panpf/sketch/decode/ImageAttrs;

.field protected bitmap:Landroid/graphics/Bitmap;

.field private key:Ljava/lang/String;

.field private uri:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 16
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 20
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchBitmap;->bitmap:Landroid/graphics/Bitmap;

    .line 21
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchBitmap;->key:Ljava/lang/String;

    .line 22
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchBitmap;->uri:Ljava/lang/String;

    .line 23
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchBitmap;->attrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-void

    .line 17
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "bitmap is null or recycled"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getAttrs()Lme/panpf/sketch/decode/ImageAttrs;
    .locals 1

    .line 39
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmap;->attrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-object v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 27
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmap;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 49
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmap;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getByteCount()I
    .locals 1

    .line 45
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result v0

    return v0
.end method

.method public abstract getInfo()Ljava/lang/String;
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmap;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchBitmap;->uri:Ljava/lang/String;

    return-object v0
.end method
