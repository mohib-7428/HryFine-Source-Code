.class final Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AnyAIDecoder;
.super Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AbstractExpandedDecoder;
.source "AnyAIDecoder.java"


# static fields
.field private static final HEADER_SIZE:I = 0x5


# direct methods
.method constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitArray;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AbstractExpandedDecoder;-><init>(Lcom/ailiwean/core/zxing/core/common/BitArray;)V

    return-void
.end method


# virtual methods
.method public parseInformation()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/AnyAIDecoder;->getGeneralDecoder()Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/GeneralAppIdDecoder;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v1, v0, v2}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeAllCodes(Ljava/lang/StringBuilder;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
