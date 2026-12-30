.class public Lcom/ailiwean/core/Result;
.super Ljava/lang/Object;
.source "Result.java"


# instance fields
.field format:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

.field isRotate:Z

.field qrLeng:I

.field qrPointF:Landroid/graphics/PointF;

.field qrRotate:F

.field text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/ailiwean/core/zxing/core/BarcodeFormat;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/ailiwean/core/Result;->format:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    return-object v0
.end method

.method public getQrLeng()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/ailiwean/core/Result;->qrLeng:I

    return v0
.end method

.method public getQrPointF()Landroid/graphics/PointF;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/ailiwean/core/Result;->qrPointF:Landroid/graphics/PointF;

    return-object v0
.end method

.method public getQrRotate()F
    .locals 1

    .line 73
    iget v0, p0, Lcom/ailiwean/core/Result;->qrRotate:F

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/ailiwean/core/Result;->text:Ljava/lang/String;

    return-object v0
.end method

.method public isRotate()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/ailiwean/core/Result;->isRotate:Z

    return v0
.end method

.method public setFormat(Lcom/ailiwean/core/zxing/core/BarcodeFormat;)Lcom/ailiwean/core/Result;
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/ailiwean/core/Result;->format:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    return-object p0
.end method

.method public setQrLeng(I)Lcom/ailiwean/core/Result;
    .locals 0

    .line 68
    iput p1, p0, Lcom/ailiwean/core/Result;->qrLeng:I

    return-object p0
.end method

.method public setQrPointF(Landroid/graphics/PointF;)Lcom/ailiwean/core/Result;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/ailiwean/core/Result;->qrPointF:Landroid/graphics/PointF;

    return-object p0
.end method

.method public setQrRotate(F)Lcom/ailiwean/core/Result;
    .locals 0

    .line 77
    iput p1, p0, Lcom/ailiwean/core/Result;->qrRotate:F

    return-object p0
.end method

.method public setRotate(Z)Lcom/ailiwean/core/Result;
    .locals 0

    .line 59
    iput-boolean p1, p0, Lcom/ailiwean/core/Result;->isRotate:Z

    return-object p0
.end method

.method public setText(Ljava/lang/String;)Lcom/ailiwean/core/Result;
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/ailiwean/core/Result;->text:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/ailiwean/core/Result;->text:Ljava/lang/String;

    return-object v0
.end method
