.class public final Lcom/ailiwean/core/zxing/core/BinaryBitmap;
.super Ljava/lang/Object;
.source "BinaryBitmap.java"


# instance fields
.field private final binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

.field private matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 37
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    return-void

    .line 35
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Binarizer must be non-null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->crop(IIII)Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object p1

    .line 113
    new-instance p2, Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    iget-object p3, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {p3, p1}, Lcom/ailiwean/core/zxing/core/Binarizer;->createBinarizer(Lcom/ailiwean/core/zxing/core/LuminanceSource;)Lcom/ailiwean/core/zxing/core/Binarizer;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;-><init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V

    return-object p2
.end method

.method public getBinarizer()Lcom/ailiwean/core/zxing/core/Binarizer;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    return-object v0
.end method

.method public getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    if-nez v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v0

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v0
.end method

.method public getBlackRow(ILcom/ailiwean/core/zxing/core/common/BitArray;)Lcom/ailiwean/core/zxing/core/common/BitArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/Binarizer;->getBlackRow(ILcom/ailiwean/core/zxing/core/common/BitArray;)Lcom/ailiwean/core/zxing/core/common/BitArray;

    move-result-object p1

    return-object p1
.end method

.method public getHeight()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getHeight()I

    move-result v0

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getWidth()I

    move-result v0

    return v0
.end method

.method public isCropSupported()Z
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->isCropSupported()Z

    move-result v0

    return v0
.end method

.method public isRotateSupported()Z
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->isRotateSupported()Z

    move-result v0

    return v0
.end method

.method public rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/BinaryBitmap;
    .locals 3

    .line 130
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    .line 131
    new-instance v1, Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v2, v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->createBinarizer(Lcom/ailiwean/core/zxing/core/LuminanceSource;)Lcom/ailiwean/core/zxing/core/Binarizer;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;-><init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V

    return-object v1
.end method

.method public rotateCounterClockwise45()Lcom/ailiwean/core/zxing/core/BinaryBitmap;
    .locals 3

    .line 141
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->rotateCounterClockwise45()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v0

    .line 142
    new-instance v1, Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->binarizer:Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-virtual {v2, v0}, Lcom/ailiwean/core/zxing/core/Binarizer;->createBinarizer(Lcom/ailiwean/core/zxing/core/LuminanceSource;)Lcom/ailiwean/core/zxing/core/Binarizer;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;-><init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 148
    :try_start_0
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/common/BitMatrix;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 150
    :catch_0
    const-string v0, ""

    return-object v0
.end method
