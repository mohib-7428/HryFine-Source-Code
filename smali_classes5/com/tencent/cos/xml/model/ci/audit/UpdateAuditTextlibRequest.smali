.class public Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;
.super Lcom/tencent/cos/xml/model/bucket/BucketRequest;
.source "UpdateAuditTextlibRequest.java"


# instance fields
.field private final libID:Ljava/lang/String;

.field private updateAuditTextlib:Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlib;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/bucket/BucketRequest;-><init>(Ljava/lang/String;)V

    .line 60
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;->libID:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 83
    const-string v0, "PUT"

    return-object v0
.end method

.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 1

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "/audit/textlib/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;->libID:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;->bucket:Ljava/lang/String;

    const-string v2, "${bucket}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public updateAuditTextlib(Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlib;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;->updateAuditTextlib:Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlib;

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

    .line 78
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlibRequest;->updateAuditTextlib:Lcom/tencent/cos/xml/model/ci/audit/UpdateAuditTextlib;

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
