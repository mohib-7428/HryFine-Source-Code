.class public final Lcom/ailiwean/core/zxing/core/oned/UPCAWriter;
.super Ljava/lang/Object;
.source "UPCAWriter.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Writer;


# instance fields
.field private final subWriter:Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAWriter;->subWriter:Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;

    return-void
.end method


# virtual methods
.method public encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;II)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/WriterException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 40
    invoke-virtual/range {v0 .. v5}, Lcom/ailiwean/core/zxing/core/oned/UPCAWriter;->encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;IILjava/util/Map;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;IILjava/util/Map;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 7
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

    .line 49
    sget-object v0, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    if-ne p2, v0, :cond_0

    .line 53
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/oned/UPCAWriter;->subWriter:Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "0"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;->encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;IILjava/util/Map;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    return-object p1

    .line 50
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Can only encode UPC-A, but got "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
