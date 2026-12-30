.class Lcom/tencent/qcloud/core/http/CountingInputStream;
.super Ljava/io/FilterInputStream;
.source "CountingInputStream.java"


# instance fields
.field private bytesTotal:J

.field private bytesWritten:J

.field private mark:J

.field private progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

.field private recentReportBytes:J


# direct methods
.method public constructor <init>(Ljava/io/InputStream;JLcom/tencent/qcloud/core/common/QCloudProgressListener;)V
    .locals 2

    .line 45
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J

    .line 37
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->recentReportBytes:J

    const-wide/16 v0, -0x1

    .line 39
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->mark:J

    .line 46
    iput-wide p2, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesTotal:J

    .line 47
    iput-object p4, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    return-void
.end method

.method private reportProgress()V
    .locals 7

    .line 51
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J

    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->recentReportBytes:J

    sub-long v3, v1, v3

    const-wide/32 v5, 0xc800

    cmp-long v5, v3, v5

    if-gtz v5, :cond_1

    const-wide/16 v5, 0xa

    mul-long/2addr v3, v5

    .line 55
    iget-wide v5, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesTotal:J

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    cmp-long v3, v1, v5

    if-nez v3, :cond_2

    .line 58
    :cond_1
    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->recentReportBytes:J

    .line 59
    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesTotal:J

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/tencent/qcloud/core/common/QCloudProgressListener;->onProgress(JJ)V

    :cond_2
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-super {p0}, Ljava/io/FilterInputStream;->close()V

    .line 113
    const-string v0, "Test"

    const-string v1, "CountingInputStream is closed"

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->iProcess(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method getBytesTotal()J
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesTotal:J

    return-wide v0
.end method

.method getTotalTransferred()J
    .locals 2

    .line 69
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J

    return-wide v0
.end method

.method public declared-synchronized mark(I)V
    .locals 2

    monitor-enter p0

    .line 94
    :try_start_0
    invoke-super {p0, p1}, Ljava/io/FilterInputStream;->mark(I)V

    .line 95
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->mark:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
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

.method public read([BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_0

    int-to-long p2, p1

    .line 80
    invoke-virtual {p0, p2, p3}, Lcom/tencent/qcloud/core/http/CountingInputStream;->readBytesInternal(J)V

    :cond_0
    return p1
.end method

.method readBytesInternal(J)V
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J

    .line 65
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/CountingInputStream;->reportProgress()V

    return-void
.end method

.method public declared-synchronized reset()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 102
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->mark:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 106
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->mark:J

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingInputStream;->bytesWritten:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit p0

    return-void

    .line 103
    :cond_0
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Mark not set"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Mark not supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public skip(J)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-super {p0, p1, p2}, Ljava/io/FilterInputStream;->skip(J)J

    move-result-wide p1

    .line 88
    invoke-virtual {p0, p1, p2}, Lcom/tencent/qcloud/core/http/CountingInputStream;->readBytesInternal(J)V

    return-wide p1
.end method
