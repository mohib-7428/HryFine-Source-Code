.class public final Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;
.super Lcom/ailiwean/core/zxing/core/LuminanceSource;
.source "PlanarYUVLuminanceSource.java"


# instance fields
.field private dataHeight:I

.field private dataWidth:I

.field hybridBinary:Lcom/ailiwean/core/zxing/core/Binarizer;

.field hybridBinaryCurde:Lcom/ailiwean/core/zxing/core/Binarizer;

.field private left:I

.field private matrix:[B

.field private top:I


# direct methods
.method public constructor <init>([BII)V
    .locals 0

    .line 68
    invoke-direct {p0, p2, p3}, Lcom/ailiwean/core/zxing/core/LuminanceSource;-><init>(II)V

    .line 69
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->matrix:[B

    return-void
.end method

.method public constructor <init>([BIIIIII)V
    .locals 0

    .line 47
    invoke-direct {p0, p6, p7}, Lcom/ailiwean/core/zxing/core/LuminanceSource;-><init>(II)V

    add-int/2addr p6, p4

    if-gt p6, p2, :cond_1

    add-int/2addr p7, p5

    if-le p7, p3, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    iput p2, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataWidth:I

    .line 57
    iput p3, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataHeight:I

    .line 58
    iput p4, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->left:I

    .line 59
    iput p5, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->top:I

    .line 60
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getGlobeMatrix([B)[B

    move-result-object p1

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->matrix:[B

    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 50
    iput p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataHeight:I

    .line 51
    iput p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataWidth:I

    .line 52
    iput p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->left:I

    .line 53
    iput p1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->top:I

    return-void
.end method


# virtual methods
.method public copyAll()Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;
    .locals 4

    .line 152
    new-instance v0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->matrix:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHeight()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;-><init>([BII)V

    return-object v0
.end method

.method public crop(IIII)Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 0

    return-object p0
.end method

.method public getGlobeMatrix([B)[B
    .locals 7

    .line 87
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getWidth()I

    move-result v0

    .line 88
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHeight()I

    move-result v1

    .line 92
    iget v2, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataWidth:I

    if-ne v0, v2, :cond_0

    iget v3, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataHeight:I

    if-ne v1, v3, :cond_0

    return-object p1

    :cond_0
    mul-int v3, v0, v1

    .line 97
    new-array v4, v3, [B

    .line 98
    iget v5, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->top:I

    mul-int/2addr v5, v2

    iget v6, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->left:I

    add-int/2addr v5, v6

    const/4 v6, 0x0

    if-ne v0, v2, :cond_1

    .line 102
    invoke-static {p1, v5, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v4

    :cond_1
    :goto_0
    if-ge v6, v1, :cond_2

    mul-int v2, v6, v0

    .line 109
    invoke-static {p1, v5, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 110
    iget v2, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->dataWidth:I

    add-int/2addr v5, v2

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    return-object v4
.end method

.method public getHybridBinary()Lcom/ailiwean/core/zxing/core/Binarizer;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->hybridBinary:Lcom/ailiwean/core/zxing/core/Binarizer;

    if-nez v0, :cond_0

    .line 135
    new-instance v0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizer;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizer;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->hybridBinary:Lcom/ailiwean/core/zxing/core/Binarizer;

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->hybridBinary:Lcom/ailiwean/core/zxing/core/Binarizer;

    return-object v0
.end method

.method public getHybridBinaryCurde()Lcom/ailiwean/core/zxing/core/Binarizer;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->hybridBinaryCurde:Lcom/ailiwean/core/zxing/core/Binarizer;

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizerCrude;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->hybridBinaryCurde:Lcom/ailiwean/core/zxing/core/Binarizer;

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->hybridBinaryCurde:Lcom/ailiwean/core/zxing/core/Binarizer;

    return-object v0
.end method

.method public getMatrix()[B
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->matrix:[B

    return-object v0
.end method

.method public getRow(I[B)[B
    .locals 3

    if-ltz p1, :cond_2

    .line 74
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHeight()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 77
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getWidth()I

    move-result v0

    if-eqz p2, :cond_0

    .line 78
    array-length v1, p2

    if-ge v1, v0, :cond_1

    .line 79
    :cond_0
    new-array p2, v0, [B

    :cond_1
    mul-int/2addr p1, v0

    .line 82
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->matrix:[B

    const/4 v2, 0x0

    invoke-static {v1, p1, p2, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2

    .line 75
    :cond_2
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

.method public onlyCopyWarpRotate()Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;
    .locals 4

    .line 160
    new-instance v0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->matrix:[B

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHeight()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;-><init>([BII)V

    return-object v0
.end method
