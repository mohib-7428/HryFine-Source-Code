.class public Lcom/tencent/cos/xml/model/object/GetObjectRequest;
.super Lcom/tencent/cos/xml/model/object/ObjectRequest;
.source "GetObjectRequest.java"

# interfaces
.implements Lcom/tencent/cos/xml/model/object/SaveLocalRequest;
.implements Lcom/tencent/cos/xml/model/object/TransferRequest;


# instance fields
.field private fileContentUri:Landroid/net/Uri;

.field private fileOffset:J

.field private objectKeySimplifyCheck:Z

.field private progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

.field private range:Lcom/tencent/cos/xml/common/Range;

.field private rspCacheControl:Ljava/lang/String;

.field private rspContentDisposition:Ljava/lang/String;

.field private rspContentEncoding:Ljava/lang/String;

.field private rspContentLanguage:Ljava/lang/String;

.field private rspContentType:Ljava/lang/String;

.field private rspExpires:Ljava/lang/String;

.field private saveFileName:Ljava/lang/String;

.field private savePath:Ljava/lang/String;

.field private versionId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 100
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 59
    iput-wide p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileOffset:J

    const/4 p1, 0x1

    .line 67
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->objectKeySimplifyCheck:Z

    .line 101
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileContentUri:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 59
    iput-wide p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileOffset:J

    const/4 p1, 0x1

    .line 67
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->objectKeySimplifyCheck:Z

    .line 77
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/object/ObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 59
    iput-wide p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileOffset:J

    const/4 p1, 0x1

    .line 67
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->objectKeySimplifyCheck:Z

    .line 89
    iput-object p3, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    .line 90
    iput-object p4, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->saveFileName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    const-string v0, "/"

    .line 427
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->checkParameters()V

    .line 429
    iget-boolean v1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->objectKeySimplifyCheck:Z

    if-eqz v1, :cond_1

    .line 430
    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->cosPath:Ljava/lang/String;

    .line 432
    :try_start_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->cosPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 433
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 435
    const-string v3, "GetObjectRequest"

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 436
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 437
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "The key in the getobject is illegal"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    return-void
.end method

.method public getDownloadPath()Ljava/lang/String;
    .locals 4

    .line 339
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 340
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    .line 345
    :goto_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 346
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 347
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 349
    :cond_1
    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->saveFileName:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->saveFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 353
    :cond_2
    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->cosPath:Ljava/lang/String;

    if-eqz v2, :cond_5

    .line 354
    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->cosPath:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_3

    .line 356
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->cosPath:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 358
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->cosPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :cond_5
    :goto_1
    return-object v0
.end method

.method public getFileContentUri()Landroid/net/Uri;
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileContentUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getFileOffset()J
    .locals 2

    .line 105
    iget-wide v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileOffset:J

    return-wide v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 386
    const-string v0, "GET"

    return-object v0
.end method

.method public getProgressListener()Lcom/tencent/cos/xml/listener/CosXmlProgressListener;
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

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

    .line 391
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->versionId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 392
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "versionId"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->versionId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentType:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 395
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "response-content-type"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentType:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentLanguage:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 398
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "response-content-language"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentLanguage:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspExpires:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 401
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "response-expires"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspExpires:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    :cond_3
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspCacheControl:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 404
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "response-cache-control"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspCacheControl:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    :cond_4
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentDisposition:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 407
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "response-content-disposition"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentDisposition:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    :cond_5
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentEncoding:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 410
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "response-content-encoding"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentEncoding:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    :cond_6
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/ObjectRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRange()Lcom/tencent/cos/xml/common/Range;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->range:Lcom/tencent/cos/xml/common/Range;

    return-object v0
.end method

.method public getRspCacheControl()Ljava/lang/String;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspCacheControl:Ljava/lang/String;

    return-object v0
.end method

.method public getRspContentDispositon()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentDisposition:Ljava/lang/String;

    return-object v0
.end method

.method public getRspContentEncoding()Ljava/lang/String;
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getRspContentLanguage()Ljava/lang/String;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getRspContentType()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentType:Ljava/lang/String;

    return-object v0
.end method

.method public getRspExpires()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspExpires:Ljava/lang/String;

    return-object v0
.end method

.method public getSaveFileName()Ljava/lang/String;
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->saveFileName:Ljava/lang/String;

    return-object v0
.end method

.method public getSaveLocalOffset()J
    .locals 2

    .line 381
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getFileOffset()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSaveLocalPath()Ljava/lang/String;
    .locals 1

    .line 371
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getDownloadPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSaveLocalUri()Landroid/net/Uri;
    .locals 1

    .line 376
    invoke-virtual {p0}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->getFileContentUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getSavePath()Ljava/lang/String;
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    return-object v0
.end method

.method public isObjectKeySimplifyCheck()Z
    .locals 1

    .line 334
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->objectKeySimplifyCheck:Z

    return v0
.end method

.method public setFileOffset(J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 110
    iput-wide p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->fileOffset:J

    :cond_0
    return-void
.end method

.method public setIfMatch(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 267
    const-string v0, "If-Match"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setIfModifiedSince(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 255
    const-string v0, "If-Modified-Since"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setIfNONEMatch(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 273
    const-string v0, "If-None-Match"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setIfUnmodifiedSince(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 261
    const-string v0, "If-Unmodified-Since"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setObjectKeySimplifyCheck(Z)V
    .locals 0

    .line 330
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->objectKeySimplifyCheck:Z

    return-void
.end method

.method public setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-void
.end method

.method public setRange(J)V
    .locals 2

    const-wide/16 v0, -0x1

    .line 238
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->setRange(JJ)V

    return-void
.end method

.method public setRange(JJ)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    move-wide p1, v0

    .line 227
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/common/Range;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/common/Range;-><init>(JJ)V

    .line 228
    iget-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->requestHeaders:Ljava/util/Map;

    const-string p2, "Range"

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    invoke-virtual {v0}, Lcom/tencent/cos/xml/common/Range;->getRange()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iput-object v0, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->range:Lcom/tencent/cos/xml/common/Range;

    return-void
.end method

.method public setRspCacheControl(Ljava/lang/String;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspCacheControl:Ljava/lang/String;

    return-void
.end method

.method public setRspContentDispositon(Ljava/lang/String;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentDisposition:Ljava/lang/String;

    return-void
.end method

.method public setRspContentEncoding(Ljava/lang/String;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentEncoding:Ljava/lang/String;

    return-void
.end method

.method public setRspContentLanguage(Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentLanguage:Ljava/lang/String;

    return-void
.end method

.method public setRspContentType(Ljava/lang/String;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspContentType:Ljava/lang/String;

    return-void
.end method

.method public setRspExpires(Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->rspExpires:Ljava/lang/String;

    return-void
.end method

.method public setSaveFileName(Ljava/lang/String;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->saveFileName:Ljava/lang/String;

    return-void
.end method

.method public setSavePath(Ljava/lang/String;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->savePath:Ljava/lang/String;

    return-void
.end method

.method public setTrafficLimit(J)V
    .locals 1

    .line 422
    const-string/jumbo v0, "x-cos-traffic-limit"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setVersionId(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->versionId:Ljava/lang/String;

    return-void
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method
