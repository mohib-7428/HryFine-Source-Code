.class public Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;
.super Ljava/io/FilterInputStream;
.source "SdkFilterInputStream.java"

# interfaces
.implements Lcom/tencent/cos/xml/crypto/Releasable;


# instance fields
.field private volatile aborted:Z


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p1, 0x0

    .line 34
    iput-boolean p1, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->aborted:Z

    return-void
.end method


# virtual methods
.method public abort()V
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->aborted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->aborted:Z

    .line 56
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    instance-of v0, v0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;

    if-eqz v0, :cond_1

    .line 57
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    check-cast v0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abort()V

    :cond_1
    return-void
.end method

.method protected final abortIfNeeded()V
    .locals 1

    .line 41
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abort()V

    :cond_0
    return-void
.end method

.method public available()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 92
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    return-void
.end method

.method protected isAborted()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->aborted:Z

    return v0
.end method

.method public declared-synchronized mark(I)V
    .locals 1

    monitor-enter p0

    .line 97
    :try_start_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 98
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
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

.method public markSupported()Z
    .locals 1

    .line 109
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 110
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    return v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 68
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 74
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public release()V
    .locals 1

    .line 116
    invoke-static {p0}, Lcom/tencent/qcloud/core/util/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 117
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    instance-of v0, v0, Lcom/tencent/cos/xml/crypto/Releasable;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    check-cast v0, Lcom/tencent/cos/xml/crypto/Releasable;

    .line 121
    invoke-interface {v0}, Lcom/tencent/cos/xml/crypto/Releasable;->release()V

    :cond_0
    return-void
.end method

.method public declared-synchronized reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 103
    :try_start_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 104
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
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

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->abortIfNeeded()V

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method
