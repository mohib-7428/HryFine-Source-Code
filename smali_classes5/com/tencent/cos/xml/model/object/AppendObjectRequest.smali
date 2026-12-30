.class public final Lcom/tencent/cos/xml/model/object/AppendObjectRequest;
.super Lcom/tencent/cos/xml/model/object/ObjectRequest;
.source "AppendObjectRequest.java"


# instance fields
.field private data:[B

.field private fileLength:J

.field public inputStream:Ljava/io/InputStream;

.field private position:J

.field private progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

.field private srcPath:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 61
    iput-wide p1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;J)V
    .locals 0

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->inputStream:Ljava/io/InputStream;

    .line 89
    iput-wide p4, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    .line 76
    iput-wide p4, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[BJ)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->data:[B

    .line 82
    iput-wide p4, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 119
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->checkParameters()V

    .line 120
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->data:[B

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->inputStream:Ljava/io/InputStream;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "Data Source must not be null"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    if-eqz v0, :cond_3

    .line 124
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 126
    :cond_2
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string/jumbo v2, "upload file does not exist"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public getData()[B
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->data:[B

    return-object v0
.end method

.method public getFileLength()J
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 207
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 208
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->fileLength:J

    goto :goto_0

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->data:[B

    if-eqz v0, :cond_1

    .line 210
    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->fileLength:J

    .line 212
    :cond_1
    :goto_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->fileLength:J

    return-wide v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 94
    const-string v0, "POST"

    return-object v0
.end method

.method public getPosition()J
    .locals 2

    .line 148
    iget-wide v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    return-wide v0
.end method

.method public getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-object v0
.end method

.method public getQueryString()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "append"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->queryParameters:Ljava/util/Map;

    iget-wide v1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "position"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->queryParameters:Ljava/util/Map;

    return-object v0
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->file(Ljava/lang/String;Ljava/io/File;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 108
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->data:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 109
    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 110
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    .line 111
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/tencent/cos/xml/CosXmlSimpleService;->appCachePath:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->inputStream:Ljava/io/InputStream;

    invoke-static {v0, v1, v2}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->stream(Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    :cond_2
    return-object v1
.end method

.method public getSrcPath()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    return-object v0
.end method

.method public setCacheControl(Ljava/lang/String;)V
    .locals 1

    .line 244
    const-string v0, "Cache-Control"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setContentDisposition(Ljava/lang/String;)V
    .locals 1

    .line 258
    const-string v0, "Content-Disposition"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setContentEncodeing(Ljava/lang/String;)V
    .locals 1

    .line 272
    const-string v0, "Content-Encoding"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setData([B)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->data:[B

    return-void
.end method

.method public setExpires(Ljava/lang/String;)V
    .locals 1

    .line 286
    const-string v0, "Expires"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPosition(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    .line 138
    iput-wide v0, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    .line 139
    :cond_0
    iput-wide p1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->position:J

    return-void
.end method

.method public setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-void
.end method

.method public setSrcPath(Ljava/lang/String;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->srcPath:Ljava/lang/String;

    return-void
.end method

.method public setXCOSACL(Lcom/tencent/cos/xml/common/COSACL;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 335
    const-string/jumbo v0, "x-cos-acl"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/common/COSACL;->getAcl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSACL(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 324
    const-string/jumbo v0, "x-cos-acl"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSGrantRead(Lcom/tencent/cos/xml/model/tag/ACLAccount;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 348
    const-string/jumbo v0, "x-cos-grant-read"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/ACLAccount;->getAccount()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSGrantWrite(Lcom/tencent/cos/xml/model/tag/ACLAccount;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 363
    const-string/jumbo v0, "x-cos-grant-write"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/ACLAccount;->getAccount()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSMeta(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 302
    invoke-virtual {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSReadWrite(Lcom/tencent/cos/xml/model/tag/ACLAccount;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 377
    const-string/jumbo v0, "x-cos-grant-full-control"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/ACLAccount;->getAccount()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/AppendObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
