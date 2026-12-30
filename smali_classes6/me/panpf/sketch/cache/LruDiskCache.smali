.class public Lme/panpf/sketch/cache/LruDiskCache;
.super Ljava/lang/Object;
.source "LruDiskCache.java"

# interfaces
.implements Lme/panpf/sketch/cache/DiskCache;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;,
        Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "LruDiskCache"


# instance fields
.field private appVersionCode:I

.field private cache:Lme/panpf/sketch/util/DiskLruCache;

.field private cacheDir:Ljava/io/File;

.field private closed:Z

.field private configuration:Lme/panpf/sketch/Configuration;

.field private context:Landroid/content/Context;

.field private disabled:Z

.field private editLockMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/locks/ReentrantLock;",
            ">;"
        }
    .end annotation
.end field

.field private maxSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lme/panpf/sketch/Configuration;II)V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 66
    iput-object p1, p0, Lme/panpf/sketch/cache/LruDiskCache;->context:Landroid/content/Context;

    .line 67
    iput p4, p0, Lme/panpf/sketch/cache/LruDiskCache;->maxSize:I

    .line 68
    iput p3, p0, Lme/panpf/sketch/cache/LruDiskCache;->appVersionCode:I

    .line 69
    iput-object p2, p0, Lme/panpf/sketch/cache/LruDiskCache;->configuration:Lme/panpf/sketch/Configuration;

    .line 70
    const-string p2, "sketch"

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Lme/panpf/sketch/util/SketchUtils;->getDefaultSketchCacheDir(Landroid/content/Context;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    return-void
.end method


# virtual methods
.method protected checkCacheDir()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected checkDiskCache()Z
    .locals 1

    .line 77
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public declared-synchronized clear()V
    .locals 1

    monitor-enter p0

    .line 296
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 297
    monitor-exit p0

    return-void

    .line 300
    :cond_0
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 302
    :try_start_2
    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache;->delete()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 304
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 306
    iput-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    .line 309
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->installDiskCache()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 310
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 319
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 320
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 323
    :try_start_1
    iput-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z

    .line 325
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 327
    :try_start_2
    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 329
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 331
    iput-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 333
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public declared-synchronized edit(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Editor;
    .locals 3

    monitor-enter p0

    .line 190
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 191
    monitor-exit p0

    return-object v1

    .line 194
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->disabled:Z

    if-eqz v0, :cond_2

    const v0, 0x20002

    .line 195
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 196
    const-string v0, "LruDiskCache"

    const-string v2, "Disabled. Unable edit, key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 198
    :cond_1
    monitor-exit p0

    return-object v1

    .line 201
    :cond_2
    :try_start_2
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkCacheDir()Z

    move-result v0

    if-nez v0, :cond_4

    .line 202
    :cond_3
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->installDiskCache()V

    .line 203
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_4

    .line 204
    monitor-exit p0

    return-object v1

    .line 210
    :cond_4
    :try_start_3
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/cache/LruDiskCache;->keyEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/DiskLruCache;->edit(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 226
    :try_start_4
    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache$ClosedException;->printStackTrace()V

    .line 229
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->installDiskCache()V

    .line 230
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v0, :cond_5

    .line 231
    monitor-exit p0

    return-object v1

    .line 235
    :cond_5
    :try_start_5
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/cache/LruDiskCache;->keyEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lme/panpf/sketch/util/DiskLruCache;->edit(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object p1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    .line 237
    :goto_0
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    move-object p1, v1

    goto :goto_3

    :catch_3
    move-exception v0

    .line 212
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 215
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->installDiskCache()V

    .line 216
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-nez v0, :cond_6

    .line 217
    monitor-exit p0

    return-object v1

    .line 221
    :cond_6
    :try_start_7
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/cache/LruDiskCache;->keyEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lme/panpf/sketch/util/DiskLruCache;->edit(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object p1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_7 .. :try_end_7} :catch_4
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_3

    :catch_4
    move-exception p1

    goto :goto_2

    :catch_5
    move-exception p1

    .line 223
    :goto_2
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :goto_3
    if-eqz p1, :cond_7

    .line 240
    new-instance v1, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;

    invoke-direct {v1, p1}, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;-><init>(Lme/panpf/sketch/util/DiskLruCache$Editor;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_7
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    throw p1
.end method

.method public exist(Ljava/lang/String;)Z
    .locals 3

    .line 129
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 133
    :cond_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->disabled:Z

    if-eqz v0, :cond_2

    const v0, 0x20002

    .line 134
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    const-string v0, "Disabled. Unable judge exist, key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "LruDiskCache"

    invoke-static {v2, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return v1

    .line 141
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0

    if-nez v0, :cond_3

    .line 142
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->installDiskCache()V

    .line 143
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    .line 149
    :cond_3
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/cache/LruDiskCache;->keyEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lme/panpf/sketch/util/DiskLruCache;->exist(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 154
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v1

    :catch_1
    move-exception p1

    .line 151
    invoke-virtual {p1}, Lme/panpf/sketch/util/DiskLruCache$ClosedException;->printStackTrace()V

    return v1
.end method

.method public declared-synchronized get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;
    .locals 3

    monitor-enter p0

    .line 161
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 162
    monitor-exit p0

    return-object v1

    .line 165
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->disabled:Z

    if-eqz v0, :cond_2

    const v0, 0x20002

    .line 166
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 167
    const-string v0, "LruDiskCache"

    const-string v2, "Disabled. Unable get, key=%s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 169
    :cond_1
    monitor-exit p0

    return-object v1

    .line 172
    :cond_2
    :try_start_2
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkCacheDir()Z

    move-result v0

    if-nez v0, :cond_4

    .line 173
    :cond_3
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->installDiskCache()V

    .line 174
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_4

    .line 175
    monitor-exit p0

    return-object v1

    .line 181
    :cond_4
    :try_start_3
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/cache/LruDiskCache;->keyEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/DiskLruCache;->getSimpleSnapshot(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 183
    :goto_0
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_5

    .line 185
    new-instance v1, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;

    invoke-direct {v1, p1, v0}, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEntry;-><init>(Ljava/lang/String;Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_5
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public declared-synchronized getCacheDir()Ljava/io/File;
    .locals 1

    monitor-enter p0

    .line 246
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 2

    monitor-enter p0

    .line 338
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->editLockMap:Ljava/util/Map;

    if-nez v0, :cond_1

    .line 339
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 340
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->editLockMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 341
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->editLockMap:Ljava/util/Map;

    .line 343
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 346
    :cond_1
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->editLockMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/locks/ReentrantLock;

    if-nez v0, :cond_2

    .line 348
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 349
    iget-object v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->editLockMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 351
    :cond_2
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public getMaxSize()J
    .locals 2

    .line 251
    iget v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->maxSize:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public declared-synchronized getSize()J
    .locals 3

    monitor-enter p0

    .line 266
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    .line 267
    monitor-exit p0

    return-wide v1

    .line 270
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruDiskCache;->checkDiskCache()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    .line 271
    monitor-exit p0

    return-wide v1

    .line 274
    :cond_1
    :try_start_2
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;

    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache;->size()J

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method protected declared-synchronized installDiskCache()V
    .locals 9

    monitor-enter p0

    .line 91
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 92
    monitor-exit p0

    return-void

    .line 96
    :cond_0
    :try_start_1
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 98
    :try_start_2
    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 100
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 107
    :cond_1
    :try_start_4
    iget-object v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->context:Landroid/content/Context;

    const-string v2, "sketch"

    const/4 v7, 0x1

    const/16 v8, 0xa

    const/4 v3, 0x1

    const-wide/32 v4, 0xc800000

    const/4 v6, 0x1

    invoke-static/range {v1 .. v8}, Lme/panpf/sketch/util/SketchUtils;->buildCacheDir(Landroid/content/Context;Ljava/lang/String;ZJZZI)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;
    :try_end_4
    .catch Lme/panpf/sketch/util/NoSpaceException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Lme/panpf/sketch/util/UnableCreateDirException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Lme/panpf/sketch/util/UnableCreateFileException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const v0, 0x20002

    .line 114
    :try_start_5
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 115
    const-string v0, "LruDiskCache"

    const-string v1, "diskCacheDir: %s"

    iget-object v2, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 119
    :cond_2
    :try_start_6
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    iget v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->appVersionCode:I

    iget v2, p0, Lme/panpf/sketch/cache/LruDiskCache;->maxSize:I

    int-to-long v2, v2

    const/4 v4, 0x1

    invoke-static {v0, v1, v4, v2, v3}, Lme/panpf/sketch/util/DiskLruCache;->open(Ljava/io/File;IIJ)Lme/panpf/sketch/util/DiskLruCache;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->cache:Lme/panpf/sketch/util/DiskLruCache;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 121
    :try_start_7
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 122
    iget-object v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v1, v0, v2}, Lme/panpf/sketch/ErrorTracker;->onInstallDiskCacheError(Ljava/lang/Exception;Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 124
    :goto_1
    monitor-exit p0

    return-void

    :catch_2
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v0

    goto :goto_2

    :catch_4
    move-exception v0

    .line 109
    :goto_2
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 110
    iget-object v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v1, v0, v2}, Lme/panpf/sketch/ErrorTracker;->onInstallDiskCacheError(Ljava/lang/Exception;Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 111
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    throw v0
.end method

.method public declared-synchronized isClosed()Z
    .locals 1

    monitor-enter p0

    .line 314
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->closed:Z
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

    .line 279
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->disabled:Z

    return v0
.end method

.method public keyEncode(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 261
    invoke-static {p1}, Lme/panpf/sketch/util/SketchMD5Utils;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDisabled(Z)V
    .locals 2

    .line 284
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->disabled:Z

    if-eq v0, p1, :cond_1

    .line 285
    iput-boolean p1, p0, Lme/panpf/sketch/cache/LruDiskCache;->disabled:Z

    .line 286
    const-string v0, "setDisabled. %s"

    const-string v1, "LruDiskCache"

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 287
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 289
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
    .locals 4

    .line 357
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache;->context:Landroid/content/Context;

    iget v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->maxSize:I

    int-to-long v1, v1

    .line 358
    invoke-static {v0, v1, v2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/cache/LruDiskCache;->appVersionCode:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/cache/LruDiskCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LruDiskCache"

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 357
    const-string v1, "%s(maxSize=%s,appVersionCode=%d,cacheDir=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
