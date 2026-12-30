.class Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;
.super Ljava/io/FilterInputStream;
.source "StreamingRequestBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/qcloud/core/http/StreamingRequestBody;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ResponseInputStream"
.end annotation


# instance fields
.field private final response:Lokhttp3/Response;


# direct methods
.method constructor <init>(Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 318
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;->response:Lokhttp3/Response;

    .line 319
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_1

    return-void

    .line 320
    :cond_1
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 321
    new-instance p1, Ljava/io/IOException;

    const-string v0, "empty response body"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    :try_start_0
    invoke-super {p0}, Ljava/io/FilterInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    iget-object v0, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;->response:Lokhttp3/Response;

    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/tencent/qcloud/core/http/StreamingRequestBody$ResponseInputStream;->response:Lokhttp3/Response;

    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 331
    throw v0
.end method
