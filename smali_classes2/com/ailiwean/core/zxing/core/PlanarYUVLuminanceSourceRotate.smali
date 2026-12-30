.class public final Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;
.super Lcom/ailiwean/core/zxing/core/LuminanceSource;
.source "PlanarYUVLuminanceSourceRotate.java"


# instance fields
.field private matrix:[B


# direct methods
.method public constructor <init>([BII)V
    .locals 0

    .line 37
    invoke-direct {p0, p3, p2}, Lcom/ailiwean/core/zxing/core/LuminanceSource;-><init>(II)V

    .line 38
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;->matrix:[B

    return-void
.end method


# virtual methods
.method public getMatrix()[B
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRow(I[B)[B
    .locals 3

    if-ltz p1, :cond_3

    .line 43
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;->getHeight()I

    move-result v0

    if-ge p1, v0, :cond_3

    .line 46
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;->getWidth()I

    move-result v0

    if-eqz p2, :cond_0

    .line 47
    array-length v1, p2

    if-ge v1, v0, :cond_1

    .line 48
    :cond_0
    new-array p2, v0, [B

    :cond_1
    const/4 v0, 0x0

    .line 50
    :goto_0
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;->getWidth()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 51
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;->matrix:[B

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;->getHeight()I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, p1

    aget-byte v1, v1, v2

    aput-byte v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object p2

    .line 44
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Requested row is outside the image: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public isCropSupported()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
