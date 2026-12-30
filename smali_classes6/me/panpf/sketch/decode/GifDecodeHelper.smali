.class public Lme/panpf/sketch/decode/GifDecodeHelper;
.super Lme/panpf/sketch/decode/DecodeHelper;
.source "GifDecodeHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lme/panpf/sketch/decode/DecodeHelper;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;Landroid/graphics/BitmapFactory$Options;I)Lme/panpf/sketch/decode/DecodeResult;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/DecodeException;
        }
    .end annotation

    .line 53
    :try_start_0
    new-instance p3, Lme/panpf/sketch/decode/ImageAttrs;

    iget-object p5, p4, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget v0, p4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v1, p4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {p3, p5, v0, v1, p6}, Lme/panpf/sketch/decode/ImageAttrs;-><init>(Ljava/lang/String;III)V

    .line 54
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p5

    invoke-virtual {p5}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p5

    .line 55
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getKey()Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p6, v0, p3, p5}, Lme/panpf/sketch/datasource/DataSource;->makeGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object p2

    .line 57
    new-instance p5, Lme/panpf/sketch/decode/GifDecodeResult;

    invoke-direct {p5, p3, p2}, Lme/panpf/sketch/decode/GifDecodeResult;-><init>(Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/drawable/SketchGifDrawable;)V

    const/4 p2, 0x1

    invoke-virtual {p5, p2}, Lme/panpf/sketch/decode/GifDecodeResult;->setBanProcess(Z)Lme/panpf/sketch/decode/GifDecodeResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lme/panpf/sketch/decode/NotFoundGifLibraryException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ExceptionInInitializerError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p2

    .line 66
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v0

    .line 67
    iget v3, p4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, p4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget-object v5, p4, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    move-object v1, p2

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lme/panpf/sketch/ErrorTracker;->onDecodeGifImageError(Ljava/lang/Throwable;Lme/panpf/sketch/request/LoadRequest;IILjava/lang/String;)V

    .line 68
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_CREATE_GIF_DRAWABLE:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, p2, p3}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    .line 63
    :goto_0
    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object p1

    invoke-virtual {p1, p2}, Lme/panpf/sketch/ErrorTracker;->onNotFoundGifSoError(Ljava/lang/Throwable;)V

    .line 64
    new-instance p1, Lme/panpf/sketch/decode/DecodeException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DECODE_NO_MATCHING_GIF_SO:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p1, p2, p3}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p1

    :catch_2
    move-exception p1

    .line 61
    new-instance p2, Lme/panpf/sketch/decode/DecodeException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DECODE_NOT_FOUND_GIF_LIBRARY:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2

    :catch_3
    move-exception p1

    .line 59
    new-instance p2, Lme/panpf/sketch/decode/DecodeException;

    sget-object p3, Lme/panpf/sketch/request/ErrorCause;->DECODE_FILE_IO_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/decode/DecodeException;-><init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V

    throw p2
.end method

.method public match(Lme/panpf/sketch/request/LoadRequest;Lme/panpf/sketch/datasource/DataSource;Lme/panpf/sketch/decode/ImageType;Landroid/graphics/BitmapFactory$Options;)Z
    .locals 0

    if-eqz p3, :cond_1

    .line 38
    sget-object p2, Lme/panpf/sketch/decode/ImageType;->GIF:Lme/panpf/sketch/decode/ImageType;

    if-ne p3, p2, :cond_1

    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadRequest;->getOptions()Lme/panpf/sketch/request/LoadOptions;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/LoadOptions;->isDecodeGifImage()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 39
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->isExistGifLibrary()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 42
    :cond_0
    const-string p1, "GifDecodeHelper"

    const-string p2, "Not found libpl_droidsonroids_gif.so. Please go to \u201chttps://github.com/panpf/sketch\u201d find how to import the sketch-gif library"

    invoke-static {p1, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
