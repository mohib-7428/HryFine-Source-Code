.class public Lme/panpf/sketch/cache/LruBitmapPool;
.super Ljava/lang/Object;
.source "LruBitmapPool.java"

# interfaces
.implements Lme/panpf/sketch/cache/BitmapPool;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/cache/LruBitmapPool$NullBitmapTracker;,
        Lme/panpf/sketch/cache/LruBitmapPool$ThrowingBitmapTracker;,
        Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;
    }
.end annotation


# static fields
.field private static final DEFAULT_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final NAME:Ljava/lang/String; = "LruBitmapPool"


# instance fields
.field private final allowedConfigs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/graphics/Bitmap$Config;",
            ">;"
        }
    .end annotation
.end field

.field private closed:Z

.field private context:Landroid/content/Context;

.field private currentSize:I

.field private disabled:Z

.field private evictions:I

.field private hits:I

.field private final initialMaxSize:I

.field private maxSize:I

.field private misses:I

.field private puts:I

.field private final strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

.field private final tracker:Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lme/panpf/sketch/cache/LruBitmapPool;->DEFAULT_CONFIG:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 63
    invoke-static {}, Lme/panpf/sketch/cache/LruBitmapPool;->getDefaultStrategy()Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    move-result-object v0

    invoke-static {}, Lme/panpf/sketch/cache/LruBitmapPool;->getDefaultAllowedConfigs()Ljava/util/Set;

    move-result-object v1

    invoke-direct {p0, p1, p2, v0, v1}, Lme/panpf/sketch/cache/LruBitmapPool;-><init>(Landroid/content/Context;ILme/panpf/sketch/cache/recycle/LruPoolStrategy;Ljava/util/Set;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/Set<",
            "Landroid/graphics/Bitmap$Config;",
            ">;)V"
        }
    .end annotation

    .line 74
    invoke-static {}, Lme/panpf/sketch/cache/LruBitmapPool;->getDefaultStrategy()Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, p3}, Lme/panpf/sketch/cache/LruBitmapPool;-><init>(Landroid/content/Context;ILme/panpf/sketch/cache/recycle/LruPoolStrategy;Ljava/util/Set;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;ILme/panpf/sketch/cache/recycle/LruPoolStrategy;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Lme/panpf/sketch/cache/recycle/LruPoolStrategy;",
            "Ljava/util/Set<",
            "Landroid/graphics/Bitmap$Config;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->context:Landroid/content/Context;

    .line 50
    iput p2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->initialMaxSize:I

    .line 51
    iput p2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    .line 52
    iput-object p3, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    .line 53
    iput-object p4, p0, Lme/panpf/sketch/cache/LruBitmapPool;->allowedConfigs:Ljava/util/Set;

    .line 54
    new-instance p1, Lme/panpf/sketch/cache/LruBitmapPool$NullBitmapTracker;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lme/panpf/sketch/cache/LruBitmapPool$NullBitmapTracker;-><init>(Lme/panpf/sketch/cache/LruBitmapPool$1;)V

    iput-object p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->tracker:Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;

    return-void
.end method

.method private dump()V
    .locals 0

    .line 311
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->dumpUnchecked()V

    return-void
.end method

.method private dumpUnchecked()V
    .locals 8

    const v0, 0x20002

    .line 315
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->hits:I

    .line 317
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->misses:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->puts:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->evictions:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    .line 316
    const-string v1, "LruBitmapPool"

    const-string v2, "Hits=%d, misses=%d, puts=%d, evictions=%d, currentSize=%d, maxSize=%d, Strategy=%s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void
.end method

.method private evict()V
    .locals 1

    .line 208
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 212
    :cond_0
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    invoke-direct {p0, v0}, Lme/panpf/sketch/cache/LruBitmapPool;->trimToSize(I)V

    return-void
.end method

.method private static getDefaultAllowedConfigs()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/graphics/Bitmap$Config;",
            ">;"
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 89
    invoke-static {}, Landroid/graphics/Bitmap$Config;->values()[Landroid/graphics/Bitmap$Config;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x0

    .line 91
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 93
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private static getDefaultStrategy()Lme/panpf/sketch/cache/recycle/LruPoolStrategy;
    .locals 1

    .line 80
    new-instance v0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy;

    invoke-direct {v0}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy;-><init>()V

    return-object v0
.end method

.method private declared-synchronized trimToSize(I)V
    .locals 5

    monitor-enter p0

    .line 290
    :goto_0
    :try_start_0
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    if-le v0, p1, :cond_2

    .line 291
    iget-object v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v0}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->removeLast()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    .line 293
    const-string p1, "LruBitmapPool"

    const-string v0, "Size mismatch, resetting"

    invoke-static {p1, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->dumpUnchecked()V

    const/4 p1, 0x0

    .line 295
    iput p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    monitor-exit p0

    return-void

    :cond_0
    const v1, 0x20002

    .line 299
    :try_start_1
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 300
    const-string v1, "LruBitmapPool"

    const-string v2, "Evicting bitmap=%s,%s"

    iget-object v3, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v3, v0}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 302
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->tracker:Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;

    invoke-interface {v1, v0}, Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;->remove(Landroid/graphics/Bitmap;)V

    .line 303
    iget v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    iget-object v2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v2, v0}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->getSize(Landroid/graphics/Bitmap;)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    .line 304
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 305
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->evictions:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->evictions:I

    .line 306
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->dump()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 308
    :cond_2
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


# virtual methods
.method public declared-synchronized clear()V
    .locals 5

    monitor-enter p0

    .line 269
    :try_start_0
    const-string v0, "LruBitmapPool"

    const-string v1, "clear. before size %s"

    iget-object v2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->getSize()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v0, 0x0

    .line 271
    invoke-direct {p0, v0}, Lme/panpf/sketch/cache/LruBitmapPool;->trimToSize(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 272
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 281
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 282
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 285
    :try_start_1
    iput-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z

    const/4 v0, 0x0

    .line 286
    invoke-direct {p0, v0}, Lme/panpf/sketch/cache/LruBitmapPool;->trimToSize(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 287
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

.method public declared-synchronized get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 0

    monitor-enter p0

    .line 177
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lme/panpf/sketch/cache/LruBitmapPool;->getDirty(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 182
    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->eraseColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    :cond_0
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getDirty(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 5

    monitor-enter p0

    .line 139
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 140
    monitor-exit p0

    return-object v1

    .line 143
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->disabled:Z

    const v2, 0x20002

    if-eqz v0, :cond_2

    .line 144
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 145
    const-string v0, "LruBitmapPool"

    const-string v2, "Disabled. Unable get, bitmap=%s,%s"

    iget-object v3, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v3, p1, p2, p3}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 147
    :cond_1
    monitor-exit p0

    return-object v1

    .line 153
    :cond_2
    :try_start_2
    iget-object v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    if-eqz p3, :cond_3

    move-object v1, p3

    goto :goto_0

    :cond_3
    sget-object v1, Lme/panpf/sketch/cache/LruBitmapPool;->DEFAULT_CONFIG:Landroid/graphics/Bitmap$Config;

    :goto_0
    invoke-interface {v0, p1, p2, v1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_5

    .line 155
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 156
    const-string v2, "LruBitmapPool"

    const-string v3, "Missing bitmap=%s"

    iget-object v4, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v4, p1, p2, p3}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, v3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 158
    :cond_4
    iget p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->misses:I

    add-int/2addr p1, v1

    iput p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->misses:I

    goto :goto_1

    .line 160
    :cond_5
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 161
    const-string v2, "LruBitmapPool"

    const-string v3, "Get bitmap=%s,%s"

    iget-object v4, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v4, p1, p2, p3}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, v3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 163
    :cond_6
    iget p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->hits:I

    add-int/2addr p1, v1

    iput p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->hits:I

    .line 164
    iget p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    iget-object p2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {p2, v0}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->getSize(Landroid/graphics/Bitmap;)I

    move-result p2

    sub-int/2addr p1, p2

    iput p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    .line 165
    iget-object p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->tracker:Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;

    invoke-interface {p1, v0}, Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;->remove(Landroid/graphics/Bitmap;)V

    .line 167
    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V

    .line 170
    :goto_1
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->dump()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 172
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public getMaxSize()I
    .locals 1

    .line 217
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    return v0
.end method

.method public getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 8

    .line 191
    invoke-virtual {p0, p1, p2, p3}, Lme/panpf/sketch/cache/LruBitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1

    .line 193
    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const p1, 0x20002

    .line 195
    invoke-static {p1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 196
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    .line 197
    array-length p2, p1

    const/4 p3, 0x1

    if-le p2, p3, :cond_0

    aget-object p1, p1, p3

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    aget-object p1, p1, p2

    .line 199
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 200
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p1

    .line 198
    const-string p2, "LruBitmapPool"

    const-string p3, "Make bitmap. info:%dx%d,%s,%s - %s.%s:%d"

    invoke-static {p2, p3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    return-object v0
.end method

.method public getSize()I
    .locals 1

    .line 222
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    return v0
.end method

.method public declared-synchronized isClosed()Z
    .locals 1

    monitor-enter p0

    .line 276
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z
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

    .line 237
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->disabled:Z

    return v0
.end method

.method public declared-synchronized put(Landroid/graphics/Bitmap;)Z
    .locals 8

    monitor-enter p0

    .line 98
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 99
    monitor-exit p0

    return v1

    .line 102
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->disabled:Z

    const v2, 0x20002

    if-eqz v0, :cond_2

    .line 103
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 104
    const-string v0, "LruBitmapPool"

    const-string v2, "Disabled. Unable put, bitmap=%s,%s"

    iget-object v3, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v3, p1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    :cond_1
    monitor-exit p0

    return v1

    :cond_2
    if-eqz p1, :cond_6

    .line 113
    :try_start_2
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->getSize(Landroid/graphics/Bitmap;)I

    move-result v0

    iget v3, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    if-gt v0, v3, :cond_5

    iget-object v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->allowedConfigs:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 120
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->getSize(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 121
    iget-object v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v1, p1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->put(Landroid/graphics/Bitmap;)V

    .line 122
    iget-object v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->tracker:Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;

    invoke-interface {v1, p1}, Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;->add(Landroid/graphics/Bitmap;)V

    .line 124
    iget v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->puts:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->puts:I

    .line 125
    iget v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->currentSize:I

    .line 127
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 128
    const-string v0, "LruBitmapPool"

    const-string v1, "Put bitmap in pool=%s,%s"

    iget-object v2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v2, p1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 130
    :cond_4
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->dump()V

    .line 132
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->evict()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 133
    monitor-exit p0

    return v3

    .line 114
    :cond_5
    :goto_0
    :try_start_3
    const-string v0, "LruBitmapPool"

    const-string v2, "Reject bitmap from pool, bitmap: %s, is recycled: %s, is mutable: %s, is allowed config: %s, %s"

    iget-object v3, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    .line 115
    invoke-interface {v3, p1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->logBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-object v6, p0, Lme/panpf/sketch/cache/LruBitmapPool;->allowedConfigs:Ljava/util/Set;

    .line 116
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v3, v4, v5, v6, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 114
    invoke-static {v0, v2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 117
    monitor-exit p0

    return v1

    .line 111
    :cond_6
    :try_start_4
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Bitmap must not be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public setDisabled(Z)V
    .locals 2

    .line 242
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->disabled:Z

    if-eq v0, p1, :cond_1

    .line 243
    iput-boolean p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->disabled:Z

    .line 244
    const-string v0, "setDisabled. %s"

    const-string v1, "LruBitmapPool"

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 245
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 247
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized setSizeMultiplier(F)V
    .locals 1

    monitor-enter p0

    .line 227
    :try_start_0
    iget-boolean v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 228
    monitor-exit p0

    return-void

    .line 231
    :cond_0
    :try_start_1
    iget v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->initialMaxSize:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    .line 232
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->evict()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 233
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

.method public toString()Ljava/lang/String;
    .locals 4

    .line 324
    iget-object v0, p0, Lme/panpf/sketch/cache/LruBitmapPool;->context:Landroid/content/Context;

    .line 325
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->getMaxSize()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/cache/LruBitmapPool;->strategy:Lme/panpf/sketch/cache/recycle/LruPoolStrategy;

    invoke-interface {v1}, Lme/panpf/sketch/cache/recycle/LruPoolStrategy;->getKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->allowedConfigs:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LruBitmapPool"

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 324
    const-string v1, "%s(maxSize=%s,strategy=%s,allowedConfigs=%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized trimMemory(I)V
    .locals 5

    monitor-enter p0

    .line 255
    :try_start_0
    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->getSize()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x3c

    if-lt p1, v2, :cond_0

    const/4 v2, 0x0

    .line 258
    invoke-direct {p0, v2}, Lme/panpf/sketch/cache/LruBitmapPool;->trimToSize(I)V

    goto :goto_0

    :cond_0
    const/16 v2, 0x28

    if-lt p1, v2, :cond_1

    .line 260
    iget v2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->maxSize:I

    div-int/lit8 v2, v2, 0x2

    invoke-direct {p0, v2}, Lme/panpf/sketch/cache/LruBitmapPool;->trimToSize(I)V

    .line 263
    :cond_1
    :goto_0
    iget-object v2, p0, Lme/panpf/sketch/cache/LruBitmapPool;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lme/panpf/sketch/cache/LruBitmapPool;->getSize()I

    move-result v3

    int-to-long v3, v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    .line 264
    const-string v1, "LruBitmapPool"

    const-string v2, "trimMemory. level=%s, released: %s"

    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->getTrimLevelName(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
