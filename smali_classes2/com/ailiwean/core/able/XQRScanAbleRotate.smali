.class public Lcom/ailiwean/core/able/XQRScanAbleRotate;
.super Lcom/ailiwean/core/able/PixsValuesAble;
.source "XQRScanAbleRotate.java"


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/ailiwean/core/able/PixsValuesAble;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method private rotateByte([BII)[B
    .locals 7

    .line 35
    array-length v0, p1

    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_3

    move v3, v1

    :goto_1
    if-ge v3, p2, :cond_2

    mul-int v4, v3, p3

    add-int/2addr v4, p3

    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, -0x1

    .line 39
    array-length v5, p1

    if-ge v4, v5, :cond_1

    mul-int v5, v2, p2

    add-int/2addr v5, v3

    array-length v6, p1

    if-lt v5, v6, :cond_0

    goto :goto_2

    .line 42
    :cond_0
    aget-byte v5, p1, v5

    aput-byte v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    const/4 p1, 0x0

    return-object p1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method


# virtual methods
.method protected covertResultRotate(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/Result;
    .locals 3

    .line 49
    new-instance v0, Lcom/ailiwean/core/Result;

    invoke-direct {v0}, Lcom/ailiwean/core/Result;-><init>()V

    .line 50
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/Result;->setText(Ljava/lang/String;)Lcom/ailiwean/core/Result;

    .line 51
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v1

    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->rotatePointR([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;

    move-result-object v1

    .line 52
    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->calCenterPointF([Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ailiwean/core/Result;->setQrPointF(Landroid/graphics/PointF;)Lcom/ailiwean/core/Result;

    .line 53
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/ailiwean/core/helper/ScanHelper;->calQrLenghtShow([Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/ailiwean/core/Result;->setQrLeng(I)Lcom/ailiwean/core/Result;

    .line 54
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setFormat(Lcom/ailiwean/core/zxing/core/BarcodeFormat;)Lcom/ailiwean/core/Result;

    .line 55
    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->calQrRotate([Landroid/graphics/PointF;)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setQrRotate(F)Lcom/ailiwean/core/Result;

    const/4 p1, 0x1

    .line 56
    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setRotate(Z)Lcom/ailiwean/core/Result;

    return-object v0
.end method

.method protected needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    .line 28
    new-instance p2, Lcom/ailiwean/core/zxing/core/common/HybridBinarizer;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->onlyCopyWarpRotate()Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSourceRotate;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizer;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    invoke-virtual {p0, p2}, Lcom/ailiwean/core/able/XQRScanAbleRotate;->toLaunchParse(Lcom/ailiwean/core/zxing/core/Binarizer;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 29
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string p2, ""

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 30
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/able/XQRScanAbleRotate;->covertResultRotate(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/Result;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ailiwean/core/able/XQRScanAbleRotate;->sendMessage(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method
