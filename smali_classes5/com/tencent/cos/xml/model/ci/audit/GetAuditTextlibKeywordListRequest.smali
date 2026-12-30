.class public Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "GetAuditTextlibKeywordListRequest.java"


# instance fields
.field public content:Ljava/lang/String;

.field public label:Ljava/lang/String;

.field private final libid:Ljava/lang/String;

.field public limit:I

.field public offset:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 61
    iput p1, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->offset:I

    .line 65
    iput p1, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->limit:I

    .line 74
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->libid:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 106
    const-string v0, "GET"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 96
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->libid:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "/audit/textlib/%s/keyword"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getQueryString()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->content:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "content"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->content:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->label:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 83
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "label"

    iget-object v2, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->label:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_1
    iget v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->offset:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 86
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->queryParameters:Ljava/util/Map;

    iget v2, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->offset:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "offset"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    :cond_2
    iget v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->limit:I

    if-eq v0, v1, :cond_3

    .line 89
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->queryParameters:Ljava/util/Map;

    iget v1, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->limit:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "limit"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :cond_3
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

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
