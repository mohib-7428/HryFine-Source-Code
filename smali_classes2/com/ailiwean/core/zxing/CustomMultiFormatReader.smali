.class public Lcom/ailiwean/core/zxing/CustomMultiFormatReader;
.super Ljava/lang/Object;
.source "CustomMultiFormatReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# static fields
.field static customMultiFormatReader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;


# instance fields
.field private hints:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;"
        }
    .end annotation
.end field

.field private mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

.field private readers:[Lcom/ailiwean/core/zxing/core/Reader;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    sget-object v0, Lcom/ailiwean/core/Config;->scanTypeConfig:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setType(Lcom/ailiwean/core/zxing/ScanTypeConfig;Ljava/util/Map;)V

    return-void
.end method

.method private decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 6

    .line 158
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 159
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 161
    :try_start_0
    iget-object v5, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->hints:Ljava/util/Map;

    invoke-interface {v4, p1, v5}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v4

    if-eqz v4, :cond_0

    move-object v1, v4

    :cond_0
    if-eqz v4, :cond_1

    .line 164
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_1

    return-object v1

    :catch_0
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public static getInstance()Lcom/ailiwean/core/zxing/CustomMultiFormatReader;
    .locals 2

    .line 216
    sget-object v0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->customMultiFormatReader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    if-nez v0, :cond_1

    .line 217
    const-class v0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    monitor-enter v0

    .line 218
    :try_start_0
    sget-object v1, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->customMultiFormatReader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    if-nez v1, :cond_0

    .line 219
    new-instance v1, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;-><init>()V

    sput-object v1, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->customMultiFormatReader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    .line 220
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 222
    :cond_1
    :goto_0
    sget-object v0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->customMultiFormatReader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    return-object v0
.end method


# virtual methods
.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 0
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
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decodeWithState(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    .line 74
    :cond_0
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public reset()V
    .locals 4

    .line 149
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    if-eqz v0, :cond_0

    .line 150
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 151
    invoke-interface {v3}, Lcom/ailiwean/core/zxing/core/Reader;->reset()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setHints(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->hints:Ljava/util/Map;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 87
    sget-object v2, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez p1, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    .line 89
    :cond_1
    sget-object v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 90
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    .line 91
    :goto_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_a

    .line 93
    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 94
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 95
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 96
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_8:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 97
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODABAR:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 98
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_39:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 99
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_93:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 100
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 101
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->ITF:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 102
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_14:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 103
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_EXPANDED:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 104
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :cond_3
    :goto_2
    if-eqz v0, :cond_4

    if-nez v2, :cond_4

    .line 107
    new-instance v1, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v1, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 109
    :cond_4
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 110
    new-instance v1, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 112
    :cond_5
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->DATA_MATRIX:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 113
    new-instance v1, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 115
    :cond_6
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->AZTEC:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 116
    new-instance v1, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 118
    :cond_7
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->PDF_417:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 119
    new-instance v1, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_8
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->MAXICODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 122
    new-instance v1, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_9
    if-eqz v0, :cond_a

    if-eqz v2, :cond_a

    .line 126
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 129
    :cond_a
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    if-nez v2, :cond_b

    .line 131
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 134
    :cond_b
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 135
    new-instance v0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 136
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 137
    new-instance v0, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 138
    new-instance v0, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    if-eqz v2, :cond_c

    .line 141
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_c
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result p1

    new-array p1, p1, [Lcom/ailiwean/core/zxing/core/Reader;

    invoke-interface {v4, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ailiwean/core/zxing/core/Reader;

    iput-object p1, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    return-void
.end method

.method public setType(Lcom/ailiwean/core/zxing/ScanTypeConfig;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/ScanTypeConfig;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    .line 184
    iput-object p2, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->hints:Ljava/util/Map;

    .line 185
    sget-object v0, Lcom/ailiwean/core/zxing/ScanTypeConfig;->CUSTOM:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 186
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "barcodeType \u4e3a BarcodeType.CUSTOM \u65f6 hintMap \u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 188
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setupReader()V

    return-void
.end method

.method protected setupReader()V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->ONE_DIMENSION:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_0

    .line 194
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->ONE_DIMENSION_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->TWO_DIMENSION:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_1

    .line 196
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->TWO_DIMENSION_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 197
    :cond_1
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->ONLY_QR_CODE:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_2

    .line 198
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->QR_CODE_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 199
    :cond_2
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->ONLY_CODE_128:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_3

    .line 200
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->CODE_128_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 201
    :cond_3
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->ONLY_EAN_13:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_4

    .line 202
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->EAN_13_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 203
    :cond_4
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->HIGH_FREQUENCY:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_5

    .line 204
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->HIGH_FREQUENCY_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 205
    :cond_5
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->mBarcodeType:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sget-object v1, Lcom/ailiwean/core/zxing/ScanTypeConfig;->CUSTOM:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    if-ne v0, v1, :cond_6

    .line 206
    iget-object v0, p0, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->hints:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    goto :goto_0

    .line 208
    :cond_6
    sget-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->ALL_HINT_MAP:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->setHints(Ljava/util/Map;)V

    :goto_0
    return-void
.end method
