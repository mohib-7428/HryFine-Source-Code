.class final Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI013103decoder;
.super Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI013x0xDecoder;
.source "AI013103decoder.java"


# direct methods
.method constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitArray;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AI013x0xDecoder;-><init>(Lcom/ailiwean/core/zxing/core/common/BitArray;)V

    return-void
.end method


# virtual methods
.method protected addWeightCode(Ljava/lang/StringBuilder;I)V
    .locals 0

    .line 43
    const-string p2, "(3103)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method protected checkWeight(I)I
    .locals 0

    return p1
.end method
