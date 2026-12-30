.class public final Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "PutBucketLifecycleRequest.java"


# instance fields
.field private lifecycleConfiguration:Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 49
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 50
    new-instance p1, Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;->lifecycleConfiguration:Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p1, Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;->rules:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getLifecycleConfiguration()Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;->lifecycleConfiguration:Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 56
    const-string v0, "PUT"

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

    .line 61
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "lifecycle"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public isNeedMD5()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setRuleList(Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration$Rule;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 89
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;->lifecycleConfiguration:Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;->rules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setRuleList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration$Rule;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;->lifecycleConfiguration:Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;->rules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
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

    .line 67
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketLifecycleRequest;->lifecycleConfiguration:Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;

    .line 68
    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/XmlBuilder;->buildLifecycleConfigurationXML(Lcom/tencent/cos/xml/model/tag/LifecycleConfiguration;)Ljava/lang/String;

    move-result-object v0

    .line 67
    const-string v1, "application/xml"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->string(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method
