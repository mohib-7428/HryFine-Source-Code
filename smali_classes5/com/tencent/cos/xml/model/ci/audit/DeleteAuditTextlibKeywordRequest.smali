.class public Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "DeleteAuditTextlibKeywordRequest.java"


# instance fields
.field private deleteAuditTextlibKeyword:Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;

.field private final libID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 52
    new-instance p1, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;

    invoke-direct {p1}, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;-><init>()V

    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->deleteAuditTextlibKeyword:Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;

    .line 61
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->libID:Ljava/lang/String;

    .line 62
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p1, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;->keywordIDs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addKeywordID(Ljava/lang/String;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->deleteAuditTextlibKeyword:Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;

    iget-object v0, v0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;->keywordIDs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 85
    const-string v0, "DELETE"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 75
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->libID:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "/audit/textlib/%s/keyword"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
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

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordRequest;->deleteAuditTextlibKeyword:Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeyword;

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
