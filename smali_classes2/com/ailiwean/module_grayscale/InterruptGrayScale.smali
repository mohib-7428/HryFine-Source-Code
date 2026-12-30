.class Lcom/ailiwean/module_grayscale/InterruptGrayScale;
.super Ljava/lang/Object;
.source "InterruptGrayScale.java"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# instance fields
.field private stepX:I

.field private stepY:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 15
    iput v0, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    .line 16
    iput v0, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    return-void
.end method

.method private closeOp([BILandroid/graphics/Rect;I)V
    .locals 9

    .line 70
    iget v0, p3, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, p4

    :goto_0
    iget v1, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int/2addr v1, v0

    iget v2, p3, Landroid/graphics/Rect;->bottom:I

    if-ge v1, v2, :cond_8

    .line 71
    iget v1, p3, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, p4

    :goto_1
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v2, v1

    iget v3, p3, Landroid/graphics/Rect;->right:I

    if-ge v2, v3, :cond_7

    const/4 v2, 0x0

    move v4, v0

    move v3, v2

    .line 74
    :goto_2
    iget v5, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int v6, v0, v5

    if-ge v4, v6, :cond_3

    move v5, v1

    .line 75
    :goto_3
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v6, v1

    if-ge v5, v6, :cond_2

    mul-int v6, v4, p2

    add-int/2addr v6, v5

    .line 76
    aget-byte v6, p1, v6

    and-int/lit16 v7, v6, 0xff

    const/16 v8, 0x96

    if-ge v7, v8, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    and-int/lit16 v7, v6, 0xff

    if-le v7, v3, :cond_1

    and-int/lit16 v3, v6, 0xff

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 83
    :cond_3
    iget v4, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    mul-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    if-le v2, v4, :cond_4

    goto :goto_6

    :cond_4
    move v2, v0

    .line 86
    :goto_4
    iget v4, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int/2addr v4, v0

    if-ge v2, v4, :cond_6

    move v4, v1

    .line 87
    :goto_5
    iget v5, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v5, v1

    if-ge v4, v5, :cond_5

    mul-int v5, v2, p2

    add-int/2addr v5, v4

    int-to-byte v6, v3

    .line 88
    aput-byte v6, p1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 71
    :cond_6
    :goto_6
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v1, v2

    goto :goto_1

    .line 70
    :cond_7
    iget v1, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int/2addr v0, v1

    goto :goto_0

    :cond_8
    return-void
.end method

.method private openOp([BILandroid/graphics/Rect;I)V
    .locals 10

    .line 42
    iget v0, p3, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, p4

    :goto_0
    iget v1, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int/2addr v1, v0

    iget v2, p3, Landroid/graphics/Rect;->bottom:I

    if-ge v1, v2, :cond_8

    .line 43
    iget v1, p3, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, p4

    :goto_1
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v2, v1

    iget v3, p3, Landroid/graphics/Rect;->right:I

    if-ge v2, v3, :cond_7

    const/4 v2, 0x0

    const v3, 0x7fffffff

    move v5, v0

    move v4, v3

    move v3, v2

    .line 47
    :goto_2
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int v7, v0, v6

    if-ge v5, v7, :cond_3

    move v6, v1

    .line 48
    :goto_3
    iget v7, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v7, v1

    if-ge v6, v7, :cond_2

    mul-int v7, v5, p2

    add-int/2addr v7, v6

    .line 49
    aget-byte v7, p1, v7

    and-int/lit16 v8, v7, 0xff

    const/16 v9, 0x96

    if-ge v8, v9, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    and-int/lit16 v8, v7, 0xff

    add-int/2addr v3, v8

    and-int/lit16 v8, v7, 0xff

    if-ge v8, v4, :cond_1

    and-int/lit16 v4, v7, 0xff

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    if-nez v2, :cond_4

    goto :goto_6

    .line 59
    :cond_4
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    mul-int/2addr v6, v2

    div-int/2addr v3, v6

    move v2, v0

    .line 60
    :goto_4
    iget v3, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int/2addr v3, v0

    if-ge v2, v3, :cond_6

    move v3, v1

    .line 61
    :goto_5
    iget v5, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v5, v1

    if-ge v3, v5, :cond_5

    mul-int v5, v2, p2

    add-int/2addr v5, v3

    .line 62
    div-int/lit8 v6, v4, 0x5

    mul-int/lit8 v6, v6, 0x4

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 43
    :cond_6
    :goto_6
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepX:I

    add-int/2addr v1, v2

    goto :goto_1

    .line 42
    :cond_7
    iget v1, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->stepY:I

    add-int/2addr v0, v1

    goto :goto_0

    :cond_8
    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 4

    .line 20
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    .line 21
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    :goto_0
    if-ge v2, v0, :cond_0

    .line 23
    invoke-direct {p0, p1, p2, v1, v2}, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->openOp([BILandroid/graphics/Rect;I)V

    .line 24
    invoke-direct {p0, p1, p2, v1, v2}, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->closeOp([BILandroid/graphics/Rect;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 4

    .line 31
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 32
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    mul-double/2addr v0, v2

    double-to-int p3, v0

    add-int/lit8 p3, p3, 0x1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    .line 34
    invoke-direct {p0, p1, p2, p4, v0}, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->openOp([BILandroid/graphics/Rect;I)V

    .line 35
    invoke-direct {p0, p1, p2, p4, v0}, Lcom/ailiwean/module_grayscale/InterruptGrayScale;->closeOp([BILandroid/graphics/Rect;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method
