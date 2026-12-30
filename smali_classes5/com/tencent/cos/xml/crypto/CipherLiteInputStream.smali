.class public Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;
.super Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;
.source "CipherLiteInputStream.java"


# static fields
.field private static final DEFAULT_IN_BUFFER_SIZE:I = 0x200

.field private static final MAX_RETRY:I = 0x3e8


# instance fields
.field private bufin:[B

.field private bufout:[B

.field private cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

.field private curr_pos:I

.field private eof:Z

.field private final lastMultiPart:Z

.field private max_pos:I

.field private final multipart:Z


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;)V
    .locals 6

    .line 79
    sget-object v2, Lcom/tencent/cos/xml/crypto/CipherLite;->Null:Lcom/tencent/cos/xml/crypto/CipherLite;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v3, 0x200

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v3, 0x200

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 55
    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;I)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 59
    invoke-direct/range {v0 .. v5}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;-><init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/tencent/cos/xml/crypto/CipherLite;IZZ)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/crypto/SdkFilterInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p1, -0x1

    .line 52
    iput p1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    if-eqz p5, :cond_1

    if-eqz p4, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "lastMultiPart can only be true if multipart is true"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 67
    :cond_1
    :goto_0
    iput-boolean p4, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->multipart:Z

    .line 68
    iput-boolean p5, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->lastMultiPart:Z

    .line 69
    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    if-lez p3, :cond_2

    .line 70
    rem-int/lit16 p1, p3, 0x200

    if-nez p1, :cond_2

    .line 75
    new-array p1, p3, [B

    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufin:[B

    return-void

    .line 71
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "buffsize ("

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ") must be a positive multiple of 512"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private nextChunk()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    .line 216
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->eof:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 218
    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufout:[B

    .line 219
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->in:Ljava/io/InputStream;

    iget-object v2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufin:[B

    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5

    const/4 v0, 0x1

    .line 221
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->eof:Z

    .line 223
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->multipart:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->lastMultiPart:Z

    if-eqz v0, :cond_4

    .line 225
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->doFinal()[B

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufout:[B

    if-nez v0, :cond_2

    return v1

    .line 231
    :cond_2
    iput v2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    .line 232
    array-length v0, v0

    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I
    :try_end_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 236
    iget-object v2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/crypto/CipherLite;->getCipherAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->isAesGcm(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 237
    :cond_3
    new-instance v1, Ljava/lang/SecurityException;

    invoke-direct {v1, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    :cond_4
    :goto_0
    return v1

    .line 242
    :cond_5
    iget-object v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    iget-object v3, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufin:[B

    invoke-virtual {v1, v3, v2, v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->update([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufout:[B

    .line 243
    iput v2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    if-nez v0, :cond_6

    goto :goto_1

    .line 244
    :cond_6
    array-length v2, v0

    :goto_1
    iput v2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    return v2
.end method


# virtual methods
.method public available()I
    .locals 2

    .line 148
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    .line 149
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    iget v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 157
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->multipart:Z

    if-nez v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->getCipherAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/cos/xml/crypto/COSCryptoScheme;->isAesGcm(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 161
    :try_start_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->doFinal()[B
    :try_end_0
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 167
    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    .line 168
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    return-void
.end method

.method public mark(I)V
    .locals 1

    .line 179
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    .line 180
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    .line 181
    iget-object p1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {p1}, Lcom/tencent/cos/xml/crypto/CipherLite;->mark()J

    return-void
.end method

.method public markSupported()Z
    .locals 1

    .line 173
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    .line 174
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    iget v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    if-lt v0, v1, :cond_3

    .line 84
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->eof:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    :cond_1
    const/16 v2, 0x3e8

    if-gt v0, v2, :cond_2

    .line 91
    invoke-direct {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->nextChunk()I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v1, :cond_3

    return v1

    .line 90
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "exceeded maximum number of attempts to read next chunk of data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufout:[B

    iget v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 104
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    iget v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_3

    .line 111
    iget-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->eof:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    move v0, v2

    :cond_1
    const/16 v3, 0x3e8

    if-gt v0, v3, :cond_2

    .line 118
    invoke-direct {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->nextChunk()I

    move-result v3

    add-int/lit8 v0, v0, 0x1

    if-eqz v3, :cond_1

    if-ne v3, v1, :cond_3

    return v1

    .line 117
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "exceeded maximum number of attempts to read next chunk of data"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    if-gtz p3, :cond_4

    return v2

    .line 127
    :cond_4
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    iget v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    sub-int/2addr v0, v1

    if-ge p3, v0, :cond_5

    goto :goto_0

    :cond_5
    move p3, v0

    .line 131
    :goto_0
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->bufout:[B

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 132
    iget p1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    return p3
.end method

.method renewCipherLite()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 248
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->recreate()Lcom/tencent/cos/xml/crypto/CipherLite;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    return-void
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    .line 193
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 194
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->cipherLite:Lcom/tencent/cos/xml/crypto/CipherLite;

    invoke-virtual {v0}, Lcom/tencent/cos/xml/crypto/CipherLite;->reset()V

    .line 195
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->resetInternal()V

    return-void
.end method

.method final resetInternal()V
    .locals 1

    const/4 v0, 0x0

    .line 199
    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    .line 200
    iput-boolean v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->eof:Z

    return-void
.end method

.method public skip(J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-virtual {p0}, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->abortIfNeeded()V

    .line 138
    iget v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->max_pos:I

    iget v1, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    sub-int/2addr v0, v1

    int-to-long v2, v0

    cmp-long v0, p1, v2

    if-lez v0, :cond_0

    move-wide p1, v2

    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-gez v0, :cond_1

    return-wide v2

    :cond_1
    int-to-long v0, v1

    add-long/2addr v0, p1

    long-to-int v0, v0

    .line 143
    iput v0, p0, Lcom/tencent/cos/xml/crypto/CipherLiteInputStream;->curr_pos:I

    return-wide p1
.end method
