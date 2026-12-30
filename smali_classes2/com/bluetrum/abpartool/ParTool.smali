.class public Lcom/bluetrum/abpartool/ParTool;
.super Ljava/lang/Object;
.source "ParTool.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-string v0, "abpartool"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bitmapToPar(Landroid/graphics/Bitmap;ZZZ)[B
    .locals 6

    .line 48
    invoke-static {p0}, Lcom/bluetrum/abpartool/utils/ImageUtils;->getRawImageData(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    .line 49
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 50
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    move v3, p1

    move v4, p2

    move v5, p3

    .line 51
    invoke-static/range {v0 .. v5}, Lcom/bluetrum/abpartool/ParTool;->rawToPar([BIIZZZ)[B

    move-result-object p0

    return-object p0
.end method

.method public static imageDataToPar([BZZZ)[B
    .locals 2

    const/4 v0, 0x0

    .line 67
    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 69
    invoke-static {p0, p1, p2, p3}, Lcom/bluetrum/abpartool/ParTool;->bitmapToPar(Landroid/graphics/Bitmap;ZZZ)[B

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static native rawToPar([BIIZZZ)[B
.end method
