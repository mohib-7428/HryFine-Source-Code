.class public Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;
.super Lcom/tencent/cos/xml/model/object/UploadRequest;
.source "BasePutObjectRequest.java"

# interfaces
.implements Lcom/tencent/cos/xml/model/object/TransferRequest;


# instance fields
.field protected data:[B

.field protected fileLength:J

.field protected inputStream:Ljava/io/InputStream;

.field protected progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

.field protected srcPath:Ljava/lang/String;

.field protected strData:Ljava/lang/String;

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

.field protected urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/UploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 67
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->setNeedMD5(Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    .locals 0

    .line 116
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 0

    .line 105
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V
    .locals 0

    .line 128
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->url:Ljava/net/URL;

    const/4 p1, 0x0

    .line 130
    invoke-virtual {p0, p1}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->setNeedMD5(Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/net/URL;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 134
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V

    .line 135
    iput-object p4, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->urlHeaders:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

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

    .line 176
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/UploadRequest;->checkParameters()V

    .line 177
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->inputStream:Ljava/io/InputStream;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->url:Ljava/net/URL;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "Data Source must not be null"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 180
    :cond_1
    :goto_0
    const-string/jumbo v1, "upload file does not exist"

    if-eqz v0, :cond_3

    .line 181
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 182
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 183
    :cond_2
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    invoke-direct {v0, v2, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 187
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 188
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 189
    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/tencent/qcloud/core/util/QCloudUtils;->doesUriFileExist(Landroid/net/Uri;Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    .line 190
    :cond_4
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v2, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v2}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v2

    invoke-direct {v0, v2, v1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_5
    :goto_2
    return-void
.end method

.method public getData()[B
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

    return-object v0
.end method

.method public getFileLength()J
    .locals 2

    .line 297
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 298
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->fileLength:J

    goto :goto_0

    .line 299
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

    if-eqz v0, :cond_1

    .line 300
    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->fileLength:J

    goto :goto_0

    .line 301
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 302
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->fileLength:J

    .line 304
    :cond_2
    :goto_0
    iget-wide v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->fileLength:J

    return-wide v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->inputStream:Ljava/io/InputStream;

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 140
    const-string v0, "PUT"

    return-object v0
.end method

.method public getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-object v0
.end method

.method public getSrcPath()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    return-object v0
.end method

.method public getStrData()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public getUrl()Ljava/net/URL;
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->url:Ljava/net/URL;

    return-object v0
.end method

.method public getUrlHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->urlHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public getUrlUploadPolicy()Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    return-object v0
.end method

.method public isPriorityLow()Z
    .locals 2

    .line 151
    iget v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->priority:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setData([B)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

    return-void
.end method

.method public setInputStream(Ljava/io/InputStream;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method public setPriorityLow()V
    .locals 1

    const/4 v0, 0x1

    .line 147
    iput v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->priority:I

    return-void
.end method

.method public setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-void
.end method

.method public setSrcPath(Ljava/lang/String;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    return-void
.end method

.method public setStrData(Ljava/lang/String;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    return-void
.end method

.method public setTrafficLimit(J)V
    .locals 1

    .line 309
    const-string/jumbo v0, "x-cos-traffic-limit"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setUri(Landroid/net/Uri;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    return-void
.end method

.method public setUrl(Ljava/net/URL;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->url:Ljava/net/URL;

    return-void
.end method

.method public setUrlHeaders(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 264
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->urlHeaders:Ljava/util/Map;

    return-void
.end method

.method public setUrlUploadPolicy(Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;)V
    .locals 0

    .line 317
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->urlUploadPolicy:Lcom/tencent/cos/xml/model/tag/UrlUploadPolicy;

    return-void
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->srcPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->file(Ljava/lang/String;Ljava/io/File;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

    if-eqz v0, :cond_1

    .line 159
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->data:[B

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    .line 161
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/tencent/cos/xml/CosXmlBaseService;->appCachePath:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->inputStream:Ljava/io/InputStream;

    invoke-static {v0, v1, v2}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->stream(Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 163
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 164
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->strData:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 165
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->url:Ljava/net/URL;

    if-eqz v0, :cond_4

    .line 166
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->url:Ljava/net/URL;

    iget-object v3, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->urlHeaders:Ljava/util/Map;

    const-wide/16 v4, 0x0

    const-wide/16 v6, -0x1

    invoke-static/range {v1 .. v7}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->url(Ljava/lang/String;Ljava/net/URL;Ljava/util/Map;JJ)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    .line 167
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 168
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/BasePutObjectRequest;->uri:Landroid/net/Uri;

    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->uri(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method
