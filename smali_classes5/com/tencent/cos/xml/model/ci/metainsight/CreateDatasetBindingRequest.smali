.class public Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBindingRequest;
.super Lcom/tencent/cos/xml/model/appid/AppIdRequest;
.source "CreateDatasetBindingRequest.java"


# instance fields
.field private createDatasetBinding:Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBinding;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 58
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/appid/AppIdRequest;-><init>(Ljava/lang/String;)V

    .line 59
    const-string p1, "Accept"

    const-string v0, "application/json"

    invoke-virtual {p0, p1, v0}, Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBindingRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 84
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 74
    const-string p1, "/datasetbinding"

    return-object p1
.end method

.method public setCreateDatasetBinding(Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBinding;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBindingRequest;->createDatasetBinding:Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBinding;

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

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBindingRequest;->createDatasetBinding:Lcom/tencent/cos/xml/model/ci/metainsight/CreateDatasetBinding;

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
