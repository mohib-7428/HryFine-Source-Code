.class public final Lcom/tencent/cos/xml/model/ci/ai/DescribeAiQueuesRequest;
.super Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesRequest;
.source "DescribeAiQueuesRequest.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesRequest;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/ci/BaseDescribeQueuesRequest;-><init>(Ljava/lang/String;)V

    .line 42
    iput-object p2, p0, Lcom/tencent/cos/xml/model/ci/ai/DescribeAiQueuesRequest;->region:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPath(Lcom/tencent/cos/xml/CosXmlServiceConfig;)Ljava/lang/String;
    .locals 0

    .line 47
    const-string p1, "/ai_queue"

    return-object p1
.end method
