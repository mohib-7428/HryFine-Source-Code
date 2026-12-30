.class public Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "CreateWordsGeneralizeJobRequest.java"


# instance fields
.field private final createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 58
    new-instance p1, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 133
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->checkParameters()V

    .line 134
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->input:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;->object:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "input must be non-empty"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 141
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 123
    const-string p1, "/ai_jobs"

    return-object p1
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 146
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setCallBack(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->callBack:Ljava/lang/String;

    return-void
.end method

.method public setCallBackFormat(Ljava/lang/String;)V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->callBackFormat:Ljava/lang/String;

    return-void
.end method

.method public setInputObject(Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->input:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobInput;->object:Ljava/lang/String;

    return-void
.end method

.method public setJobLevel(I)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->operation:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;->jobLevel:I

    return-void
.end method

.method public setNerMethod(Ljava/lang/String;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->operation:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;->wordsGeneralize:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;->nerMethod:Ljava/lang/String;

    return-void
.end method

.method public setQueueId(Ljava/lang/String;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->queueId:Ljava/lang/String;

    return-void
.end method

.method public setSegMethod(Ljava/lang/String;)V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->operation:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;->wordsGeneralize:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralize;->segMethod:Ljava/lang/String;

    return-void
.end method

.method public setUserData(Ljava/lang/String;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;->operation:Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/ai/bean/WordsGeneralizeJobOperation;->userData:Ljava/lang/String;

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

    .line 128
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/ai/CreateWordsGeneralizeJobRequest;->createWordsGeneralizeJob:Lcom/tencent/cos/xml/model/ci/ai/bean/CreateWordsGeneralizeJob;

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
