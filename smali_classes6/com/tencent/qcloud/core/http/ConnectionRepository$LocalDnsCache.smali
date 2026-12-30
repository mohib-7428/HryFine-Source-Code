.class Lcom/tencent/qcloud/core/http/ConnectionRepository$LocalDnsCache;
.super Ljava/lang/Object;
.source "ConnectionRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/qcloud/core/http/ConnectionRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LocalDnsCache"
.end annotation


# instance fields
.field private cacheFilePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 187
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "/cosSdkDnsCache.db"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/qcloud/core/http/ConnectionRepository$LocalDnsCache;->cacheFilePath:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method declared-synchronized loadFromLocal()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;"
        }
    .end annotation

    monitor-enter p0

    .line 206
    :try_start_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/ConnectionRepository$LocalDnsCache;->cacheFilePath:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 207
    monitor-exit p0

    return-object v1

    .line 210
    :cond_0
    :try_start_1
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/QCloudUtils;->readBytesFromFile(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 213
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/QCloudUtils;->toObject([B)Ljava/lang/Object;

    move-result-object v0

    .line 214
    instance-of v2, v0, Ljava/util/Map;

    if-eqz v2, :cond_1

    .line 215
    check-cast v0, Ljava/util/Map;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 218
    :cond_1
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method declared-synchronized save2Local(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;)V"
        }
    .end annotation

    monitor-enter p0

    .line 195
    :try_start_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/ConnectionRepository$LocalDnsCache;->cacheFilePath:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 196
    monitor-exit p0

    return-void

    .line 199
    :cond_0
    :try_start_1
    invoke-static {p1}, Lcom/tencent/qcloud/core/util/QCloudUtils;->toBytes(Ljava/lang/Object;)[B

    move-result-object p1

    .line 200
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/ConnectionRepository$LocalDnsCache;->cacheFilePath:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/tencent/qcloud/core/util/QCloudUtils;->writeToFile(Ljava/lang/String;[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 201
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
