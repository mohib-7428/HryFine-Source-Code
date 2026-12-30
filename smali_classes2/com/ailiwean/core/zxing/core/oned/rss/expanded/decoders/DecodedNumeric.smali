.class final Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;
.super Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedObject;
.source "DecodedNumeric.java"


# static fields
.field static final FNC1:I = 0xa


# instance fields
.field private final firstDigit:I

.field private final secondDigit:I


# direct methods
.method constructor <init>(III)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedObject;-><init>(I)V

    if-ltz p2, :cond_0

    const/16 p1, 0xa

    if-gt p2, p1, :cond_0

    if-ltz p3, :cond_0

    if-gt p3, p1, :cond_0

    .line 50
    iput p2, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I

    .line 51
    iput p3, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I

    return-void

    .line 47
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/FormatException;->getFormatInstance()Lcom/ailiwean/core/zxing/core/FormatException;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method getFirstDigit()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I

    return v0
.end method

.method getSecondDigit()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I

    return v0
.end method

.method getValue()I
    .locals 2

    .line 63
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I

    mul-int/lit8 v0, v0, 0xa

    iget v1, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I

    add-int/2addr v0, v1

    return v0
.end method

.method isFirstDigitFNC1()Z
    .locals 2

    .line 67
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->firstDigit:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isSecondDigitFNC1()Z
    .locals 2

    .line 71
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/decoders/DecodedNumeric;->secondDigit:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
