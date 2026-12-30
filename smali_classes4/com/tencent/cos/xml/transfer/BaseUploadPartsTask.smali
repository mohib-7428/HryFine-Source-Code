.class abstract Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;
.super Ljava/lang/Object;
.source "UploadPartsTask.java"


# instance fields
.field protected final TAG:Ljava/lang/String;

.field protected mCosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

.field protected mMaxPartSize:J

.field protected mOffset:J

.field protected mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

.field protected mSize:J

.field protected mStartNumber:I

.field protected mUploadId:Ljava/lang/String;

.field private progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

.field protected taskId:Ljava/lang/String;

.field protected uploadParts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/crypto/COSDirect;Lcom/tencent/cos/xml/model/object/PutObjectRequest;JJILjava/lang/String;)V
    .locals 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->uploadParts:Ljava/util/Set;

    const-wide/32 v0, 0x100000

    .line 81
    iput-wide v0, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mMaxPartSize:J

    .line 83
    const-string v0, "QCloudUpload"

    iput-object v0, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->TAG:Ljava/lang/String;

    .line 88
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mCosDirect:Lcom/tencent/cos/xml/crypto/COSDirect;

    .line 89
    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    .line 90
    iput-wide p3, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mOffset:J

    .line 91
    iput-wide p5, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mSize:J

    .line 92
    iput p7, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mStartNumber:I

    .line 93
    iput-object p8, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mUploadId:Ljava/lang/String;

    return-void
.end method

.method private getUploadPartHeaders(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/cos/xml/model/object/PutObjectRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 135
    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_0

    .line 137
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    return-object p1

    .line 139
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 140
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 141
    const-string v3, "x-cos-server-side-encryption"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "x-cos-traffic-limit"

    .line 142
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 143
    :cond_2
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    return-object v0
.end method


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract cancel(Z)V
.end method

.method getUploadRequest(IJJ)Lcom/tencent/cos/xml/model/object/UploadPartRequest;
    .locals 13

    move-object v0, p0

    .line 104
    iget-wide v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mOffset:J

    iget-wide v3, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mSize:J

    add-long/2addr v1, v3

    cmp-long v1, p2, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    return-object v2

    .line 108
    :cond_0
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getSrcPath()Ljava/lang/String;

    move-result-object v5

    .line 109
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getUri()Landroid/net/Uri;

    move-result-object v6

    .line 110
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getBucket()Ljava/lang/String;

    move-result-object v3

    .line 111
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getCosPath()Ljava/lang/String;

    move-result-object v4

    .line 112
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/object/PutObjectRequest;->getRegion()Ljava/lang/String;

    move-result-object v11

    if-eqz v5, :cond_1

    .line 118
    new-instance v12, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    iget-object v10, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mUploadId:Ljava/lang/String;

    move-object v1, v12

    move-object v2, v3

    move-object v3, v4

    move v4, p1

    move-wide v6, p2

    move-wide/from16 v8, p4

    invoke-direct/range {v1 .. v10}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JJLjava/lang/String;)V

    :goto_0
    move-object v2, v12

    goto :goto_1

    :cond_1
    if-eqz v6, :cond_2

    .line 120
    new-instance v12, Lcom/tencent/cos/xml/model/object/UploadPartRequest;

    iget-object v10, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mUploadId:Ljava/lang/String;

    move-object v1, v12

    move-object v2, v3

    move-object v3, v4

    move v4, p1

    move-object v5, v6

    move-wide v6, p2

    move-wide/from16 v8, p4

    invoke-direct/range {v1 .. v10}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;-><init>(Ljava/lang/String;Ljava/lang/String;ILandroid/net/Uri;JJLjava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v2, :cond_5

    .line 124
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 125
    invoke-virtual {v2, v11}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setRegion(Ljava/lang/String;)V

    .line 127
    :cond_3
    iget-object v1, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mPutObjectRequest:Lcom/tencent/cos/xml/model/object/PutObjectRequest;

    invoke-direct {p0, v1}, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->getUploadPartHeaders(Lcom/tencent/cos/xml/model/object/PutObjectRequest;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setRequestHeaders(Ljava/util/Map;)V

    add-long v3, p2, p4

    .line 128
    iget-wide v5, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mOffset:J

    iget-wide v7, v0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->mSize:J

    add-long/2addr v5, v7

    cmp-long v1, v3, v5

    if-ltz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v2, v1}, Lcom/tencent/cos/xml/model/object/UploadPartRequest;->setLastPart(Z)V

    :cond_5
    return-object v2
.end method

.method notifyProgressChange(JJ)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz v0, :cond_0

    .line 151
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    :cond_0
    return-void
.end method

.method public setProgressListener(Lcom/tencent/cos/xml/listener/CosXmlProgressListener;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->progressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    return-void
.end method

.method public setTaskId(Ljava/lang/String;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/BaseUploadPartsTask;->taskId:Ljava/lang/String;

    return-void
.end method

.method public abstract upload()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
