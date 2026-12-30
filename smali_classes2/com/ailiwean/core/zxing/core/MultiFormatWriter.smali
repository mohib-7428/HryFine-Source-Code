.class public final Lcom/ailiwean/core/zxing/core/MultiFormatWriter;
.super Ljava/lang/Object;
.source "MultiFormatWriter.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Writer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 50
    invoke-virtual/range {v0 .. v5}, Lcom/ailiwean/core/zxing/core/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;IILjava/util/Map;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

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

    .line 60
    sget-object v0, Lcom/ailiwean/core/zxing/core/MultiFormatWriter$1;->$SwitchMap$com$ailiwean$core$zxing$core$BarcodeFormat:[I

    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 101
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "No encoder available for format "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 98
    :pswitch_0
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/AztecWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/aztec/AztecWriter;-><init>()V

    goto :goto_0

    .line 95
    :pswitch_1
    new-instance v0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixWriter;-><init>()V

    goto :goto_0

    .line 92
    :pswitch_2
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/CodaBarWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/CodaBarWriter;-><init>()V

    goto :goto_0

    .line 89
    :pswitch_3
    new-instance v0, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Writer;-><init>()V

    goto :goto_0

    .line 86
    :pswitch_4
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/ITFWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/ITFWriter;-><init>()V

    goto :goto_0

    .line 83
    :pswitch_5
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/Code128Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/Code128Writer;-><init>()V

    goto :goto_0

    .line 80
    :pswitch_6
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/Code93Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/Code93Writer;-><init>()V

    goto :goto_0

    .line 77
    :pswitch_7
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/Code39Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/Code39Writer;-><init>()V

    goto :goto_0

    .line 74
    :pswitch_8
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeWriter;-><init>()V

    goto :goto_0

    .line 71
    :pswitch_9
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/UPCAWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/UPCAWriter;-><init>()V

    goto :goto_0

    .line 68
    :pswitch_a
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/EAN13Writer;-><init>()V

    goto :goto_0

    .line 65
    :pswitch_b
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/UPCEWriter;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/UPCEWriter;-><init>()V

    goto :goto_0

    .line 62
    :pswitch_c
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/EAN8Writer;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/EAN8Writer;-><init>()V

    :goto_0
    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    .line 103
    invoke-interface/range {v1 .. v6}, Lcom/ailiwean/core/zxing/core/Writer;->encode(Ljava/lang/String;Lcom/ailiwean/core/zxing/core/BarcodeFormat;IILjava/util/Map;)Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
