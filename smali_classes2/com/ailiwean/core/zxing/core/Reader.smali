.class public interface abstract Lcom/ailiwean/core/zxing/core/Reader;
.super Ljava/lang/Object;
.source "Reader.java"


# virtual methods
.method public abstract decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation
.end method

.method public abstract decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation
.end method

.method public abstract reset()V
.end method
