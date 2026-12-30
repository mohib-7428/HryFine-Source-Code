.class public Lcom/ailiwean/core/zxing/BitmapLuminanceSource;
.super Lcom/ailiwean/core/zxing/core/LuminanceSource;
.source "BitmapLuminanceSource.java"


# instance fields
.field source:Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 9

    .line 17
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;-><init>(II)V

    .line 18
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    .line 19
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 20
    new-instance v1, Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-direct {v1, v2, p1, v0}, Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;-><init>(II[I)V

    iput-object v1, p0, Lcom/ailiwean/core/zxing/BitmapLuminanceSource;->source:Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;

    return-void
.end method


# virtual methods
.method public getMatrix()[B
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/ailiwean/core/zxing/BitmapLuminanceSource;->source:Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;->getMatrix()[B

    move-result-object v0

    return-object v0
.end method

.method public getRow(I[B)[B
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/ailiwean/core/zxing/BitmapLuminanceSource;->source:Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/RGBLuminanceSource;->getRow(I[B)[B

    move-result-object p1

    return-object p1
.end method
