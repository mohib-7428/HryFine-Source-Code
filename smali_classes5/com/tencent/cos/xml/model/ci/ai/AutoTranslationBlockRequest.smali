.class public Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "AutoTranslationBlockRequest.java"


# instance fields
.field public ciProcess:Ljava/lang/String;

.field public inputText:Ljava/lang/String;

.field public sourceLang:Ljava/lang/String;

.field public targetLang:Ljava/lang/String;

.field public textDomain:Ljava/lang/String;

.field public textStyle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 47
    const-string p1, "AutoTranslationBlock"

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->ciProcess:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 99
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 91
    const-string p1, "/"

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

    .line 81
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "ci-process"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->ciProcess:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "InputText"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->inputText:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "SourceLang"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->sourceLang:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "TargetLang"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->targetLang:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "TextDomain"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->textDomain:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "TextStyle"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/ai/AutoTranslationBlockRequest;->textStyle:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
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
