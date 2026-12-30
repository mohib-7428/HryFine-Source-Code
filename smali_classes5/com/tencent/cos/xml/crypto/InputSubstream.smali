.class public final Lcom/tencent/cos/xml/crypto/InputSubstream;
.super Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;
.source "InputSubstream.java"


# static fields
.field private static final MAX_SKIPS:I = 0x64


# instance fields
.field private final closeSourceStream:Z

.field private currentPosition:J

.field private markedPosition:J

.field private final requestedLength:J

.field private final requestedOffset:J


# direct methods
.method public constructor <init>(Ljava/io/InputStream;JJZ)V
    .locals 2

    .line 56
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;-><init>(Ljava/io/InputStream;)V

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->markedPosition:J

    .line 58
    iput-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    .line 59
    iput-wide p4, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedLength:J

    .line 60
    iput-wide p2, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedOffset:J

    .line 61
    iput-boolean p6, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->closeSourceStream:Z

    return-void
.end method


# virtual methods
.method public available()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    iget-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    iget-wide v2, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedOffset:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 128
    iget-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedLength:J

    goto :goto_0

    .line 130
    :cond_0
    iget-wide v4, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedLength:J

    add-long/2addr v4, v2

    sub-long v0, v4, v0

    .line 134
    :goto_0
    invoke-super {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->available()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->closeSourceStream:Z

    if-eqz v0, :cond_0

    .line 121
    invoke-super {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->close()V

    :cond_0
    return-void
.end method

.method getWrappedInputStream()Ljava/io/InputStream;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->in:Ljava/io/InputStream;

    return-object v0
.end method

.method public declared-synchronized mark(I)V
    .locals 2

    monitor-enter p0

    .line 105
    :try_start_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    iput-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->markedPosition:J

    .line 106
    invoke-super {p0, p1}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->mark(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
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

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 66
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 67
    invoke-virtual {p0, v1, v2, v0}, Lcom/tencent/cos/xml/crypto/InputSubstream;->read([BII)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    return v0

    .line 71
    :cond_0
    aget-byte v0, v1, v2

    return v0
.end method

.method public read([BII)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 77
    :goto_0
    iget-wide v1, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    iget-wide v3, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedOffset:J

    cmp-long v5, v1, v3

    const-wide/16 v6, 0x0

    if-gez v5, :cond_2

    sub-long/2addr v3, v1

    .line 78
    invoke-super {p0, v3, v4}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->skip(J)J

    move-result-wide v1

    cmp-long v3, v1, v6

    if-nez v3, :cond_1

    add-int/lit8 v0, v0, 0x1

    const/16 v3, 0x64

    if-gt v0, v3, :cond_0

    goto :goto_1

    .line 82
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to position the currentPosition from "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " to "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedOffset:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 88
    :cond_1
    :goto_1
    iget-wide v3, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    goto :goto_0

    .line 91
    :cond_2
    iget-wide v8, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->requestedLength:J

    add-long/2addr v8, v3

    sub-long/2addr v8, v1

    cmp-long v0, v8, v6

    if-gtz v0, :cond_3

    const/4 p1, -0x1

    return p1

    :cond_3
    int-to-long v0, p3

    .line 96
    invoke-static {v0, v1, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    .line 97
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->read([BII)I

    move-result p1

    .line 98
    iget-wide p2, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    return p1
.end method

.method public declared-synchronized reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 111
    :try_start_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->markedPosition:J

    iput-wide v0, p0, Lcom/tencent/cos/xml/crypto/InputSubstream;->currentPosition:J

    .line 112
    invoke-super {p0}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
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
