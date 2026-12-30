.class public interface abstract Lcom/ailiwean/core/zxing/core/Writer;
.super Ljava/lang/Object;
.source "Writer.java"


# virtual methods
.method public abstract encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;II)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/WriterException;
        }
    .end annotation
.end method

.method public abstract encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;IILjava/util/Map;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/ailiwean/core/zxing/core/BarcodeFormat;",
            "II",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/EncodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/common/BitMatrix;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/WriterException;
        }
    .end annotation
.end method
