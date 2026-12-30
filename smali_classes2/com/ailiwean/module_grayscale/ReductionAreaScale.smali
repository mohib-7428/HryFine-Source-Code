.class Lcom/ailiwean/module_grayscale/ReductionAreaScale;
.super Ljava/lang/Object;
.source "ReductionAreaScale.java"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# instance fields
.field grayScaleDispatch:Lcom/ailiwean/module_grayscale/GrayScaleDispatch;


# direct methods
.method constructor <init>(Lcom/ailiwean/module_grayscale/GrayScaleDispatch;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/ailiwean/module_grayscale/ReductionAreaScale;->grayScaleDispatch:Lcom/ailiwean/module_grayscale/GrayScaleDispatch;

    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 0

    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 11

    .line 29
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 30
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [B

    .line 32
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr v1, v3

    .line 36
    iget v3, p4, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    iget v7, p4, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    cmpg-float v7, v3, v7

    if-gez v7, :cond_1

    add-int/lit8 v6, v6, 0x1

    .line 38
    iget v7, p4, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    :goto_1
    iget v8, p4, Landroid/graphics/Rect;->right:I

    int-to-float v8, v8

    cmpg-float v8, v7, v8

    if-gez v8, :cond_0

    float-to-int v8, v3

    mul-int/2addr v8, p2

    float-to-int v9, v7

    add-int/2addr v8, v9

    .line 40
    aget-byte v8, p1, v8

    aput-byte v8, v0, v5

    add-int/lit8 v5, v5, 0x1

    float-to-double v7, v7

    add-double/2addr v7, v1

    double-to-float v7, v7

    goto :goto_1

    :cond_0
    float-to-double v7, v3

    add-double/2addr v7, v1

    double-to-float v3, v7

    goto :goto_0

    .line 44
    :cond_1
    div-int/2addr v5, v6

    .line 46
    iget v1, p4, Landroid/graphics/Rect;->top:I

    :goto_2
    iget v2, p4, Landroid/graphics/Rect;->bottom:I

    if-ge v1, v2, :cond_4

    .line 47
    iget v2, p4, Landroid/graphics/Rect;->left:I

    :goto_3
    iget v3, p4, Landroid/graphics/Rect;->right:I

    if-ge v2, v3, :cond_3

    mul-int v3, v1, p2

    add-int/2addr v3, v2

    .line 50
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v7

    sub-int/2addr v7, v5

    div-int/lit8 v7, v7, 0x2

    iget v8, p4, Landroid/graphics/Rect;->left:I

    add-int/2addr v7, v8

    add-int v8, v7, v5

    .line 52
    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v9

    sub-int/2addr v9, v6

    div-int/lit8 v9, v9, 0x2

    iget v10, p4, Landroid/graphics/Rect;->top:I

    add-int/2addr v9, v10

    add-int v10, v9, v6

    if-lt v1, v9, :cond_2

    if-ge v1, v10, :cond_2

    if-lt v2, v7, :cond_2

    if-ge v2, v8, :cond_2

    add-int/lit8 v7, v4, 0x1

    .line 56
    aget-byte v4, v0, v4

    aput-byte v4, p1, v3

    move v4, v7

    goto :goto_4

    :cond_2
    const/4 v7, -0x1

    .line 57
    aput-byte v7, p1, v3

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 61
    :cond_4
    iget-object v0, p0, Lcom/ailiwean/module_grayscale/ReductionAreaScale;->grayScaleDispatch:Lcom/ailiwean/module_grayscale/GrayScaleDispatch;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->dispatch([BIILandroid/graphics/Rect;)[B

    move-result-object p1

    return-object p1
.end method
