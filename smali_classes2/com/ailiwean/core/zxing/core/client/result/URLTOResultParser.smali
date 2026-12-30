.class public final Lcom/ailiwean/core/zxing/core/client/result/URLTOResultParser;
.super Lcom/ailiwean/core/zxing/core/client/result/ResultParser;
.source "URLTOResultParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/client/result/ResultParser;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/client/result/URLTOResultParser;->parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;
    .locals 3

    .line 33
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/client/result/URLTOResultParser;->getMassagedText(Lcom/ailiwean/core/zxing/core/Result;)Ljava/lang/String;

    move-result-object p1

    .line 34
    const-string v0, "urlto:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "URLTO:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/16 v0, 0x3a

    const/4 v2, 0x6

    .line 37
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_1

    return-object v1

    :cond_1
    if-gt v0, v2, :cond_2

    goto :goto_0

    .line 41
    :cond_2
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_0
    add-int/lit8 v0, v0, 0x1

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 43
    new-instance v0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;

    invoke-direct {v0, p1, v1}, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
