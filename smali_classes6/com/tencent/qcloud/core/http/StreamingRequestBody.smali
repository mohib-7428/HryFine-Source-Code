.class public Lcom/tencent/qcloud/core/http/StreamingRequestBody;
.super Lokhttp3/RequestBody;
.source "StreamingRequestBody.java"

# interfaces
.implements Lcom/tencent/qcloud/core/http/ProgressBody;
.implements Lcom/tencent/qcloud/core/common/QCloudDigistListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;
    }
.end annotation


# static fields
.field private static volatile sUrlOkHttpClient:Lokhttp3/OkHttpClient;


# instance fields
.field protected bytes:[B

.field protected contentRawLength:J

.field protected contentResolver:Landroid/content/ContentResolver;

.field protected contentType:Ljava/lang/String;

.field protected countingSink:Lcom/tencent/qcloud/core/http/CountingSink;

.field private deleteFileWhenComplete:Z

.field protected file:Ljava/io/File;

.field protected offset:J

.field protected progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

.field protected requiredLength:J

.field protected stream:Ljava/io/InputStream;

.field protected uri:Landroid/net/Uri;

.field protected url:Ljava/net/URL;

.field protected urlHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 102
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    const-wide/16 v0, 0x0

    .line 82
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    const-wide/16 v0, -0x1

    .line 83
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    .line 84
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->deleteFileWhenComplete:Z

    return-void
.end method

.method private buildRangeHeader()Ljava/lang/String;
    .locals 7

    .line 306
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const-string v3, "-"

    const-string v4, "bytes="

    if-lez v2, :cond_0

    .line 307
    iget-wide v5, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    add-long/2addr v5, v0

    const-wide/16 v0, 0x1

    sub-long/2addr v5, v0

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 310
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static bytes([BLjava/lang/String;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 2

    .line 125
    new-instance v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;-><init>()V

    .line 126
    iput-object p0, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->bytes:[B

    .line 127
    iput-object p1, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentType:Ljava/lang/String;

    const-wide/16 p0, 0x0

    cmp-long v1, p2, p0

    if-gez v1, :cond_0

    move-wide p2, p0

    .line 128
    :cond_0
    iput-wide p2, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 129
    iput-wide p4, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    return-object v0
.end method

.method static file(Ljava/io/File;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 6

    const-wide/16 v2, 0x0

    const-wide v4, 0x7fffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    .line 111
    invoke-static/range {v0 .. v5}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file(Ljava/io/File;Ljava/lang/String;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    move-result-object p0

    return-object p0
.end method

.method static file(Ljava/io/File;Ljava/lang/String;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 2

    .line 115
    new-instance v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;-><init>()V

    .line 116
    iput-object p0, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    .line 117
    iput-object p1, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentType:Ljava/lang/String;

    const-wide/16 p0, 0x0

    cmp-long v1, p2, p0

    if-gez v1, :cond_0

    move-wide p2, p0

    .line 118
    :cond_0
    iput-wide p2, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 119
    iput-wide p4, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    return-object v0
.end method

.method private static getUrlOkHttpClient()Lokhttp3/OkHttpClient;
    .locals 3

    .line 62
    sget-object v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->sUrlOkHttpClient:Lokhttp3/OkHttpClient;

    if-nez v0, :cond_1

    .line 63
    const-class v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    monitor-enter v0

    .line 64
    :try_start_0
    sget-object v1, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->sUrlOkHttpClient:Lokhttp3/OkHttpClient;

    if-nez v1, :cond_0

    .line 65
    new-instance v1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const/4 v2, 0x0

    .line 66
    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 67
    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v1

    sput-object v1, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->sUrlOkHttpClient:Lokhttp3/OkHttpClient;

    .line 69
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 71
    :cond_1
    :goto_0
    sget-object v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->sUrlOkHttpClient:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private openUrlStreamWithHeaders()Ljava/io/InputStream;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 253
    invoke-static {}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->getUrlOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_8

    .line 258
    :try_start_0
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->url:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    move v5, v2

    .line 261
    :goto_1
    new-instance v6, Lokhttp3/Request$Builder;

    invoke-direct {v6}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v6, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 262
    iget-object v6, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->urlHeaders:Ljava/util/Map;

    if-eqz v6, :cond_0

    .line 263
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 264
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v1, v8, v7}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_2

    .line 267
    :cond_0
    iget-wide v6, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-gtz v6, :cond_1

    iget-wide v6, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    .line 268
    :cond_1
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->buildRangeHeader()Ljava/lang/String;

    move-result-object v6

    .line 269
    const-string v7, "Range"

    invoke-virtual {v1, v7, v6}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 271
    :cond_2
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 272
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v6

    const/16 v7, 0x12c

    if-lt v6, v7, :cond_6

    const/16 v7, 0x190

    if-ge v6, v7, :cond_6

    if-ge v5, v4, :cond_5

    .line 278
    const-string v6, "Location"

    invoke-virtual {v1, v6}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 279
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    if-eqz v6, :cond_4

    .line 280
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    .line 283
    invoke-virtual {v1}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1, v6}, Lokhttp3/HttpUrl;->resolve(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 287
    invoke-virtual {v1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 285
    :cond_3
    new-instance v1, Ljava/io/IOException;

    const-string v4, "invalid redirect url"

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 281
    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v4, "redirect location missing"

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 275
    :cond_5
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 276
    new-instance v1, Ljava/io/IOException;

    const-string v4, "too many redirects"

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 291
    :cond_6
    invoke-virtual {v1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 295
    new-instance v4, Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;

    invoke-direct {v4, v1}, Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;-><init>(Lokhttp3/Response;)V

    return-object v4

    .line 292
    :cond_7
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 293
    new-instance v1, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "url response code "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_8
    if-eqz v1, :cond_9

    goto :goto_3

    .line 302
    :cond_9
    new-instance v1, Ljava/io/IOException;

    const-string v0, "open url failed"

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_3
    throw v1
.end method

.method static steam(Ljava/io/InputStream;Ljava/io/File;Ljava/lang/String;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 1

    .line 136
    new-instance v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;-><init>()V

    .line 137
    iput-object p0, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    .line 138
    iput-object p2, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentType:Ljava/lang/String;

    .line 139
    iput-object p1, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    const-wide/16 p0, 0x0

    cmp-long p2, p3, p0

    if-gez p2, :cond_0

    move-wide p3, p0

    .line 140
    :cond_0
    iput-wide p3, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 141
    iput-wide p5, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    const/4 p0, 0x1

    .line 142
    iput-boolean p0, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->deleteFileWhenComplete:Z

    return-object v0
.end method

.method static uri(Landroid/net/Uri;Landroid/content/ContentResolver;Ljava/lang/String;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 1

    .line 164
    new-instance v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;-><init>()V

    .line 165
    iput-object p0, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->uri:Landroid/net/Uri;

    .line 166
    iput-object p1, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentResolver:Landroid/content/ContentResolver;

    .line 167
    iput-object p2, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentType:Ljava/lang/String;

    const-wide/16 p0, 0x0

    cmp-long p2, p3, p0

    if-gez p2, :cond_0

    move-wide p3, p0

    .line 168
    :cond_0
    iput-wide p3, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 169
    iput-wide p5, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    return-object v0
.end method

.method static url(Ljava/net/URL;Ljava/lang/String;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 7

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 148
    invoke-static/range {v0 .. v6}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->url(Ljava/net/URL;Ljava/lang/String;Ljava/util/Map;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    move-result-object p0

    return-object p0
.end method

.method static url(Ljava/net/URL;Ljava/lang/String;Ljava/util/Map;JJ)Lcom/tencent/qcloud/core/http/StreamingRequestBody;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URL;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;JJ)",
            "Lcom/tencent/qcloud/core/http/StreamingRequestBody;"
        }
    .end annotation

    .line 153
    new-instance v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;

    invoke-direct {v0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;-><init>()V

    .line 154
    iput-object p0, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->url:Ljava/net/URL;

    .line 155
    iput-object p1, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentType:Ljava/lang/String;

    .line 156
    iput-object p2, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->urlHeaders:Ljava/util/Map;

    const-wide/16 p0, 0x0

    cmp-long p2, p3, p0

    if-gez p2, :cond_0

    move-wide p3, p0

    .line 157
    :cond_0
    iput-wide p3, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 158
    iput-wide p5, v0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    return-object v0
.end method


# virtual methods
.method public contentLength()J
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->getContentRawLength()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const-wide/16 v5, -0x1

    if-gtz v4, :cond_0

    .line 191
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    .line 192
    :cond_0
    iget-wide v7, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->requiredLength:J

    cmp-long v4, v7, v2

    if-gtz v4, :cond_1

    .line 193
    iget-wide v7, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    sub-long/2addr v0, v7

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    .line 195
    :cond_1
    iget-wide v9, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    sub-long/2addr v0, v9

    invoke-static {v0, v1, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_0
    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    goto :goto_1

    :cond_2
    move-wide v5, v0

    :goto_1
    return-wide v5
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentType:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 180
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getBytesTransferred()J
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->countingSink:Lcom/tencent/qcloud/core/http/CountingSink;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/http/CountingSink;->getTotalTransferred()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method protected getContentRawLength()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_3

    .line 207
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 208
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    goto :goto_0

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 210
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    goto :goto_0

    .line 211
    :cond_1
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->bytes:[B

    if-eqz v0, :cond_2

    .line 212
    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    goto :goto_0

    .line 213
    :cond_2
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_3

    .line 214
    iget-object v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentResolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/util/QCloudUtils;->getUriContentLength(Landroid/net/Uri;Landroid/content/ContentResolver;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    .line 218
    :cond_3
    :goto_0
    iget-wide v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentRawLength:J

    return-wide v0
.end method

.method public getProgressListener()Lcom/tencent/qcloud/core/common/QCloudProgressListener;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    return-object v0
.end method

.method public getStream()Ljava/io/InputStream;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->bytes:[B

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    .line 224
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->bytes:[B

    invoke-direct {v0, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    goto :goto_0

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 227
    :try_start_0
    iget-object v4, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    invoke-virtual {p0, v0, v4}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->saveInputStreamToTmpFile(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 230
    :cond_1
    iput-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    .line 231
    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 233
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 229
    iget-object v4, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    if-eqz v4, :cond_2

    invoke-static {v4}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 230
    :cond_2
    iput-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    .line 231
    iput-wide v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    .line 232
    throw v0

    .line 234
    :cond_3
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    if-eqz v0, :cond_4

    .line 235
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    .line 236
    :cond_4
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->url:Ljava/net/URL;

    if-eqz v0, :cond_5

    .line 237
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->openUrlStreamWithHeaders()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    .line 238
    :cond_5
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_6

    .line 239
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentResolver:Landroid/content/ContentResolver;

    invoke-virtual {v3, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_6
    move-object v0, v3

    .line 242
    :goto_0
    iget-object v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->url:Ljava/net/URL;

    if-nez v3, :cond_7

    if-eqz v0, :cond_7

    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    cmp-long v1, v3, v1

    if-lez v1, :cond_7

    .line 243
    invoke-virtual {v0, v3, v4}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v1

    .line 244
    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    cmp-long v3, v1, v3

    if-gez v3, :cond_7

    .line 246
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v2, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 245
    const-string v2, "QCloudHttp"

    const-string v3, "skip  %d is small than offset %d"

    invoke-static {v2, v3, v1}, Lcom/tencent/qcloud/core/logger/COSLogger;->wNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7
    return-object v0
.end method

.method isLargeData()Z
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->uri:Landroid/net/Uri;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->stream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public onGetMd5()Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 390
    :try_start_0
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 391
    iget-object v2, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->bytes:[B

    if-eqz v2, :cond_0

    .line 392
    iget-wide v3, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    long-to-int v3, v3

    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentLength()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v1, v2, v3, v4}, Ljava/security/MessageDigest;->update([BII)V

    .line 393
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1}, Lcom/tencent/qcloud/core/util/Base64Utils;->encode([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 395
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->getStream()Ljava/io/InputStream;

    move-result-object v0

    const/16 v2, 0x2000

    .line 396
    new-array v3, v2, [B

    .line 398
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentLength()J

    move-result-wide v4

    :goto_0
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_2

    int-to-long v6, v2

    cmp-long v6, v6, v4

    if-lez v6, :cond_1

    long-to-int v6, v4

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    const/4 v7, 0x0

    .line 399
    invoke-virtual {v0, v3, v7, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    const/4 v8, -0x1

    if-eq v6, v8, :cond_2

    .line 401
    invoke-virtual {v1, v3, v7, v6}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v6, v6

    sub-long/2addr v4, v6

    goto :goto_0

    .line 404
    :cond_2
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1}, Lcom/tencent/qcloud/core/util/Base64Utils;->encode([B)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_3

    .line 410
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_3
    return-object v1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    .line 408
    :try_start_1
    new-instance v2, Ljava/io/IOException;

    const-string v3, "unSupport Md5 algorithm"

    invoke-direct {v2, v3, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_1
    move-exception v1

    .line 406
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    if-eqz v0, :cond_4

    .line 410
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 411
    :cond_4
    throw v1
.end method

.method public release()V
    .locals 1

    .line 416
    iget-boolean v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->deleteFileWhenComplete:Z

    if-eqz v0, :cond_0

    .line 417
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->file:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 418
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method protected saveInputStreamToTmpFile(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 338
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p2, 0x2000

    .line 339
    :try_start_1
    new-array p2, p2, [B

    .line 342
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    const-wide v2, 0x7fffffffffffffffL

    .line 346
    :cond_0
    iget-wide v6, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->offset:J

    cmp-long v0, v6, v4

    if-lez v0, :cond_1

    .line 347
    invoke-virtual {p1, v6, v7}, Ljava/io/InputStream;->skip(J)J

    :cond_1
    :goto_0
    cmp-long v0, v4, v2

    if-gez v0, :cond_2

    .line 349
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v6, -0x1

    if-eq v0, v6, :cond_2

    int-to-long v6, v0

    sub-long v8, v2, v4

    .line 350
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v0, v8

    const/4 v8, 0x0

    invoke-virtual {v1, p2, v8, v0}, Ljava/io/FileOutputStream;->write([BII)V

    add-long/2addr v4, v6

    goto :goto_0

    .line 353
    :cond_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 355
    invoke-static {v1}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    :goto_1
    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 356
    :cond_3
    throw p1
.end method

.method public setProgressListener(Lcom/tencent/qcloud/core/common/QCloudProgressListener;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    return-void
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 366
    :try_start_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->getStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    .line 368
    :try_start_1
    invoke-static {v1}, Lokio/Okio;->source(Ljava/io/InputStream;)Lokio/Source;

    move-result-object v2

    invoke-static {v2}, Lokio/Okio;->buffer(Lokio/Source;)Lokio/BufferedSource;

    move-result-object v0

    .line 369
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->contentLength()J

    move-result-wide v2

    .line 370
    new-instance v4, Lcom/tencent/qcloud/core/http/CountingSink;

    iget-object v5, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->progressListener:Lcom/tencent/qcloud/core/common/QCloudProgressListener;

    invoke-direct {v4, p1, v2, v3, v5}, Lcom/tencent/qcloud/core/http/CountingSink;-><init>(Lokio/Sink;JLcom/tencent/qcloud/core/common/QCloudProgressListener;)V

    iput-object v4, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody;->countingSink:Lcom/tencent/qcloud/core/http/CountingSink;

    .line 371
    invoke-static {v4}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object p1

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_0

    .line 373
    invoke-interface {p1, v0, v2, v3}, Lokio/BufferedSink;->write(Lokio/Source;J)Lokio/BufferedSink;

    goto :goto_0

    .line 375
    :cond_0
    invoke-interface {p1, v0}, Lokio/BufferedSink;->writeAll(Lokio/Source;)J

    .line 377
    :goto_0
    invoke-interface {p1}, Lokio/BufferedSink;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    goto :goto_2

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    .line 381
    invoke-static {v1}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_2
    if-eqz v0, :cond_3

    .line 382
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_3
    return-void

    :catchall_1
    move-exception p1

    move-object v1, v0

    :goto_2
    if-eqz v0, :cond_4

    .line 381
    invoke-static {v0}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_4
    if-eqz v1, :cond_5

    .line 382
    invoke-static {v1}, Lcom/tencent/qcloud/core/util/OkhttpInternalUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 383
    :cond_5
    throw p1
.end method
