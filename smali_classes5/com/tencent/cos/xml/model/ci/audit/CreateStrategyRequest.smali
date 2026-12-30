.class public Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "CreateStrategyRequest.java"


# instance fields
.field private createStrategy:Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy;

.field private final service:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 62
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->service:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 91
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 81
    const-string p1, "/audit/strategy"

    return-object p1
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

    .line 75
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "service"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->service:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 96
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setStrategy(Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->createStrategy:Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy;

    return-void
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;,
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/CreateStrategyRequest;->createStrategy:Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy;

    invoke-static {v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->toXml(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "utf-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "application/xml"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[B)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method
