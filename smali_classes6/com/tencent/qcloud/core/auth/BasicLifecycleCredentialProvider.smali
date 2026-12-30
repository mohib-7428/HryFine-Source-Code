.class public abstract Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;
.super Ljava/lang/Object;
.source "BasicLifecycleCredentialProvider.java"

# interfaces
.implements Lcom/tencent/qcloud/core/auth/QCloudCredentialProvider;


# instance fields
.field private volatile credentials:Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;

.field private lock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method private declared-synchronized safeGetCredentials()Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;
    .locals 1

    monitor-enter p0

    .line 101
    :try_start_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->credentials:Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;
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

.method private declared-synchronized safeSetCredentials(Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;)V
    .locals 0

    monitor-enter p0

    .line 97
    :try_start_0
    iput-object p1, p0, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->credentials:Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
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
.method protected abstract fetchNewCredentials()Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;
        }
    .end annotation
.end method

.method public declared-synchronized forceInvalidationCredential()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 93
    :try_start_0
    invoke-direct {p0, v0}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->safeSetCredentials(Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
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

.method public getCredentials()Lcom/tencent/qcloud/core/auth/QCloudCredentials;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->safeGetCredentials()Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 49
    invoke-interface {v0}, Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 50
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->refresh()V

    .line 51
    invoke-direct {p0}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->safeGetCredentials()Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;

    move-result-object v0

    return-object v0
.end method

.method public refresh()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;
        }
    .end annotation

    const-string v0, "fetch credentials error happens: "

    const/4 v1, 0x0

    .line 60
    :try_start_0
    iget-object v2, p0, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x14

    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 66
    invoke-direct {p0}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->safeGetCredentials()Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 67
    invoke-interface {v2}, Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;->isValid()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    const/4 v2, 0x0

    .line 68
    invoke-direct {p0, v2}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->safeSetCredentials(Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    :try_start_1
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->fetchNewCredentials()Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;

    move-result-object v2

    .line 71
    invoke-direct {p0, v2}, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->safeSetCredentials(Lcom/tencent/qcloud/core/auth/QCloudLifecycleCredentials;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    if-eqz v1, :cond_2

    .line 84
    iget-object v0, p0, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_2
    return-void

    :catch_0
    move-exception v2

    .line 73
    :try_start_2
    instance-of v3, v2, Lcom/tencent/qcloud/core/common/QCloudClientException;

    if-eqz v3, :cond_3

    .line 74
    throw v2

    .line 76
    :cond_3
    new-instance v3, Lcom/tencent/qcloud/core/common/QCloudClientException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;

    .line 77
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v0, v4}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 63
    :cond_4
    new-instance v0, Lcom/tencent/qcloud/core/common/QCloudClientException;

    new-instance v2, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;

    const-string v3, "lock timeout, no credential for sign"

    invoke-direct {v2, v3}, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 81
    :try_start_3
    new-instance v2, Lcom/tencent/qcloud/core/common/QCloudClientException;

    const-string v3, "interrupt when try to get credential"

    new-instance v4, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lcom/tencent/qcloud/core/common/QCloudAuthenticationException;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, v4}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v1, :cond_5

    .line 84
    iget-object v1, p0, Lcom/tencent/qcloud/core/auth/BasicLifecycleCredentialProvider;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 86
    :cond_5
    throw v0
.end method
