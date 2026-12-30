.class public final Lcom/ailiwean/core/zxing/core/client/result/ProductResultParser;
.super Lcom/ailiwean/core/zxing/core/client/result/ResultParser;
.source "ProductResultParser.java"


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
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/client/result/ProductResultParser;->parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ProductParsedResult;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ProductParsedResult;
    .locals 3

    .line 34
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move-result-object v0

    .line 35
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_8:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    if-eq v0, v1, :cond_0

    return-object v2

    .line 39
    :cond_0
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/client/result/ProductResultParser;->getMassagedText(Lcom/ailiwean/core/zxing/core/Result;)Ljava/lang/String;

    move-result-object p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p1, v1}, Lcom/ailiwean/core/zxing/core/client/result/ProductResultParser;->isStringOfDigits(Ljava/lang/CharSequence;I)Z

    move-result v1

    if-nez v1, :cond_1

    return-object v2

    .line 47
    :cond_1
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    .line 48
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/oned/UPCEReader;->convertUPCEtoUPCA(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, p1

    .line 53
    :goto_0
    new-instance v1, Lcom/ailiwean/core/zxing/core/client/result/ProductParsedResult;

    invoke-direct {v1, p1, v0}, Lcom/ailiwean/core/zxing/core/client/result/ProductParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method
