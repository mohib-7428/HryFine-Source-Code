.class public Lme/panpf/sketch/datasource/ContentDataSource;
.super Ljava/lang/Object;
.source "ContentDataSource.java"

# interfaces
.implements Lme/panpf/sketch/datasource/DataSource;


# instance fields
.field private contentUri:Landroid/net/Uri;

.field private context:Landroid/content/Context;

.field private length:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 48
    iput-wide v0, p0, Lme/panpf/sketch/datasource/ContentDataSource;->length:J

    .line 51
    iput-object p1, p0, Lme/panpf/sketch/datasource/ContentDataSource;->context:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Lme/panpf/sketch/datasource/ContentDataSource;->contentUri:Landroid/net/Uri;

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

    .line 89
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

    .line 94
    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 95
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 97
    :cond_2
    new-instance v0, Ljava/io/File;

    iget-object p2, p0, Lme/panpf/sketch/datasource/ContentDataSource;->contentUri:Landroid/net/Uri;

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lme/panpf/sketch/util/SketchUtils;->generatorTempFileName(Lme/panpf/sketch/datasource/DataSource;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 100
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/datasource/ContentDataSource;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 104
    :try_start_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v1, 0x400

    .line 110
    new-array v1, v1, [B

    .line 113
    :goto_1
    :try_start_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    const/4 v3, 0x0

    .line 114
    invoke-virtual {p2, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 117
    :cond_3
    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 118
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return-object v0

    :catchall_0
    move-exception v0

    .line 117
    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 118
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    throw v0

    :catch_0
    move-exception p2

    .line 106
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 107
    throw p2
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 127
    sget-object v0, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lme/panpf/sketch/datasource/ContentDataSource;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/datasource/ContentDataSource;->contentUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 60
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ContentResolver.openInputStream() return null. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lme/panpf/sketch/datasource/ContentDataSource;->contentUri:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public declared-synchronized getLength()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 67
    :try_start_0
    iget-wide v0, p0, Lme/panpf/sketch/datasource/ContentDataSource;->length:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 68
    monitor-exit p0

    return-wide v0

    :cond_0
    const/4 v0, 0x0

    .line 73
    :try_start_1
    iget-object v1, p0, Lme/panpf/sketch/datasource/ContentDataSource;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v4, p0, Lme/panpf/sketch/datasource/ContentDataSource;->contentUri:Landroid/net/Uri;

    const-string v5, "r"

    invoke-virtual {v1, v4, v5}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 74
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v2

    :cond_1
    iput-wide v2, p0, Lme/panpf/sketch/datasource/ContentDataSource;->length:J
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    :goto_0
    :try_start_2
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Landroid/content/res/AssetFileDescriptor;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    .line 76
    :try_start_3
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 80
    :goto_1
    :try_start_4
    iget-wide v0, p0, Lme/panpf/sketch/datasource/ContentDataSource;->length:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit p0

    return-wide v0

    .line 78
    :goto_2
    :try_start_5
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->close(Landroid/content/res/AssetFileDescriptor;)V

    throw v1

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method public makeGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lme/panpf/sketch/datasource/ContentDataSource;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 135
    invoke-virtual {p0}, Lme/panpf/sketch/datasource/ContentDataSource;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v4

    iget-object v7, p0, Lme/panpf/sketch/datasource/ContentDataSource;->contentUri:Landroid/net/Uri;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v1 .. v7}, Lme/panpf/sketch/drawable/SketchGifFactory;->createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Landroid/content/ContentResolver;Landroid/net/Uri;)Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object p1

    return-object p1
.end method
