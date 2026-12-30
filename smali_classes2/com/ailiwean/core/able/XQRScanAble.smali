.class public Lcom/ailiwean/core/able/XQRScanAble;
.super Lcom/ailiwean/core/able/PixsValuesAble;
.source "XQRScanAble.java"


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/ailiwean/core/able/PixsValuesAble;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method protected covertResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/Result;
    .locals 3

    .line 38
    new-instance v0, Lcom/ailiwean/core/Result;

    invoke-direct {v0}, Lcom/ailiwean/core/Result;-><init>()V

    .line 39
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/Result;->setText(Ljava/lang/String;)Lcom/ailiwean/core/Result;

    .line 40
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v1

    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->rotatePoint([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;

    move-result-object v1

    .line 41
    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->calCenterPointF([Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ailiwean/core/Result;->setQrPointF(Landroid/graphics/PointF;)Lcom/ailiwean/core/Result;

    .line 42
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/ailiwean/core/helper/ScanHelper;->calQrLenghtShow([Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/ailiwean/core/Result;->setQrLeng(I)Lcom/ailiwean/core/Result;

    .line 43
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getBarcodeFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setFormat(Lcom/ailiwean/core/zxing/core/BarcodeFormat;)Lcom/ailiwean/core/Result;

    .line 44
    invoke-static {v1}, Lcom/ailiwean/core/helper/ScanHelper;->calQrRotate([Landroid/graphics/PointF;)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/Result;->setQrRotate(F)Lcom/ailiwean/core/Result;

    return-object v0
.end method

.method protected needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    .line 29
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHybridBinary()Lcom/ailiwean/core/zxing/core/Binarizer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/able/XQRScanAble;->toLaunchParse(Lcom/ailiwean/core/zxing/core/Binarizer;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 30
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string p2, ""

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 32
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object p2

    invoke-static {p2}, Lcom/ailiwean/core/helper/ScanHelper;->rotatePoint([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;

    move-result-object p2

    const/4 p3, 0x3

    .line 31
    invoke-virtual {p0, p3, p2}, Lcom/ailiwean/core/able/XQRScanAble;->sendMessage(ILjava/lang/Object;)V

    const/4 p2, 0x0

    .line 33
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/able/XQRScanAble;->covertResult(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/Result;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ailiwean/core/able/XQRScanAble;->sendMessage(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method
