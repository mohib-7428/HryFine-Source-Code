.class public Lme/panpf/sketch/decode/BitmapDecodeResult;
.super Ljava/lang/Object;
.source "BitmapDecodeResult.java"

# interfaces
.implements Lme/panpf/sketch/decode/DecodeResult;


# instance fields
.field private banProcess:Z

.field private bitmap:Landroid/graphics/Bitmap;

.field private imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;

.field private processed:Z


# direct methods
.method public constructor <init>(Lme/panpf/sketch/decode/ImageAttrs;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 36
    iput-object p2, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 85
    iget-object v0, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;
    .locals 1

    .line 41
    iget-object v0, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-object v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 46
    iget-object v0, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public isBanProcess()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->banProcess:Z

    return v0
.end method

.method public isProcessed()Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->processed:Z

    return v0
.end method

.method public recycle(Lme/panpf/sketch/cache/BitmapPool;)V
    .locals 1

    .line 78
    iget-object v0, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 79
    invoke-static {v0, p1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    :cond_0
    return-void
.end method

.method public setBanProcess(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;
    .locals 0

    .line 61
    iput-boolean p1, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->banProcess:Z

    return-object p0
.end method

.method public bridge synthetic setBanProcess(Z)Lme/panpf/sketch/decode/DecodeResult;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setBanProcess(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;

    move-result-object p1

    return-object p1
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setImageFrom(Lme/panpf/sketch/request/ImageFrom;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method

.method public setProcessed(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;
    .locals 0

    .line 72
    iput-boolean p1, p0, Lme/panpf/sketch/decode/BitmapDecodeResult;->processed:Z

    return-object p0
.end method

.method public bridge synthetic setProcessed(Z)Lme/panpf/sketch/decode/DecodeResult;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/BitmapDecodeResult;->setProcessed(Z)Lme/panpf/sketch/decode/BitmapDecodeResult;

    move-result-object p1

    return-object p1
.end method
