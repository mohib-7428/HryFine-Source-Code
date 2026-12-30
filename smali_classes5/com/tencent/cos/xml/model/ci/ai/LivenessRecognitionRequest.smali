.class public Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "LivenessRecognitionRequest.java"


# instance fields
.field public bestFrameNum:I

.field public ciProcess:Ljava/lang/String;

.field public idCard:Ljava/lang/String;

.field public livenessType:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field protected final objectKey:Ljava/lang/String;

.field public validateData:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 48
    const-string p1, "LivenessRecognition"

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->ciProcess:Ljava/lang/String;

    .line 77
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->objectKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 101
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 93
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->objectKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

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

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ci-process"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->ciProcess:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "IdCard"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->idCard:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "Name"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "LivenessType"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->livenessType:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ValidateData"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->validateData:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->queryParameters:Ljava/util/Map;

    iget v1, p0, Lcom/tencent/cos/xml/model/ci/ai/LivenessRecognitionRequest;->bestFrameNum:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "BestFrameNum"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method
