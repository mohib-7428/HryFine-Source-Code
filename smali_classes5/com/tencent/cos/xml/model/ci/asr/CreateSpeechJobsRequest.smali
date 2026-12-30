.class public Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "CreateSpeechJobsRequest.java"


# instance fields
.field private final createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 58
    new-instance p1, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 282
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->checkParameters()V

    .line 283
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->input:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;->object:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->input:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;->url:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 286
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->output:Lcom/tencent/cos/xml/model/tag/Locator;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/Locator;->region:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->output:Lcom/tencent/cos/xml/model/tag/Locator;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/Locator;->bucket:Ljava/lang/String;

    .line 287
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->output:Lcom/tencent/cos/xml/model/tag/Locator;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/tag/Locator;->object:Ljava/lang/String;

    .line 288
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 291
    :cond_1
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->engineModelType:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 294
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iget v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->channelNum:I

    .line 297
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iget v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->resTextFormat:I

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 303
    const-string v0, "POST"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 272
    const-string p1, "/asr_jobs"

    return-object p1
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 308
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setCallBack(Ljava/lang/String;)V
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->callBack:Ljava/lang/String;

    return-void
.end method

.method public setCallBackFormat(Ljava/lang/String;)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->callBackFormat:Ljava/lang/String;

    return-void
.end method

.method public setCallBackMqConfig(Lcom/tencent/cos/xml/model/tag/CallBackMqConfig;)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->callBackMqConfig:Lcom/tencent/cos/xml/model/tag/CallBackMqConfig;

    return-void
.end method

.method public setCallBackType(Ljava/lang/String;)V
    .locals 1

    .line 259
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->callBackType:Ljava/lang/String;

    return-void
.end method

.method public setChannelNum(I)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->channelNum:I

    return-void
.end method

.method public setConvertNumMode(I)V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->convertNumMode:I

    return-void
.end method

.method public setEngineModelType(Ljava/lang/String;)V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->engineModelType:Ljava/lang/String;

    return-void
.end method

.method public setFilterDirty(I)V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->filterDirty:I

    return-void
.end method

.method public setFilterModal(I)V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->filterModal:I

    return-void
.end method

.method public setFilterPunc(I)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->filterPunc:I

    return-void
.end method

.method public setFirstChannelOnly(I)V
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->firstChannelOnly:I

    return-void
.end method

.method public setFlashAsr(Z)V
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput-boolean p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->flashAsr:Z

    return-void
.end method

.method public setFormat(Ljava/lang/String;)V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->format:Ljava/lang/String;

    return-void
.end method

.method public setInputObject(Ljava/lang/String;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->input:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;->object:Ljava/lang/String;

    return-void
.end method

.method public setInputUrl(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->input:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsInput;->url:Ljava/lang/String;

    return-void
.end method

.method public setJobLevel(I)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->jobLevel:I

    return-void
.end method

.method public setOutput(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->output:Lcom/tencent/cos/xml/model/tag/Locator;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/tag/Locator;->region:Ljava/lang/String;

    .line 95
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->output:Lcom/tencent/cos/xml/model/tag/Locator;

    iput-object p2, p1, Lcom/tencent/cos/xml/model/tag/Locator;->bucket:Ljava/lang/String;

    .line 96
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->output:Lcom/tencent/cos/xml/model/tag/Locator;

    iput-object p3, p1, Lcom/tencent/cos/xml/model/tag/Locator;->object:Ljava/lang/String;

    return-void
.end method

.method public setOutputFileType(Ljava/lang/String;)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->outputFileType:Ljava/lang/String;

    return-void
.end method

.method public setQueueId(Ljava/lang/String;)V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->queueId:Ljava/lang/String;

    return-void
.end method

.method public setResTextFormat(I)V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->resTextFormat:I

    return-void
.end method

.method public setSpeakerDiarization(I)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->speakerDiarization:I

    return-void
.end method

.method public setSpeakerNumber(I)V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->speakerNumber:I

    return-void
.end method

.method public setTemplateId(Ljava/lang/String;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->templateId:Ljava/lang/String;

    return-void
.end method

.method public setUserData(Ljava/lang/String;)V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iput-object p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->userData:Ljava/lang/String;

    return-void
.end method

.method public setWordInfo(I)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;->operation:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs$CreateSpeechJobsOperation;->speechRecognition:Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;

    iput p1, v0, Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechRecognition;->wordInfo:I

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

    .line 277
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/asr/CreateSpeechJobsRequest;->createSpeechJobs:Lcom/tencent/cos/xml/model/ci/asr/bean/CreateSpeechJobs;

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
