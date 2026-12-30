.class public final Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;
.super Lcom/ailiwean/core/zxing/core/LuminanceSource;
.source "InvertedLuminanceSource.java"


# instance fields
.field private final delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V
    .locals 2

    .line 31
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;-><init>(II)V

    .line 32
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    return-void
.end method


# virtual methods
.method public crop(IIII)Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 2

    .line 63
    new-instance v0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->crop(IIII)Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method

.method public getMatrix()[B
    .locals 5

    .line 47
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getMatrix()[B

    move-result-object v0

    .line 48
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    .line 49
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 51
    aget-byte v4, v0, v3

    and-int/lit16 v4, v4, 0xff

    rsub-int v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public getRow(I[B)[B
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getRow(I[B)[B

    move-result-object p1

    .line 38
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->getWidth()I

    move-result p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 40
    aget-byte v1, p1, v0

    and-int/lit16 v1, v1, 0xff

    rsub-int v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public invert()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    return-object v0
.end method

.method public isCropSupported()Z
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->isCropSupported()Z

    move-result v0

    return v0
.end method

.method public isRotateSupported()Z
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->isRotateSupported()Z

    move-result v0

    return v0
.end method

.method public rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 2

    .line 81
    new-instance v0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method

.method public rotateCounterClockwise45()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 2

    .line 86
    new-instance v0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->rotateCounterClockwise45()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method
