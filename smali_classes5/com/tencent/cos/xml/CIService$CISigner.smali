.class Lcom/tencent/cos/xml/CIService$CISigner;
.super Lcom/tencent/qcloud/core/auth/COSXmlSigner;
.source "CIService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/CIService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CISigner"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/tencent/qcloud/core/auth/COSXmlSigner;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tencent/cos/xml/CIService$1;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/tencent/cos/xml/CIService$CISigner;-><init>()V

    return-void
.end method


# virtual methods
.method protected getSessionTokenKey()Ljava/lang/String;
    .locals 1

    .line 237
    const-string/jumbo v0, "x-ci-security-token"

    return-object v0
.end method
