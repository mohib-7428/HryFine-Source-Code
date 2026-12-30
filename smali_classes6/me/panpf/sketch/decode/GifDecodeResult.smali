.class public Lme/panpf/sketch/decode/GifDecodeResult;
.super Ljava/lang/Object;
.source "GifDecodeResult.java"

# interfaces
.implements Lme/panpf/sketch/decode/DecodeResult;


# instance fields
.field private banProcess:Z

.field private gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

.field private imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;

.field private processed:Z


# direct methods
.method public constructor <init>(Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/drawable/SketchGifDrawable;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lme/panpf/sketch/decode/GifDecodeResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 35
    iput-object p2, p0, Lme/panpf/sketch/decode/GifDecodeResult;->gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

    return-void
.end method


# virtual methods
.method public getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 1

    .line 84
    iget-object v0, p0, Lme/panpf/sketch/decode/GifDecodeResult;->gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

    return-object v0
.end method

.method public getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;
    .locals 1

    .line 40
    iget-object v0, p0, Lme/panpf/sketch/decode/GifDecodeResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-object v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 45
    iget-object v0, p0, Lme/panpf/sketch/decode/GifDecodeResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public isBanProcess()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lme/panpf/sketch/decode/GifDecodeResult;->banProcess:Z

    return v0
.end method

.method public isProcessed()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lme/panpf/sketch/decode/GifDecodeResult;->processed:Z

    return v0
.end method

.method public recycle(Lme/panpf/sketch/cache/BitmapPool;)V
    .locals 0

    .line 77
    iget-object p1, p0, Lme/panpf/sketch/decode/GifDecodeResult;->gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

    if-eqz p1, :cond_0

    .line 78
    invoke-interface {p1}, Lme/panpf/sketch/drawable/SketchGifDrawable;->recycle()V

    :cond_0
    return-void
.end method

.method public bridge synthetic setBanProcess(Z)Lme/panpf/sketch/decode/DecodeResult;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/GifDecodeResult;->setBanProcess(Z)Lme/panpf/sketch/decode/GifDecodeResult;

    move-result-object p1

    return-object p1
.end method

.method public setBanProcess(Z)Lme/panpf/sketch/decode/GifDecodeResult;
    .locals 0

    .line 60
    iput-boolean p1, p0, Lme/panpf/sketch/decode/GifDecodeResult;->banProcess:Z

    return-object p0
.end method

.method public setImageFrom(Lme/panpf/sketch/request/ImageFrom;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lme/panpf/sketch/decode/GifDecodeResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method

.method public bridge synthetic setProcessed(Z)Lme/panpf/sketch/decode/DecodeResult;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lme/panpf/sketch/decode/GifDecodeResult;->setProcessed(Z)Lme/panpf/sketch/decode/GifDecodeResult;

    move-result-object p1

    return-object p1
.end method

.method public setProcessed(Z)Lme/panpf/sketch/decode/GifDecodeResult;
    .locals 0

    .line 71
    iput-boolean p1, p0, Lme/panpf/sketch/decode/GifDecodeResult;->processed:Z

    return-object p0
.end method
