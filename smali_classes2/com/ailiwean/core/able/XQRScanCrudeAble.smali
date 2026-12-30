.class public Lcom/ailiwean/core/able/XQRScanCrudeAble;
.super Lcom/ailiwean/core/able/PixsValuesAble;
.source "XQRScanCrudeAble.java"


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/ailiwean/core/able/PixsValuesAble;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method protected covertResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/Result;
    .locals 3

    .line 34
    new-instance v0, Lcom/ailiwean/core/Result;

    invoke-direct {v0}, Lcom/ailiwean/core/Result;-><init>()V

    .line 35
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/Result;->setText(Ljava/lang/String;)Lcom/ailiwean/core/Result;

    .line 36
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v1

    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->rotatePoint([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;

    move-result-object v1

    .line 37
    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->calCenterPointF([Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ailiwean/core/Result;->setQrPointF(Landroid/graphics/PointF;)Lcom/ailiwean/core/Result;

    .line 38
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/ailiwean/core/helper/ScanHelper;->calQrLenghtShow([Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/ailiwean/core/Result;->setQrLeng(I)Lcom/ailiwean/core/Result;

    .line 39
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setFormat(Lcom/ailiwean/core/zxing/core/BarcodeFormat;)Lcom/ailiwean/core/Result;

    .line 40
    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->calQrRotate([Landroid/graphics/PointF;)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setQrRotate(F)Lcom/ailiwean/core/Result;

    return-object v0
.end method

.method protected needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    .line 27
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHybridBinaryCurde()Lcom/ailiwean/core/zxing/core/Binarizer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/able/XQRScanCrudeAble;->toLaunchParse(Lcom/ailiwean/core/zxing/core/Binarizer;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 28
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

    .line 29
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/able/XQRScanCrudeAble;->covertResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/Result;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ailiwean/core/able/XQRScanCrudeAble;->sendMessage(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method
