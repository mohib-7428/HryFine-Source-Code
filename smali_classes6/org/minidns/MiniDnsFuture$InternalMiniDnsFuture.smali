.class public Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;
.super Lorg/minidns/MiniDnsFuture;
.source "MiniDnsFuture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/minidns/MiniDnsFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InternalMiniDnsFuture"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E:",
        "Ljava/lang/Exception;",
        ">",
        "Lorg/minidns/MiniDnsFuture<",
        "TV;TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 209
    invoke-direct {p0}, Lorg/minidns/MiniDnsFuture;-><init>()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized setException(Ljava/lang/Exception;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    monitor-enter p0

    .line 222
    :try_start_0
    invoke-virtual {p0}, Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;->isDone()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 223
    monitor-exit p0

    return-void

    .line 226
    :cond_0
    :try_start_1
    iput-object p1, p0, Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;->exception:Ljava/lang/Exception;

    .line 227
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 229
    invoke-virtual {p0}, Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;->maybeInvokeCallbacks()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 230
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

.method public final declared-synchronized setResult(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    monitor-enter p0

    .line 211
    :try_start_0
    invoke-virtual {p0}, Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;->isDone()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 212
    monitor-exit p0

    return-void

    .line 215
    :cond_0
    :try_start_1
    iput-object p1, p0, Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;->result:Ljava/lang/Object;

    .line 216
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 218
    invoke-virtual {p0}, Lorg/minidns/MiniDnsFuture$InternalMiniDnsFuture;->maybeInvokeCallbacks()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 219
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
