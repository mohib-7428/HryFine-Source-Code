.class public Lme/panpf/sketch/datasource/ByteArrayDataSource;
.super Ljava/lang/Object;
.source "ByteArrayDataSource.java"

# interfaces
.implements Lme/panpf/sketch/datasource/DataSource;


# instance fields
.field private data:[B

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;


# direct methods
.method public constructor <init>([BLme/panpf/sketch/request/ImageFrom;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lme/panpf/sketch/datasource/ByteArrayDataSource;->data:[B

    .line 47
    iput-object p2, p0, Lme/panpf/sketch/datasource/ByteArrayDataSource;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method


# virtual methods
.method public getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 67
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 72
    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 73
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 75
    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lme/panpf/sketch/util/SketchUtils;->generatorTempFileName(Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/datasource/ByteArrayDataSource;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 82
    :try_start_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v1, 0x400

    .line 88
    new-array v1, v1, [B

    .line 91
    :goto_1
    :try_start_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    const/4 v3, 0x0

    .line 92
    invoke-virtual {p2, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 95
    :cond_3
    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 96
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return-object v0

    :catchall_0
    move-exception v0

    .line 95
    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 96
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw v0

    :catch_0
    move-exception p2

    .line 84
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 85
    throw p2
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 105
    iget-object v0, p0, Lme/panpf/sketch/datasource/ByteArrayDataSource;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Lme/panpf/sketch/datasource/ByteArrayDataSource;->data:[B

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lme/panpf/sketch/datasource/ByteArrayDataSource;->data:[B

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public makeGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lme/panpf/sketch/datasource/ByteArrayDataSource;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    iget-object v5, p0, Lme/panpf/sketch/datasource/ByteArrayDataSource;->data:[B

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lme/panpf/sketch/drawable/SketchGifFactory;->createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;[B)Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object p1

    return-object p1
.end method
