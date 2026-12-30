.class public Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;
.super Lcom/tencent/qcloud/core/http/ResponseBodyConverter;
.source "SelectObjectContentConverter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/tencent/qcloud/core/http/ResponseBodyConverter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private contentListener:Lcom/tencent/cos/xml/listener/SelectObjectContentListener;

.field private localPath:Ljava/lang/String;

.field private messageDecoder:Lcom/tencent/cos/xml/model/tag/eventstreaming/MessageDecoder;

.field private selectObjectContentResult:Lcom/tencent/cos/xml/model/object/SelectObjectContentResult;


# direct methods
.method public constructor <init>(Lcom/tencent/cos/xml/model/object/SelectObjectContentResult;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/ResponseBodyConverter;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->selectObjectContentResult:Lcom/tencent/cos/xml/model/object/SelectObjectContentResult;

    .line 76
    new-instance p1, Lcom/tencent/cos/xml/model/tag/eventstreaming/MessageDecoder;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/MessageDecoder;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->messageDecoder:Lcom/tencent/cos/xml/model/tag/eventstreaming/MessageDecoder;

    .line 77
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->localPath:Ljava/lang/String;

    return-void
.end method

.method private closeFileOutputStream(Ljava/io/FileOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 158
    :try_start_0
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 160
    const-string v0, "SelectObjectContentConverter"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 161
    new-instance v0, Lcom/tencent/qcloud/core/common/QCloudClientException;

    invoke-direct {v0, p1}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method private newFileOutputStream(Ljava/lang/String;)Ljava/io/FileOutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;
        }
    .end annotation

    .line 135
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 139
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 141
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 144
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 145
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :cond_2
    return-object v1

    :catch_0
    move-exception p1

    .line 148
    const-string v0, "SelectObjectContentConverter"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 149
    new-instance v0, Lcom/tencent/qcloud/core/common/QCloudClientException;

    invoke-direct {v0, p1}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private parseCOSXMLError(Lcom/tencent/qcloud/core/http/HttpResponse;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlServiceException;,
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 168
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->code()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_0

    return-void

    .line 170
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->message()Ljava/lang/String;

    move-result-object v1

    .line 171
    new-instance v2, Lcom/tencent/cos/xml/exception/CosXmlServiceException;

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->host()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    invoke-virtual {v2, v0}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setStatusCode(I)V

    .line 173
    const-string v0, "x-cos-request-id"

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/http/HttpResponse;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setRequestId(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 176
    new-instance v0, Lcom/tencent/cos/xml/model/tag/CosError;

    invoke-direct {v0}, Lcom/tencent/cos/xml/model/tag/CosError;-><init>()V

    .line 178
    :try_start_0
    invoke-static {p1, v0}, Lcom/tencent/cos/xml/utils/BaseXmlSlimParser;->parseError(Ljava/io/InputStream;Lcom/tencent/cos/xml/model/tag/CosError;)V

    .line 179
    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->code:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->code:Ljava/lang/String;

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setErrorCode(Ljava/lang/String;)Lcom/tencent/qcloud/core/common/QCloudServiceException;

    .line 180
    :cond_1
    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->message:Ljava/lang/String;

    if-eqz p1, :cond_2

    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->message:Ljava/lang/String;

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setErrorMessage(Ljava/lang/String;)V

    .line 181
    :cond_2
    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->requestId:Ljava/lang/String;

    if-eqz p1, :cond_3

    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->requestId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setRequestId(Ljava/lang/String;)V

    .line 182
    :cond_3
    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->resource:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget-object p1, v0, Lcom/tencent/cos/xml/model/tag/CosError;->resource:Ljava/lang/String;

    invoke-virtual {v2, p1}, Lcom/tencent/cos/xml/exception/CosXmlServiceException;->setServiceName(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 186
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->POOR_NETWORK:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 184
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->SERVERERROR:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/Throwable;)V

    throw v0

    .line 189
    :cond_4
    :goto_0
    throw v2
.end method


# virtual methods
.method public convert(Lcom/tencent/qcloud/core/http/HttpResponse;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/http/HttpResponse<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/qcloud/core/common/QCloudClientException;,
            Lcom/tencent/qcloud/core/common/QCloudServiceException;
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->parseCOSXMLError(Lcom/tencent/qcloud/core/http/HttpResponse;)V

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->selectObjectContentResult:Lcom/tencent/cos/xml/model/object/SelectObjectContentResult;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/model/object/SelectObjectContentResult;->parseResponseBody(Lcom/tencent/qcloud/core/http/HttpResponse;)V

    .line 85
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/http/HttpResponse;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    const/16 v0, 0x100

    .line 87
    new-array v0, v0, [B

    .line 89
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->localPath:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->newFileOutputStream(Ljava/lang/String;)Ljava/io/FileOutputStream;

    move-result-object v1

    .line 93
    :cond_0
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_3

    .line 95
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->messageDecoder:Lcom/tencent/cos/xml/model/tag/eventstreaming/MessageDecoder;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4, v2}, Lcom/tencent/cos/xml/model/tag/eventstreaming/MessageDecoder;->feed([BII)Ljava/util/List;

    move-result-object v3

    if-eqz v1, :cond_1

    .line 98
    invoke-virtual {v1, v0, v4, v2}, Ljava/io/FileOutputStream;->write([BII)V

    .line 101
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/cos/xml/model/tag/eventstreaming/Message;

    .line 102
    invoke-static {v3}, Lcom/tencent/cos/xml/model/tag/eventstreaming/SelectObjectContentEventUnmarshaller;->unmarshalMessage(Lcom/tencent/cos/xml/model/tag/eventstreaming/Message;)Lcom/tencent/cos/xml/model/tag/eventstreaming/SelectObjectContentEvent;

    move-result-object v3

    .line 103
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->contentListener:Lcom/tencent/cos/xml/listener/SelectObjectContentListener;

    if-eqz v4, :cond_2

    .line 104
    invoke-interface {v4, v3}, Lcom/tencent/cos/xml/listener/SelectObjectContentListener;->onProcess(Lcom/tencent/cos/xml/model/tag/eventstreaming/SelectObjectContentEvent;)V

    goto :goto_0

    .line 115
    :cond_3
    invoke-direct {p0, v1}, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->closeFileOutputStream(Ljava/io/FileOutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->selectObjectContentResult:Lcom/tencent/cos/xml/model/object/SelectObjectContentResult;

    return-object p1

    :catch_0
    move-exception p1

    .line 118
    const-string v0, "SelectObjectContentConverter"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 119
    new-instance v0, Lcom/tencent/qcloud/core/common/QCloudClientException;

    invoke-direct {v0, p1}, Lcom/tencent/qcloud/core/common/QCloudClientException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setContentListener(Lcom/tencent/cos/xml/listener/SelectObjectContentListener;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/SelectObjectContentConverter;->contentListener:Lcom/tencent/cos/xml/listener/SelectObjectContentListener;

    return-void
.end method
