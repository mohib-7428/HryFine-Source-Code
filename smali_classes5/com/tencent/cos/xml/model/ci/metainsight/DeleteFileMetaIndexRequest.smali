.class public Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndexRequest;
.super Lcom/tencent/cos/xml/model/appid/AppIdRequest;
.source "DeleteFileMetaIndexRequest.java"


# instance fields
.field private deleteFileMetaIndex:Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndex;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 57
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/appid/AppIdRequest;-><init>(Ljava/lang/String;)V

    .line 58
    const-string p1, "Accept"

    const-string v0, "application/json"

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndexRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 81
    const-string v0, "DELETE"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 71
    const-string p1, "/filemeta"

    return-object p1
.end method

.method public setDeleteFileMetaIndex(Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndex;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndexRequest;->deleteFileMetaIndex:Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndex;

    return-void
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndexRequest;->deleteFileMetaIndex:Lcom/tencent/cos/xml/model/ci/metainsight/DeleteFileMetaIndex;

    invoke-static {v0}, Lcom/tencent/cos/xml/utils/QCloudJsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "utf-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "application/json"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method
