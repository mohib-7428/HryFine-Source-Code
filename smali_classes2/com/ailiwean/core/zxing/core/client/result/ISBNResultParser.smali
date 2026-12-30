.class public final Lcom/ailiwean/core/zxing/core/client/result/ISBNResultParser;
.super Lcom/ailiwean/core/zxing/core/client/result/ResultParser;
.source "ISBNResultParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/client/result/ResultParser;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;
    .locals 3

    .line 35
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move-result-object v0

    .line 36
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    .line 39
    :cond_0
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/client/result/ISBNResultParser;->getMassagedText(Lcom/ailiwean/core/zxing/core/Result;)Ljava/lang/String;

    move-result-object p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xd

    if-eq v0, v1, :cond_1

    return-object v2

    .line 44
    :cond_1
    const-string v0, "978"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "979"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v2

    .line 48
    :cond_2
    new-instance v0, Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/client/result/ISBNResultParser;->parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;

    move-result-object p1

    return-object p1
.end method
