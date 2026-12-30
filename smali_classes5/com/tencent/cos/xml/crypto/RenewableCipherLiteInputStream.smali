.class public final Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;
.super Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;
.source "RenewableCipherLiteInputStream.java"


# instance fields
.field private hasBeenAccessed:Z


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V
    .locals 0

    .line 47
    invoke-direct/range {p0 .. p5}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V

    return-void
.end method


# virtual methods
.method public mark(I)V
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->abortIfNeeded()V

    .line 78
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->hasBeenAccessed:Z

    if-nez v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    return-void

    .line 79
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Marking is only supported before your first call to read or skip."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public markSupported()Z
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->abortIfNeeded()V

    .line 63
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->in:Ljava/io/InputStream;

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

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->hasBeenAccessed:Z

    .line 111
    invoke-super {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 116
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->hasBeenAccessed:Z

    .line 117
    invoke-super {p0, p1}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->read([B)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 123
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->hasBeenAccessed:Z

    .line 124
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public reset()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->abortIfNeeded()V

    .line 97
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 99
    :try_start_0
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->renewCipherLite()V
    :try_end_0
    .catch Lcom/tencent/cos/xml/exception/CosXmlClientException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->resetInternal()V

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->hasBeenAccessed:Z

    return-void

    :catch_0
    move-exception v0

    .line 101
    const-string v1, "RenewableCipherLiteInputStream"

    invoke-virtual {v0}, Lcom/tencent/cos/xml/exception/CosXmlClientException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 129
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/RenewableCipherLiteInputStream;->hasBeenAccessed:Z

    .line 130
    invoke-super {p0, p1, p2}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method
