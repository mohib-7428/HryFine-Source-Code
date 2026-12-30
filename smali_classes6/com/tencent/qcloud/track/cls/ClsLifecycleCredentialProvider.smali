.class public abstract Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;
.super Ljava/lang/Object;
.source "ClsLifecycleCredentialProvider.java"


# instance fields
.field private volatile credentials:Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;

.field private lock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method private declared-synchronized safeGetCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;
    .locals 1

    monitor-enter p0

    .line 89
    :try_start_0
    iget-object v0, p0, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->credentials:Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;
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

.method private declared-synchronized safeSetCredentials(Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;)V
    .locals 0

    monitor-enter p0

    .line 85
    :try_start_0
    iput-object p1, p0, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->credentials:Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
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


# virtual methods
.method protected abstract fetchNewCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;
        }
    .end annotation
.end method

.method public declared-synchronized forceInvalidationCredential()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 81
    :try_start_0
    invoke-direct {p0, v0}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->safeSetCredentials(Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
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

.method public getCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->safeGetCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 39
    invoke-virtual {v0}, Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 40
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->refresh()V

    .line 41
    invoke-direct {p0}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->safeGetCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;

    move-result-object v0

    return-object v0
.end method

.method public refresh()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;
        }
    .end annotation

    const-string v0, "fetch credentials error happens: "

    const-string v1, "interrupt when try to get credential: "

    const/4 v2, 0x0

    .line 49
    :try_start_0
    iget-object v3, p0, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x14

    invoke-virtual {v3, v5, v6, v4}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 55
    invoke-direct {p0}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->safeGetCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 56
    invoke-virtual {v3}, Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;->isValid()Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    const/4 v3, 0x0

    .line 57
    invoke-direct {p0, v3}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->safeSetCredentials(Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :try_start_1
    invoke-virtual {p0}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->fetchNewCredentials()Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;

    move-result-object v3

    .line 60
    invoke-direct {p0, v3}, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->safeSetCredentials(Lcom/tencent/qcloud/track/cls/ClsSessionCredentials;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    if-eqz v2, :cond_2

    .line 72
    iget-object v0, p0, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_2
    return-void

    :catch_0
    move-exception v3

    .line 62
    :try_start_2
    instance-of v4, v3, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;

    if-eqz v4, :cond_3

    .line 63
    throw v3

    .line 65
    :cond_3
    new-instance v4, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 52
    :cond_4
    new-instance v0, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;

    const-string v3, "lock timeout, no credential for sign"

    invoke-direct {v0, v3}, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 69
    :try_start_3
    new-instance v3, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lcom/tencent/qcloud/track/cls/ClsAuthenticationException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v2, :cond_5

    .line 72
    iget-object v1, p0, Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 74
    :cond_5
    throw v0
.end method
