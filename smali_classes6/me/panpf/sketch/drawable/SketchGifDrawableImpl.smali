.class public Lme/panpf/sketch/drawable/SketchGifDrawableImpl;
.super Lpl/droidsonroids/gif/GifDrawable;
.source "SketchGifDrawableImpl.java"

# interfaces
.implements Lme/panpf/sketch/drawable/SketchGifDrawable;


# static fields
.field private static final NAME:Ljava/lang/String; = "SketchGifDrawableImpl"


# instance fields
.field private bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

.field private imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;

.field private key:Ljava/lang/String;

.field private listenerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;",
            "Lpl/droidsonroids/gif/AnimationListener;",
            ">;"
        }
    .end annotation
.end field

.field private uri:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-direct {p0, p6, p7}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 141
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 142
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 143
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 144
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 145
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/AssetFileDescriptor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Landroid/content/res/AssetFileDescriptor;)V

    .line 61
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 63
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 64
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 65
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/AssetManager;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-direct {p0, p6, p7}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V

    .line 71
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 72
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 73
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 74
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 75
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/Resources;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    invoke-direct {p0, p6, p7}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Landroid/content/res/Resources;I)V

    .line 131
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 132
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 133
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 134
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 135
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Ljava/io/File;)V

    .line 111
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 112
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 113
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 114
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 115
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/FileDescriptor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Ljava/io/FileDescriptor;)V

    .line 101
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 102
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 103
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 104
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 105
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Ljava/io/InputStream;)V

    .line 151
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 152
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 153
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 154
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 155
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Ljava/lang/String;)V

    .line 121
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 122
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 123
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 124
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 125
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/nio/ByteBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>(Ljava/nio/ByteBuffer;)V

    .line 81
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 82
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 83
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 84
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 85
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-direct {p0, p6}, Lpl/droidsonroids/gif/GifDrawable;-><init>([B)V

    .line 91
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    .line 92
    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    .line 93
    iput-object p3, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    .line 94
    iput-object p4, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 95
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method


# virtual methods
.method public addAnimationListener(Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)V
    .locals 2

    .line 232
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->listenerMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 233
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->listenerMap:Ljava/util/Map;

    .line 237
    :cond_0
    new-instance v0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl$1;

    invoke-direct {v0, p0, p1}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl$1;-><init>(Lme/panpf/sketch/drawable/SketchGifDrawableImpl;Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)V

    .line 243
    invoke-virtual {p0, v0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->addAnimationListener(Lpl/droidsonroids/gif/AnimationListener;)V

    .line 244
    iget-object v1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->listenerMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public followPageVisible(ZZ)V
    .locals 0

    if-eqz p1, :cond_0

    .line 260
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->start()V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    const/4 p1, 0x0

    .line 264
    invoke-virtual {p0, p1}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->seekToFrame(I)V

    .line 265
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->stop()V

    goto :goto_0

    .line 267
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->stop()V

    :goto_0
    return-void
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 227
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->mBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->mBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getByteCount()I
    .locals 2

    .line 222
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->getAllocationByteCount()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public getExifOrientation()I
    .locals 1

    .line 206
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getExifOrientation()I

    move-result v0

    return v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 211
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public getInfo()Ljava/lang/String;
    .locals 9

    .line 216
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->getOriginWidth()I

    move-result v1

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->getOriginHeight()I

    move-result v2

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->getMimeType()Ljava/lang/String;

    move-result-object v3

    .line 217
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->getExifOrientation()I

    move-result v4

    iget-object v5, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->mBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->getAllocationByteCount()J

    move-result-wide v6

    const/4 v8, 0x0

    .line 216
    const-string v0, "SketchGifDrawableImpl"

    invoke-static/range {v0 .. v8}, Lme/panpf/sketch/util/SketchUtils;->makeImageInfo(Ljava/lang/String;IILjava/lang/String;ILandroid/graphics/Bitmap;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 201
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getMimeType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginHeight()I
    .locals 1

    .line 196
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getHeight()I

    move-result v0

    return v0
.end method

.method public getOriginWidth()I
    .locals 1

    .line 191
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getWidth()I

    move-result v0

    return v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->uri:Ljava/lang/String;

    return-object v0
.end method

.method protected makeBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 1

    .line 160
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    if-eqz v0, :cond_0

    .line 161
    invoke-interface {v0, p1, p2, p3}, Lme/panpf/sketch/cache/BitmapPool;->getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 163
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lpl/droidsonroids/gif/GifDrawable;->makeBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected recycleBitmap()V
    .locals 2

    .line 168
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->mBuffer:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 172
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    if-eqz v0, :cond_1

    .line 173
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->mBuffer:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-static {v0, v1}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    goto :goto_0

    .line 175
    :cond_1
    invoke-super {p0}, Lpl/droidsonroids/gif/GifDrawable;->recycleBitmap()V

    :goto_0
    return-void
.end method

.method public removeAnimationListener(Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)Z
    .locals 2

    .line 249
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->listenerMap:Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 253
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->listenerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lpl/droidsonroids/gif/AnimationListener;

    if-eqz p1, :cond_1

    .line 254
    invoke-virtual {p0, p1}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->removeAnimationListener(Lpl/droidsonroids/gif/AnimationListener;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method
