.class public Lme/panpf/sketch/datasource/FileDataSource;
.super Ljava/lang/Object;
.source "FileDataSource.java"

# interfaces
.implements Lme/panpf/sketch/datasource/DataSource;


# instance fields
.field private file:Ljava/io/File;

.field private length:J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 39
    iput-wide v0, p0, Lme/panpf/sketch/datasource/FileDataSource;->length:J

    .line 42
    iput-object p1, p0, Lme/panpf/sketch/datasource/FileDataSource;->file:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 63
    iget-object p1, p0, Lme/panpf/sketch/datasource/FileDataSource;->file:Ljava/io/File;

    return-object p1
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 69
    sget-object v0, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lme/panpf/sketch/datasource/FileDataSource;->file:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public declared-synchronized getLength()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 53
    :try_start_0
    iget-wide v0, p0, Lme/panpf/sketch/datasource/FileDataSource;->length:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 54
    monitor-exit p0

    return-wide v0

    .line 57
    :cond_0
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/datasource/FileDataSource;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lme/panpf/sketch/datasource/FileDataSource;->length:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 58
    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public makeGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Lme/panpf/sketch/datasource/FileDataSource;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    iget-object v5, p0, Lme/panpf/sketch/datasource/FileDataSource;->file:Ljava/io/File;

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lme/panpf/sketch/drawable/SketchGifFactory;->createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/File;)Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object p1

    return-object p1
.end method
