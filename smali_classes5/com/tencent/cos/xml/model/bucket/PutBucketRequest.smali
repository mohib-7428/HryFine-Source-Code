.class public final Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "PutBucketRequest.java"


# instance fields
.field private createBucketConfiguration:Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 47
    iput-object p1, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->createBucketConfiguration:Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;

    return-void
.end method


# virtual methods
.method public enableMAZ(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 59
    new-instance p1, Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->createBucketConfiguration:Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 61
    iput-object p1, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->createBucketConfiguration:Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;

    :goto_0
    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 161
    const-string v0, "PUT"

    return-object v0
.end method

.method public setXCOSACL(Lcom/tencent/cos/xml/common/COSACL;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 83
    const-string/jumbo v0, "x-cos-acl"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/common/COSACL;->getAcl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSACL(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 71
    const-string/jumbo v0, "x-cos-acl"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSGrantRead(Lcom/tencent/cos/xml/model/tag/ACLAccount;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 96
    const-string/jumbo v0, "x-cos-grant-read"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/ACLAccount;->getAccount()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSGrantRead(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 109
    const-string/jumbo v0, "x-cos-grant-read"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSGrantWrite(Lcom/tencent/cos/xml/model/tag/ACLAccount;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 122
    const-string/jumbo v0, "x-cos-grant-write"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/ACLAccount;->getAccount()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSGrantWrite(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 135
    const-string/jumbo v0, "x-cos-grant-write"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSReadWrite(Lcom/tencent/cos/xml/model/tag/ACLAccount;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 145
    const-string/jumbo v0, "x-cos-grant-full-control"

    invoke-virtual {p1}, Lcom/tencent/cos/xml/model/tag/ACLAccount;->getAccount()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setXCOSReadWrite(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 155
    const-string/jumbo v0, "x-cos-grant-full-control"

    invoke-virtual {p0, v0, p1}, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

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

    .line 166
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketRequest;->createBucketConfiguration:Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;

    if-eqz v0, :cond_0

    .line 167
    const-string v1, "application/xml"

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/XmlBuilder;->buildCreateBucketConfiguration(Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->string(Ljava/lang/String;Ljava/lang/String;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 169
    new-array v0, v0, [B

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;

    move-result-object v0

    invoke-static {v0}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->wrap(Lokhttp3/RequestBody;)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method
