.class public final Lcom/ailiwean/core/zxing/core/MultiFormatReader;
.super Ljava/lang/Object;
.source "MultiFormatReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# static fields
.field private static final EMPTY_READER_ARRAY:[Lcom/ailiwean/core/zxing/core/Reader;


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

.field private readers:[Lcom/ailiwean/core/zxing/core/Reader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 41
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/Reader;

    sput-object v0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->EMPTY_READER_ARRAY:[Lcom/ailiwean/core/zxing/core/Reader;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    if-eqz v0, :cond_0

    .line 172
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 174
    :try_start_0
    iget-object v4, p0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->hints:Ljava/util/Map;

    invoke-interface {v3, p1, v4}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 180
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->setHints(Ljava/util/Map;)V

    .line 58
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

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

    .line 71
    invoke-virtual {p0, p2}, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->setHints(Ljava/util/Map;)V

    .line 72
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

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

    .line 85
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 86
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->setHints(Ljava/util/Map;)V

    .line 88
    :cond_0
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->decodeInternal(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public reset()V
    .locals 4

    .line 163
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    if-eqz v0, :cond_0

    .line 164
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 165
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

    .line 99
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->hints:Ljava/util/Map;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 101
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

    .line 103
    :cond_1
    sget-object v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 104
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    .line 105
    :goto_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_a

    .line 107
    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 108
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 109
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 110
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_8:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 111
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODABAR:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 112
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_39:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 113
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_93:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 114
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 115
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->ITF:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 116
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_14:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 117
    invoke-interface {v3, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_EXPANDED:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 118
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

    .line 121
    new-instance v1, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v1, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_4
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 124
    new-instance v1, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_5
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->DATA_MATRIX:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 127
    new-instance v1, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 129
    :cond_6
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->AZTEC:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 130
    new-instance v1, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 132
    :cond_7
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->PDF_417:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 133
    new-instance v1, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 135
    :cond_8
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->MAXICODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v3, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 136
    new-instance v1, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;-><init>()V

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_9
    if-eqz v0, :cond_a

    if-eqz v2, :cond_a

    .line 140
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_a
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    if-nez v2, :cond_b

    .line 145
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 148
    :cond_b
    new-instance v0, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/qrcode/QRCodeReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 149
    new-instance v0, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/datamatrix/DataMatrixReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 150
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/aztec/AztecReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 151
    new-instance v0, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/pdf417/PDF417Reader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 152
    new-instance v0, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/maxicode/MaxiCodeReader;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    if-eqz v2, :cond_c

    .line 155
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 158
    :cond_c
    sget-object p1, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->EMPTY_READER_ARRAY:[Lcom/ailiwean/core/zxing/core/Reader;

    invoke-interface {v4, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ailiwean/core/zxing/core/Reader;

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/MultiFormatReader;->readers:[Lcom/ailiwean/core/zxing/core/Reader;

    return-void
.end method
