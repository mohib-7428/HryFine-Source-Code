.class public Lme/panpf/sketch/request/DownloadResult;
.super Ljava/lang/Object;
.source "DownloadResult.java"


# instance fields
.field private diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

.field private imageData:[B

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lme/panpf/sketch/request/DownloadResult;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    .line 28
    iput-object p2, p0, Lme/panpf/sketch/request/DownloadResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method

.method public constructor <init>([BLme/panpf/sketch/request/ImageFrom;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lme/panpf/sketch/request/DownloadResult;->imageData:[B

    .line 33
    iput-object p2, p0, Lme/panpf/sketch/request/DownloadResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method


# virtual methods
.method public getDiskCacheEntry()Lme/panpf/sketch/cache/DiskCache$Entry;
    .locals 1

    .line 37
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadResult;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    return-object v0
.end method

.method public getImageData()[B
    .locals 1

    .line 41
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadResult;->imageData:[B

    return-object v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 45
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method

.method public hasData()Z
    .locals 1

    .line 49
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadResult;->diskCacheEntry:Lme/panpf/sketch/cache/DiskCache$Entry;

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/DownloadResult;->imageData:[B

    if-eqz v0, :cond_0

    array-length v0, v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
