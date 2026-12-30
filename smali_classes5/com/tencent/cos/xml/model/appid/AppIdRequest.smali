.class public abstract Lcom/tencent/cos/xml/model/appid/AppIdRequest;
.super Lcom/tencent/cos/xml/model/CosXmlRequest;
.source "AppIdRequest.java"


# instance fields
.field public appid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/CosXmlRequest;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/tencent/cos/xml/model/appid/AppIdRequest;->appid:Ljava/lang/String;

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

    .line 51
    iget-object v0, p0, Lcom/tencent/cos/xml/model/appid/AppIdRequest;->requestURL:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/appid/AppIdRequest;->appid:Ljava/lang/String;

    if-eqz v0, :cond_1

    return-void

    .line 55
    :cond_1
    new-instance v0, Lcom/tencent/cos/xml/exception/CosXmlClientException;

    sget-object v1, Lcom/tencent/cos/xml/common/ClientErrorCode;->INVALID_ARGUMENT:Lcom/tencent/cos/xml/common/ClientErrorCode;

    invoke-virtual {v1}, Lcom/tencent/cos/xml/common/ClientErrorCode;->getCode()I

    move-result v1

    const-string v2, "appid must not be null"

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/exception/CosXmlClientException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public getRequestHost(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/tencent/cos/xml/model/appid/AppIdRequest;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/tencent/cos/xml/model/appid/AppIdRequest;->appid:Ljava/lang/String;

    const-string v2, "${appid}.ci.${region}.myqcloud.com"

    invoke-virtual {p1, v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig;->getRequestHostByAppId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
