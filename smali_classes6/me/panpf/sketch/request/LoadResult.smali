.class public Lme/panpf/sketch/request/LoadResult;
.super Ljava/lang/Object;
.source "LoadResult.java"


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

.field private imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Lme/panpf/sketch/decode/DecodeResult;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lme/panpf/sketch/request/LoadResult;->bitmap:Landroid/graphics/Bitmap;

    .line 34
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/LoadResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 35
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/LoadResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/drawable/SketchGifDrawable;Lme/panpf/sketch/decode/DecodeResult;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lme/panpf/sketch/request/LoadResult;->gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

    .line 41
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/LoadResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 42
    invoke-interface {p2}, Lme/panpf/sketch/decode/DecodeResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/LoadResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 46
    iget-object v0, p0, Lme/panpf/sketch/request/LoadResult;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 1

    .line 50
    iget-object v0, p0, Lme/panpf/sketch/request/LoadResult;->gifDrawable:Lme/panpf/sketch/drawable/SketchGifDrawable;

    return-object v0
.end method

.method public getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;
    .locals 1

    .line 58
    iget-object v0, p0, Lme/panpf/sketch/request/LoadResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-object v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 54
    iget-object v0, p0, Lme/panpf/sketch/request/LoadResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method
