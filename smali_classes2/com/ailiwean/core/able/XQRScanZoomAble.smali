.class public Lcom/ailiwean/core/able/XQRScanZoomAble;
.super Lcom/ailiwean/core/able/XQRScanAble;
.source "XQRScanZoomAble.java"


# instance fields
.field lastLenght:I

.field zoomTime:J


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 2

    .line 25
    invoke-direct {p0, p1}, Lcom/ailiwean/core/able/XQRScanAble;-><init>(Landroid/os/Handler;)V

    const-wide/16 v0, 0x0

    .line 20
    iput-wide v0, p0, Lcom/ailiwean/core/able/XQRScanZoomAble;->zoomTime:J

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/ailiwean/core/able/XQRScanZoomAble;->lastLenght:I

    return-void
.end method


# virtual methods
.method protected needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V
    .locals 5

    .line 30
    invoke-super {p0, p1, p2, p3}, Lcom/ailiwean/core/able/XQRScanAble;->needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V

    if-nez p3, :cond_0

    return-void

    .line 34
    :cond_0
    invoke-virtual {p3}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    return-void

    .line 37
    :cond_1
    invoke-virtual {p3}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 38
    array-length p2, p1

    const/4 p3, 0x3

    if-ge p2, p3, :cond_2

    goto :goto_1

    .line 41
    :cond_2
    invoke-static {p1}, Lcom/ailiwean/core/helper/ScanHelper;->getQrLenght([Lcom/ailiwean/core/zxing/core/ResultPoint;)I

    move-result p2

    .line 43
    invoke-static {p1}, Lcom/ailiwean/core/helper/ScanHelper;->rotatePoint([Lcom/ailiwean/core/zxing/core/ResultPoint;)[Landroid/graphics/PointF;

    move-result-object p1

    .line 42
    invoke-virtual {p0, p3, p1}, Lcom/ailiwean/core/able/XQRScanZoomAble;->sendMessage(ILjava/lang/Object;)V

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ailiwean/core/able/XQRScanZoomAble;->zoomTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long p1, v0, v2

    if-gez p1, :cond_3

    return-void

    :cond_3
    int-to-float p1, p2

    .line 48
    iget v0, p0, Lcom/ailiwean/core/able/XQRScanZoomAble;->lastLenght:I

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    cmpg-float p1, p1, v0

    const/4 v0, 0x2

    if-gez p1, :cond_4

    const/4 p1, 0x0

    .line 49
    sput p1, Lcom/ailiwean/core/Config;->currentZoom:F

    goto :goto_0

    .line 50
    :cond_4
    sget-object p1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/ScanRect;->getPreX()I

    move-result p1

    div-int/2addr p1, p3

    mul-int/2addr p1, v0

    if-ge p2, p1, :cond_5

    .line 51
    sget p1, Lcom/ailiwean/core/Config;->currentZoom:F

    float-to-double v1, p1

    const-wide v3, 0x3fb1eb851eb851ecL    # 0.07

    add-double/2addr v1, v3

    double-to-float p1, v1

    sput p1, Lcom/ailiwean/core/Config;->currentZoom:F

    .line 53
    :cond_5
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ailiwean/core/able/XQRScanZoomAble;->zoomTime:J

    .line 54
    iput p2, p0, Lcom/ailiwean/core/able/XQRScanZoomAble;->lastLenght:I

    .line 55
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget p2, Lcom/ailiwean/core/Config;->currentZoom:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/ailiwean/core/able/XQRScanZoomAble;->sendMessage(ILjava/lang/Object;)V

    :cond_6
    :goto_1
    return-void
.end method
