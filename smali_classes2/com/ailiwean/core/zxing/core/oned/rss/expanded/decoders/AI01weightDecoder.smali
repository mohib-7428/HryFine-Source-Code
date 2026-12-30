.class abstract Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI01weightDecoder;
.super Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI01decoder;
.source "AI01weightDecoder.java"


# direct methods
.method constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitArray;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI01decoder;-><init>(Lcom/ailiwean/core/zxing/core/common/BitArray;)V

    return-void
.end method


# virtual methods
.method protected abstract addWeightCode(Ljava/lang/StringBuilder;I)V
.end method

.method protected abstract checkWeight(I)I
.end method

.method final encodeCompressedWeight(Ljava/lang/StringBuilder;II)V
    .locals 2

    .line 42
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI01weightDecoder;->getGeneralDecoder()Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/GeneralAppIdDecoder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I

    move-result p2

    .line 43
    invoke-virtual {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI01weightDecoder;->addWeightCode(Ljava/lang/StringBuilder;I)V

    .line 45
    invoke-virtual {p0, p2}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI01weightDecoder;->checkWeight(I)I

    move-result p2

    const p3, 0x186a0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 49
    div-int v1, p2, p3

    if-nez v1, :cond_0

    const/16 v1, 0x30

    .line 50
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 52
    :cond_0
    div-int/lit8 p3, p3, 0xa

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 54
    :cond_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method
