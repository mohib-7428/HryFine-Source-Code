.class public Lcom/tencent/cos/xml/model/bucket/PutBucketIntelligentTieringRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "PutBucketIntelligentTieringRequest.java"


# static fields
.field public static final STATUS_ENABLED:Ljava/lang/String; = "Enabled"

.field public static final STATUS_SUSPEND:Ljava/lang/String; = "Suspended"


# instance fields
.field private configuration:Lcom/tencent/cos/xml/model/tag/IntelligentTieringConfiguration;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 44
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->checkParameters()V

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 29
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

    .line 38
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketIntelligentTieringRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "intelligenttiering"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    invoke-super {p0}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;->getQueryString()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestBody()Lcom/tencent/qcloud/core/http/RequestBodySerializer;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketIntelligentTieringRequest;->configuration:Lcom/tencent/cos/xml/model/tag/IntelligentTieringConfiguration;

    invoke-static {v0}, Lcom/tencent/cos/xml/utils/QCloudXmlUtils;->toXml(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 53
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    int-to-long v5, v0

    .line 52
    const-string/jumbo v1, "text/plain"

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Lcom/tencent/qcloud/core/http/RequestBodySerializer;->bytes(Ljava/lang/String;[BJJ)Lcom/tencent/qcloud/core/http/RequestBodySerializer;

    move-result-object v0

    return-object v0
.end method

.method public setConfiguration(Lcom/tencent/cos/xml/model/tag/IntelligentTieringConfiguration;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/tencent/cos/xml/model/bucket/PutBucketIntelligentTieringRequest;->configuration:Lcom/tencent/cos/xml/model/tag/IntelligentTieringConfiguration;

    return-void
.end method
