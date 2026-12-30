.class Lcom/tencent/qcloud/core/http/CountingSink;
.super Lokio/ForwardingSink;
.source "CountingSink.java"


# instance fields
.field private bytesTotal:J

.field private bytesWritten:J

.field private lastTimeBytesWritten:J

.field private progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

.field private recentReportBytes:J


# direct methods
.method public constructor <init>(Lokio/Sink;JJLcom/tencent/qcloud/core/common/QCloudProgressListener;)V
    .locals 2

    .line 50
    invoke-direct {p0, p1}, Lokio/ForwardingSink;-><init>(Lokio/Sink;)V

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    .line 39
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->recentReportBytes:J

    .line 51
    iput-wide p2, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesTotal:J

    .line 52
    iput-wide p4, p0, Lcom/tencent/qcloud/core/http/CountingSink;->lastTimeBytesWritten:J

    .line 53
    iput-object p6, p0, Lcom/tencent/qcloud/core/http/CountingSink;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    return-void
.end method

.method public constructor <init>(Lokio/Sink;JLcom/tencent/qcloud/core/common/QCloudProgressListener;)V
    .locals 2

    .line 44
    invoke-direct {p0, p1}, Lokio/ForwardingSink;-><init>(Lokio/Sink;)V

    const-wide/16 v0, 0x0

    .line 36
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->lastTimeBytesWritten:J

    .line 37
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    .line 39
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->recentReportBytes:J

    .line 45
    iput-wide p2, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesTotal:J

    .line 46
    iput-object p4, p0, Lcom/tencent/qcloud/core/http/CountingSink;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    return-void
.end method

.method private reportProgress()V
    .locals 7

    .line 57
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    if-nez v0, :cond_0

    return-void

    .line 60
    :cond_0
    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/CountingSink;->recentReportBytes:J

    sub-long v3, v1, v3

    const-wide/32 v5, 0xc800

    cmp-long v5, v3, v5

    if-gtz v5, :cond_1

    const-wide/16 v5, 0xa

    mul-long/2addr v3, v5

    .line 61
    iget-wide v5, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesTotal:J

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    cmp-long v3, v1, v5

    if-nez v3, :cond_2

    .line 64
    :cond_1
    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/CountingSink;->recentReportBytes:J

    .line 65
    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/CountingSink;->lastTimeBytesWritten:J

    add-long/2addr v1, v3

    iget-wide v5, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesTotal:J

    add-long/2addr v3, v5

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/tencent/qcloud/core/common/QCloudProgressListener;->onProgress(JJ)V

    :cond_2
    return-void
.end method


# virtual methods
.method getBytesWritten()J
    .locals 2

    .line 79
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    return-wide v0
.end method

.method getTotalTransferred()J
    .locals 4

    .line 75
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/CountingSink;->lastTimeBytesWritten:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public write(Lokio/Buffer;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-super {p0, p1, p2, p3}, Lokio/ForwardingSink;->write(Lokio/Buffer;J)V

    .line 85
    invoke-virtual {p0, p2, p3}, Lcom/tencent/qcloud/core/http/CountingSink;->writeBytesInternal(J)V

    return-void
.end method

.method writeBytesInternal(J)V
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/CountingSink;->bytesWritten:J

    .line 71
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/CountingSink;->reportProgress()V

    return-void
.end method
