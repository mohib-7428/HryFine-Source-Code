.class public Lme/panpf/sketch/util/ObjectPool;
.super Ljava/lang/Object;
.source "ObjectPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/util/ObjectPool$CacheStatus;,
        Lme/panpf/sketch/util/ObjectPool$ObjectFactory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final MAX_POOL_SIZE:I = 0xa


# instance fields
.field private cacheQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final editLock:Ljava/lang/Object;

.field private maxPoolSize:I

.field private objectFactory:Lme/panpf/sketch/util/ObjectPool$ObjectFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/util/ObjectPool$ObjectFactory<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    const/16 v0, 0xa

    .line 60
    invoke-direct {p0, p1, v0}, Lme/panpf/sketch/util/ObjectPool;-><init>(Ljava/lang/Class;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;I)V"
        }
    .end annotation

    .line 42
    new-instance v0, Lme/panpf/sketch/util/ObjectPool$1;

    invoke-direct {v0, p1}, Lme/panpf/sketch/util/ObjectPool$1;-><init>(Ljava/lang/Class;)V

    invoke-direct {p0, v0, p2}, Lme/panpf/sketch/util/ObjectPool;-><init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;I)V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/panpf/sketch/util/ObjectPool$ObjectFactory<",
            "TT;>;)V"
        }
    .end annotation

    const/16 v0, 0xa

    .line 38
    invoke-direct {p0, p1, v0}, Lme/panpf/sketch/util/ObjectPool;-><init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;I)V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/panpf/sketch/util/ObjectPool$ObjectFactory<",
            "TT;>;I)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/util/ObjectPool;->editLock:Ljava/lang/Object;

    .line 31
    iput-object p1, p0, Lme/panpf/sketch/util/ObjectPool;->objectFactory:Lme/panpf/sketch/util/ObjectPool$ObjectFactory;

    .line 32
    iput p2, p0, Lme/panpf/sketch/util/ObjectPool;->maxPoolSize:I

    .line 33
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 85
    iget-object v0, p0, Lme/panpf/sketch/util/ObjectPool;->editLock:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->clear()V

    .line 87
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public get()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/util/ObjectPool;->editLock:Ljava/lang/Object;

    monitor-enter v0

    .line 65
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->objectFactory:Lme/panpf/sketch/util/ObjectPool$ObjectFactory;

    invoke-interface {v1}, Lme/panpf/sketch/util/ObjectPool$ObjectFactory;->newObject()Ljava/lang/Object;

    move-result-object v1

    .line 66
    :goto_0
    instance-of v2, v1, Lme/panpf/sketch/util/ObjectPool$CacheStatus;

    if-eqz v2, :cond_1

    .line 67
    move-object v2, v1

    check-cast v2, Lme/panpf/sketch/util/ObjectPool$CacheStatus;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lme/panpf/sketch/util/ObjectPool$CacheStatus;->setInCachePool(Z)V

    .line 69
    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 70
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getMaxPoolSize()I
    .locals 1

    .line 92
    iget v0, p0, Lme/panpf/sketch/util/ObjectPool;->maxPoolSize:I

    return v0
.end method

.method public put(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lme/panpf/sketch/util/ObjectPool;->editLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    iget v2, p0, Lme/panpf/sketch/util/ObjectPool;->maxPoolSize:I

    if-ge v1, v2, :cond_1

    .line 76
    instance-of v1, p1, Lme/panpf/sketch/util/ObjectPool$CacheStatus;

    if-eqz v1, :cond_0

    .line 77
    move-object v1, p1

    check-cast v1, Lme/panpf/sketch/util/ObjectPool$CacheStatus;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lme/panpf/sketch/util/ObjectPool$CacheStatus;->setInCachePool(Z)V

    .line 79
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 81
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setMaxPoolSize(I)V
    .locals 3

    .line 97
    iput p1, p0, Lme/panpf/sketch/util/ObjectPool;->maxPoolSize:I

    .line 99
    iget-object v0, p0, Lme/panpf/sketch/util/ObjectPool;->editLock:Ljava/lang/Object;

    monitor-enter v0

    .line 100
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    if-le v1, p1, :cond_0

    .line 101
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    sub-int/2addr p1, v1

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    if-ge v1, p1, :cond_0

    .line 104
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move v1, v2

    goto :goto_0

    .line 107
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public size()I
    .locals 2

    .line 111
    iget-object v0, p0, Lme/panpf/sketch/util/ObjectPool;->editLock:Ljava/lang/Object;

    monitor-enter v0

    .line 112
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool;->cacheQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 113
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
