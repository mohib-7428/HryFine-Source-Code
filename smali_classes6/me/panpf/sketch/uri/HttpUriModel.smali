.class public Lme/panpf/sketch/uri/HttpUriModel;
.super Lme/panpf/sketch/uri/UriModel;
.source "HttpUriModel.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "HttpUriModel"

.field public static final SCHEME:Ljava/lang/String; = "http://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lme/panpf/sketch/uri/UriModel;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 50
    const-string v0, "HttpUriModel"

    if-eqz p3, :cond_2

    .line 51
    invoke-virtual {p3}, Lme/panpf/sketch/request/DownloadResult;->getDiskCacheEntry()Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 53
    new-instance p2, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    invoke-virtual {p3}, Lme/panpf/sketch/request/DownloadResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/datasource/DiskCacheDataSource;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p2

    .line 56
    :cond_0
    invoke-virtual {p3}, Lme/panpf/sketch/request/DownloadResult;->getImageData()[B

    move-result-object p1

    if-eqz p1, :cond_1

    .line 57
    array-length v1, p1

    if-lez v1, :cond_1

    .line 58
    new-instance p2, Lme/panpf/sketch/datasource/ByteArrayDataSource;

    invoke-virtual {p3}, Lme/panpf/sketch/request/DownloadResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/datasource/ByteArrayDataSource;-><init>([BLme/panpf/sketch/request/ImageFrom;)V

    return-object p2

    .line 61
    :cond_1
    const-string p1, "Not found data from download result. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-static {v0, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    new-instance p2, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p2, p1}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 65
    :cond_2
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object p1

    .line 66
    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/HttpUriModel;->getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 68
    new-instance p2, Lme/panpf/sketch/datasource/DiskCacheDataSource;

    sget-object p3, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {p2, p1, p3}, Lme/panpf/sketch/datasource/DiskCacheDataSource;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    return-object p2

    .line 71
    :cond_3
    const-string p1, "Not found disk cache. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 72
    invoke-static {v0, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    new-instance p2, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p2, p1}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public isFromNet()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 39
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
