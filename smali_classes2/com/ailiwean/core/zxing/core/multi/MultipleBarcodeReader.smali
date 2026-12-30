.class public interface abstract Lcom/ailiwean/core/zxing/core/multi/MultipleBarcodeReader;
.super Ljava/lang/Object;
.source "MultipleBarcodeReader.java"


# virtual methods
.method public abstract decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)[Lcom/ailiwean/core/zxing/core/Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation
.end method

.method public abstract decodeMultiple(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/Result;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)[",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation
.end method
