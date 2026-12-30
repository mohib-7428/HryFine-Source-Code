.class public Lme/panpf/sketch/request/FreeRideManager;
.super Ljava/lang/Object;
.source "FreeRideManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;,
        Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "FreeRideManager"


# instance fields
.field private displayFreeRideProviderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;",
            ">;"
        }
    .end annotation
.end field

.field private final displayFreeRideProviderMapLock:Ljava/lang/Object;

.field private downloadFreeRideProviderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;",
            ">;"
        }
    .end annotation
.end field

.field private final downloadFreeRideProviderMapLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMapLock:Ljava/lang/Object;

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMapLock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public byDisplayFreeRide(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)Z
    .locals 4

    .line 116
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->canByDisplayFreeRide()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 120
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_0
    iget-object v2, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMap:Ljava/util/Map;

    if-eqz v2, :cond_1

    .line 123
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    .line 126
    monitor-exit v0

    return v1

    .line 129
    :cond_2
    invoke-interface {v2, p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->byDisplayFreeRide(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)V

    const v1, 0x10002

    .line 131
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 132
    const-string v1, "FreeRideManager"

    const-string v3, "display. by free ride. %s -> %s"

    .line 133
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideLog()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideLog()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    .line 132
    invoke-static {v1, v3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 135
    :cond_3
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 136
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public byDownloadFreeRide(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)Z
    .locals 4

    .line 214
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->canByDownloadFreeRide()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 218
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_0
    iget-object v2, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMap:Ljava/util/Map;

    if-eqz v2, :cond_1

    .line 221
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    .line 224
    monitor-exit v0

    return v1

    .line 227
    :cond_2
    invoke-interface {v2, p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->byDownloadFreeRide(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)V

    const v1, 0x10002

    .line 229
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 230
    const-string v1, "FreeRideManager"

    const-string v3, "download. by free ride. %s -> %s"

    .line 231
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideLog()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideLog()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    .line 230
    invoke-static {v1, v3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 233
    :cond_3
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 234
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public registerDisplayFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)V
    .locals 3

    .line 45
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->canByDisplayFreeRide()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 49
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 50
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMap:Ljava/util/Map;

    if-nez v1, :cond_2

    .line 51
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 52
    :try_start_1
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMap:Ljava/util/Map;

    if-nez v1, :cond_1

    .line 53
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMap:Ljava/util/Map;

    .line 55
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 58
    :cond_2
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMap:Ljava/util/Map;

    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x10002

    .line 60
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 61
    const-string v1, "FreeRideManager"

    const-string v2, "display. register free ride provider. %s"

    .line 62
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideLog()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 61
    invoke-static {v1, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 64
    :cond_3
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public registerDownloadFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)V
    .locals 3

    .line 143
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->canByDownloadFreeRide()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 148
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMap:Ljava/util/Map;

    if-nez v1, :cond_2

    .line 149
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 150
    :try_start_1
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMap:Ljava/util/Map;

    if-nez v1, :cond_1

    .line 151
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMap:Ljava/util/Map;

    .line 153
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 156
    :cond_2
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMap:Ljava/util/Map;

    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x10002

    .line 158
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 159
    const-string v1, "FreeRideManager"

    const-string v2, "download. register free ride provider. %s"

    .line 160
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideLog()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 159
    invoke-static {v1, v2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 162
    :cond_3
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 240
    const-string v0, "FreeRideManager"

    return-object v0
.end method

.method public unregisterDisplayFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;)V
    .locals 7

    .line 71
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->canByDisplayFreeRide()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 78
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->displayFreeRideProviderMap:Ljava/util/Map;

    const v2, 0x10002

    if-eqz v1, :cond_1

    .line 79
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideKey()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;

    if-eqz p1, :cond_2

    .line 81
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 82
    const-string v1, "FreeRideManager"

    const-string v3, "display. unregister free ride provider. %s"

    .line 83
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideLog()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 82
    invoke-static {v1, v3, v4}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 87
    :cond_2
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_7

    .line 91
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideSet()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 92
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_3

    .line 96
    :cond_3
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideLog()Ljava/lang/String;

    move-result-object p1

    .line 97
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;

    .line 98
    invoke-interface {v3}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->processDisplayFreeRide()Z

    move-result v4

    .line 100
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 101
    const-string v5, "FreeRideManager"

    const-string v6, "display. callback free ride. %s. %s  <-  %s"

    if-eqz v4, :cond_5

    const-string v4, "success"

    goto :goto_2

    :cond_5
    const-string v4, "failed"

    .line 102
    :goto_2
    invoke-interface {v3}, Lme/panpf/sketch/request/FreeRideManager$DisplayFreeRide;->getDisplayFreeRideLog()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3, p1}, [Ljava/lang/Object;

    move-result-object v3

    .line 101
    invoke-static {v5, v6, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 105
    :cond_6
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    nop

    :cond_7
    :goto_3
    return-void

    :catchall_0
    move-exception p1

    .line 87
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public unregisterDownloadFreeRideProvider(Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;)V
    .locals 7

    .line 169
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->canByDownloadFreeRide()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 175
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 176
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/request/FreeRideManager;->downloadFreeRideProviderMap:Ljava/util/Map;

    const v2, 0x10002

    if-eqz v1, :cond_1

    .line 177
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideKey()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;

    if-eqz p1, :cond_2

    .line 179
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 180
    const-string v1, "FreeRideManager"

    const-string v3, "download. unregister free ride provider. %s"

    .line 181
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideLog()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 180
    invoke-static {v1, v3, v4}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 185
    :cond_2
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_7

    .line 189
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideSet()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 190
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_3

    .line 194
    :cond_3
    invoke-interface {p1}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideLog()Ljava/lang/String;

    move-result-object p1

    .line 195
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;

    .line 196
    invoke-interface {v3}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->processDownloadFreeRide()Z

    move-result v4

    .line 198
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 199
    const-string v5, "FreeRideManager"

    const-string v6, "download. callback free ride. %s. %s  <-  %s"

    if-eqz v4, :cond_5

    const-string v4, "success"

    goto :goto_2

    :cond_5
    const-string v4, "failed"

    .line 200
    :goto_2
    invoke-interface {v3}, Lme/panpf/sketch/request/FreeRideManager$DownloadFreeRide;->getDownloadFreeRideLog()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3, p1}, [Ljava/lang/Object;

    move-result-object v3

    .line 199
    invoke-static {v5, v6, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 203
    :cond_6
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    nop

    :cond_7
    :goto_3
    return-void

    :catchall_0
    move-exception p1

    .line 185
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
