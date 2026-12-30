.class public Lme/panpf/sketch/cache/LruMemoryCache;
.super Ljava/lang/Object;
.source "LruMemoryCache.java"

# interfaces
.implements Lme/panpf/sketch/cache/MemoryCache;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "LruMemoryCache"


# instance fields
.field private final cache:Lme/panpf/sketch/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/util/LruCache<",
            "Ljava/lang/String;",
            "Lme/panpf/sketch/drawable/SketchRefBitmap;",
            ">;"
        }
    .end annotation
.end field

.field private closed:Z

.field private context:Landroid/content/Context;

.field private disabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 47
    iput-object p1, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    .line 48
    new-instance p1, Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;

    invoke-direct {p1, p2}, Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;-><init>(I)V

    iput-object p1, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    return-void
.end method


# virtual methods
.method public declared-synchronized clear()V
    .locals 5

    monitor-enter p0

    .line 172
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 173
    monitor-exit p0

    return-void

    .line 176
    :cond_0
    :try_start_1
    const-string v0, "LruMemoryCache"

    const-string v1, "clear. before size: %s"

    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    iget-object v3, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v3}, Lme/panpf/sketch/util/LruCache;->size()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 177
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0}, Lme/panpf/sketch/util/LruCache;->evictAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 178
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 187
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 188
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 190
    :try_start_1
    iput-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z

    .line 192
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0}, Lme/panpf/sketch/util/LruCache;->evictAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 193
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized get(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;
    .locals 3

    monitor-enter p0

    .line 85
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 86
    monitor-exit p0

    return-object v1

    .line 89
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->disabled:Z

    if-eqz v0, :cond_2

    const v0, 0x20002

    .line 90
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 91
    const-string v0, "LruMemoryCache"

    const-string v2, "Disabled. Unable get, key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 93
    :cond_1
    monitor-exit p0

    return-object v1

    .line 96
    :cond_2
    :try_start_2
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/drawable/SketchRefBitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public getMaxSize()J
    .locals 2

    .line 131
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0}, Lme/panpf/sketch/util/LruCache;->maxSize()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public declared-synchronized getSize()J
    .locals 2

    monitor-enter p0

    .line 122
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 123
    monitor-exit p0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 126
    :cond_0
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0}, Lme/panpf/sketch/util/LruCache;->size()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v0, v0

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

.method public declared-synchronized isClosed()Z
    .locals 1

    monitor-enter p0

    .line 182
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public isDisabled()Z
    .locals 1

    .line 155
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->disabled:Z

    return v0
.end method

.method public declared-synchronized put(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)V
    .locals 5

    monitor-enter p0

    .line 53
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 54
    monitor-exit p0

    return-void

    .line 57
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->disabled:Z

    const v1, 0x20002

    if-eqz v0, :cond_2

    .line 58
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 59
    const-string p2, "LruMemoryCache"

    const-string v0, "Disabled. Unable put, key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    :cond_1
    monitor-exit p0

    return-void

    .line 64
    :cond_2
    :try_start_2
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 65
    const-string p2, "LruMemoryCache"

    const-string v0, "Exist. key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 66
    monitor-exit p0

    return-void

    .line 70
    :cond_3
    :try_start_3
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 71
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0}, Lme/panpf/sketch/util/LruCache;->size()I

    move-result v0

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    .line 74
    :goto_0
    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v2, p1, p2}, Lme/panpf/sketch/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 77
    const-string p1, "LruMemoryCache"

    const-string v1, "put. beforeCacheSize=%s. %s. afterCacheSize=%s"

    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    int-to-long v3, v0

    .line 78
    invoke-static {v2, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    iget-object v3, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    .line 79
    invoke-virtual {v3}, Lme/panpf/sketch/util/LruCache;->size()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, p2, v2}, [Ljava/lang/Object;

    move-result-object p2

    .line 77
    invoke-static {p1, v1, p2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 81
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public declared-synchronized remove(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;
    .locals 5

    monitor-enter p0

    .line 101
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 102
    monitor-exit p0

    return-object v1

    .line 105
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->disabled:Z

    const v2, 0x20002

    if-eqz v0, :cond_2

    .line 106
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 107
    const-string v0, "LruMemoryCache"

    const-string v2, "Disabled. Unable remove, key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    :cond_1
    monitor-exit p0

    return-object v1

    .line 112
    :cond_2
    :try_start_2
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/drawable/SketchRefBitmap;

    .line 113
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 114
    const-string v0, "LruMemoryCache"

    const-string v1, "remove. memoryCacheSize: %s"

    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    iget-object v3, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    .line 115
    invoke-virtual {v3}, Lme/panpf/sketch/util/LruCache;->size()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 114
    invoke-static {v0, v1, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 117
    :cond_3
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public setDisabled(Z)V
    .locals 2

    .line 160
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->disabled:Z

    if-eq v0, p1, :cond_1

    .line 161
    iput-boolean p1, p0, Lme/panpf/sketch/cache/LruMemoryCache;->disabled:Z

    .line 162
    const-string v0, "setDisabled. %s"

    const-string v1, "LruMemoryCache"

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 163
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 165
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 198
    iget-object v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruMemoryCache;->getMaxSize()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LruMemoryCache"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(maxSize=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized trimMemory(I)V
    .locals 5

    monitor-enter p0

    .line 136
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruMemoryCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 137
    monitor-exit p0

    return-void

    .line 140
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruMemoryCache;->getSize()J

    move-result-wide v0

    const/16 v2, 0x3c

    if-lt p1, v2, :cond_1

    .line 143
    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v2}, Lme/panpf/sketch/util/LruCache;->evictAll()V

    goto :goto_0

    :cond_1
    const/16 v2, 0x28

    if-lt p1, v2, :cond_2

    .line 145
    iget-object v2, p0, Lme/panpf/sketch/cache/LruMemoryCache;->cache:Lme/panpf/sketch/util/LruCache;

    invoke-virtual {v2}, Lme/panpf/sketch/util/LruCache;->maxSize()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v2, v3}, Lme/panpf/sketch/util/LruCache;->trimToSize(I)V

    .line 148
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruMemoryCache;->getSize()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 149
    const-string v2, "LruMemoryCache"

    const-string v3, "trimMemory. level=%s, released: %s"

    .line 150
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->getTrimLevelName(I)Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Lme/panpf/sketch/cache/LruMemoryCache;->context:Landroid/content/Context;

    invoke-static {v4, v0, v1}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    .line 149
    invoke-static {v2, v3, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 151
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
