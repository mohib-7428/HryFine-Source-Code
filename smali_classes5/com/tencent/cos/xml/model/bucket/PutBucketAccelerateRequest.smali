.class public final Lcom/tencent/cos/xml/model/bucket/PutBucketAccelerateRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "PutBucketAccelerateRequest.java"


# instance fields
.field private enable:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 52
    iput-boolean p2, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketAccelerateRequest;->enable:Z

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 63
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

    .line 57
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketAccelerateRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "accelerate"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method protected xmlBuilder()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketAccelerateRequest;->enable:Z

    .line 69
    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/XmlBuilder;->buildPutBucketAccelerateXML(Z)Ljava/lang/String;

    move-result-object v0

    .line 68
    const-string v1, "application/xml"

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->string(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method
