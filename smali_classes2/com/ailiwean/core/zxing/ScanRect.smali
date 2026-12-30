.class public Lcom/ailiwean/core/zxing/ScanRect;
.super Ljava/lang/Object;
.source "ScanRect.java"


# instance fields
.field private dataX:I

.field private dataY:I

.field private extraX:I

.field private extraY:I

.field private preX:I

.field private preY:I

.field private r:Landroid/graphics/RectF;

.field private scanR:Landroid/graphics/Rect;

.field private scanRR:Landroid/graphics/Rect;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->r:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanR:Landroid/graphics/Rect;

    .line 54
    iput-object v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanRR:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public getDataX()I
    .locals 1

    .line 100
    iget v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->dataX:I

    return v0
.end method

.method public getDataY()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->dataY:I

    return v0
.end method

.method public getExtraX()I
    .locals 1

    .line 140
    iget v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->extraX:I

    return v0
.end method

.method public getExtraY()I
    .locals 1

    .line 149
    iget v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->extraY:I

    return v0
.end method

.method public getPreX()I
    .locals 1

    .line 122
    iget v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->preX:I

    return v0
.end method

.method public getPreY()I
    .locals 1

    .line 131
    iget v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->preY:I

    return v0
.end method

.method public getRect()Landroid/graphics/RectF;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->r:Landroid/graphics/RectF;

    return-object v0
.end method

.method public getScanR()Landroid/graphics/Rect;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanR:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getScanRR()Landroid/graphics/Rect;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanRR:Landroid/graphics/Rect;

    return-object v0
.end method

.method public setData(II)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->dataX:I

    .line 96
    iput p2, p0, Lcom/ailiwean/core/zxing/ScanRect;->dataY:I

    return-void
.end method

.method public setDataX(I)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 104
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->dataX:I

    return-object p0
.end method

.method public setDataY(I)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 113
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->dataY:I

    return-object p0
.end method

.method public setExtraX(I)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 144
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->extraX:I

    return-object p0
.end method

.method public setExtraY(I)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 153
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->extraY:I

    return-object p0
.end method

.method public setPreX(I)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 126
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->preX:I

    return-object p0
.end method

.method public setPreY(I)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 135
    iput p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->preY:I

    return-object p0
.end method

.method public setRect(Landroid/graphics/RectF;)V
    .locals 1

    .line 60
    invoke-static {}, Lcom/ailiwean/core/Config;->is90()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 61
    invoke-static {p1}, Lcom/ailiwean/core/helper/ScanHelper;->adapter90(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 64
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/Config;->is270()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 65
    invoke-static {p1}, Lcom/ailiwean/core/helper/ScanHelper;->adapter270(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 68
    :cond_1
    iput-object p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->r:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 70
    iput-object p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanR:Landroid/graphics/Rect;

    .line 71
    iput-object p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanRR:Landroid/graphics/Rect;

    return-void
.end method

.method public setScanR(Landroid/graphics/Rect;)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanR:Landroid/graphics/Rect;

    return-object p0
.end method

.method public setScanRR(Landroid/graphics/Rect;)Lcom/ailiwean/core/zxing/ScanRect;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/ailiwean/core/zxing/ScanRect;->scanRR:Landroid/graphics/Rect;

    return-object p0
.end method
