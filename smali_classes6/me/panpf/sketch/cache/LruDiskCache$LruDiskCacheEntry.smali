.class public Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;
.super Ljava/lang/Object;
.source "LruDiskCache.java"

# interfaces
.implements Lme/panpf/sketch/cache/DiskCache$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/LruDiskCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LruDiskCacheEntry"
.end annotation


# instance fields
.field private key:Ljava/lang/String;

.field private snapshot:Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;)V
    .locals 0

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 366
    iput-object p1, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->key:Ljava/lang/String;

    .line 367
    iput-object p2, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->snapshot:Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    return-void
.end method


# virtual methods
.method public delete()Z
    .locals 3

    const/4 v0, 0x0

    .line 391
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->snapshot:Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    invoke-virtual {v1}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->getDiskLruCache()Lme/panpf/sketch/util/DiskLruCache;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->snapshot:Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    invoke-virtual {v2}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lme/panpf/sketch/util/DiskLruCache;->remove(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v1

    .line 397
    invoke-virtual {v1}, Lme/panpf/sketch/util/DiskLruCache$ClosedException;->printStackTrace()V

    return v0

    :catch_1
    move-exception v1

    .line 394
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    return v0
.end method

.method public getFile()Ljava/io/File;
    .locals 2

    .line 379
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->snapshot:Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->getFile(I)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 385
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->key:Ljava/lang/String;

    return-object v0
.end method

.method public newInputStream()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 373
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;->snapshot:Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->newInputStream(I)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
