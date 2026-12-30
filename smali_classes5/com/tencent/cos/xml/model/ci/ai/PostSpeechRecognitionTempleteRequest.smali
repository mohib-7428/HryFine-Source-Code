.class public Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTempleteRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "PostSpeechRecognitionTempleteRequest.java"


# instance fields
.field private postSpeechRecognitionTemplete:Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTemplete;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 79
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 69
    const-string p1, "/template"

    return-object p1
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTempleteRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTempleteRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setPostSpeechRecognitionTemplete(Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTemplete;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTempleteRequest;->postSpeechRecognitionTemplete:Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTemplete;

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

    .line 74
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTempleteRequest;->postSpeechRecognitionTemplete:Lcom/tencent/cos/xml/model/ci/ai/PostSpeechRecognitionTemplete;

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
