.class public Lme/panpf/sketch/drawable/SketchGifFactory;
.super Ljava/lang/Object;
.source "SketchGifFactory.java"


# static fields
.field private static existGifLibrary:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static assetExistGifLibrary()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 58
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->isExistGifLibrary()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 59
    :cond_0
    new-instance v0, Lme/panpf/sketch/decode/NotFoundGifLibraryException;

    invoke-direct {v0}, Lme/panpf/sketch/decode/NotFoundGifLibraryException;-><init>()V

    throw v0
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/ContentResolver;Landroid/net/Uri;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 117
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 118
    new-instance v8, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-object v8
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/AssetFileDescriptor;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 66
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 67
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/AssetFileDescriptor;)V

    return-object v7
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/AssetManager;Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 72
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 73
    new-instance v8, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/AssetManager;Ljava/lang/String;)V

    return-object v8
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/Resources;I)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;,
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 111
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 112
    new-instance v8, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/res/Resources;I)V

    return-object v8
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/File;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 98
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 99
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/File;)V

    return-object v7
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/FileDescriptor;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 92
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 93
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/FileDescriptor;)V

    return-object v7
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/InputStream;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 124
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 125
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/InputStream;)V

    return-object v7
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 105
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 106
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/lang/String;)V

    return-object v7
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/nio/ByteBuffer;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 79
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 80
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/nio/ByteBuffer;)V

    return-object v7
.end method

.method public static createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;[B)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 85
    invoke-static {}, Lme/panpf/sketch/drawable/SketchGifFactory;->assetExistGifLibrary()V

    .line 86
    new-instance v7, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/drawable/SketchGifDrawableImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;[B)V

    return-object v7
.end method

.method public static isExistGifLibrary()Z
    .locals 3

    .line 40
    sget v0, Lme/panpf/sketch/drawable/SketchGifFactory;->existGifLibrary:I

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 41
    const-class v0, Lme/panpf/sketch/drawable/SketchGifFactory;

    monitor-enter v0

    .line 42
    :try_start_0
    sget v2, Lme/panpf/sketch/drawable/SketchGifFactory;->existGifLibrary:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 44
    :try_start_1
    const-string v2, "me.panpf.sketch.gif.BuildConfig"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 45
    const-string v2, "pl.droidsonroids.gif.GifDrawable"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 46
    sput v1, Lme/panpf/sketch/drawable/SketchGifFactory;->existGifLibrary:I
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 48
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    const/4 v2, -0x1

    .line 49
    sput v2, Lme/panpf/sketch/drawable/SketchGifFactory;->existGifLibrary:I

    .line 52
    :cond_0
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 54
    :cond_1
    :goto_1
    sget v0, Lme/panpf/sketch/drawable/SketchGifFactory;->existGifLibrary:I

    if-ne v0, v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return v1
.end method
