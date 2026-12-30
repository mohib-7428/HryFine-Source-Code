.class public Lme/panpf/sketch/datasource/DiskCacheDataSource;
.super Ljava/lang/Object;
.source "DiskCacheDataSource.java"

# interfaces
.implements Lme/panpf/sketch/datasource/DataSource;


# instance fields
.field private diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

.field private fromProcessedCache:Z

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;

.field private length:J


# direct methods
.method public constructor <init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 40
    iput-wide v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->length:J

    .line 44
    iput-object p1, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    .line 45
    iput-object p2, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method


# virtual methods
.method public getDiskCacheEntry()Lme/panpf/sketch/cache/DiskCache$Entry;
    .locals 1

    .line 76
    iget-object v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    return-object v0
.end method

.method public getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 66
    iget-object p1, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    invoke-interface {p1}, Lme/panpf/sketch/cache/DiskCache$Entry;->getFile()Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    invoke-interface {v0}, Lme/panpf/sketch/cache/DiskCache$Entry;->newInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getLength()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-wide v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->length:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    return-wide v0

    .line 60
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    invoke-interface {v0}, Lme/panpf/sketch/cache/DiskCache$Entry;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->length:J

    return-wide v0
.end method

.method public isFromProcessedCache()Z
    .locals 1

    .line 87
    iget-boolean v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->fromProcessedCache:Z

    return v0
.end method

.method public makeGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)Lme/panpf/sketch/drawable/SketchGifDrawable;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/decode/NotFoundGifLibraryException;
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Lme/panpf/sketch/datasource/DiskCacheDataSource;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    iget-object v0, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    invoke-interface {v0}, Lme/panpf/sketch/cache/DiskCache$Entry;->getFile()Ljava/io/File;

    move-result-object v5

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lme/panpf/sketch/drawable/SketchGifFactory;->createGifDrawable(Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/cache/BitmapPool;Ljava/io/File;)Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object p1

    return-object p1
.end method

.method public setFromProcessedCache(Z)Lme/panpf/sketch/datasource/DiskCacheDataSource;
    .locals 0

    .line 91
    iput-boolean p1, p0, Lme/panpf/sketch/datasource/DiskCacheDataSource;->fromProcessedCache:Z

    return-object p0
.end method
