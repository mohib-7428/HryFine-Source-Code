.class Lcom/ailiwean/module_grayscale/TranslationScale;
.super Ljava/lang/Object;
.source "TranslationScale.java"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# instance fields
.field maxOffsetXRange:I

.field maxOffsetYRange:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/ailiwean/module_grayscale/TranslationScale;->maxOffsetXRange:I

    .line 19
    iput p2, p0, Lcom/ailiwean/module_grayscale/TranslationScale;->maxOffsetYRange:I

    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 0

    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 8

    .line 87
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 90
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double p3, v0, v2

    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    const/4 v2, 0x0

    if-lez p3, :cond_0

    .line 91
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v3

    mul-double/2addr v3, v0

    iget p3, p0, Lcom/ailiwean/module_grayscale/TranslationScale;->maxOffsetXRange:I

    int-to-double v0, p3

    mul-double/2addr v3, v0

    int-to-double v0, p3

    add-double/2addr v3, v0

    double-to-int p3, v3

    move v7, v2

    move v2, p3

    move p3, v7

    goto :goto_0

    .line 95
    :cond_0
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v3

    mul-double/2addr v3, v0

    iget p3, p0, Lcom/ailiwean/module_grayscale/TranslationScale;->maxOffsetYRange:I

    int-to-double v0, p3

    mul-double/2addr v3, v0

    int-to-double v0, p3

    add-double/2addr v3, v0

    double-to-int p3, v3

    .line 98
    :goto_0
    iget v0, p4, Landroid/graphics/Rect;->top:I

    :goto_1
    iget v1, p4, Landroid/graphics/Rect;->bottom:I

    if-ge v0, v1, :cond_e

    .line 99
    iget v1, p4, Landroid/graphics/Rect;->left:I

    :goto_2
    iget v3, p4, Landroid/graphics/Rect;->right:I

    if-ge v1, v3, :cond_d

    const/4 v3, -0x1

    if-ltz v2, :cond_3

    if-ltz p3, :cond_3

    .line 107
    iget v4, p4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v0

    iget v5, p4, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v5

    sub-int/2addr v4, p3

    mul-int/2addr v4, p2

    iget v5, p4, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v5

    iget v5, p4, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v1

    sub-int/2addr v4, v2

    .line 108
    iget v5, p4, Landroid/graphics/Rect;->bottom:I

    iget v6, p4, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v0

    mul-int/2addr v5, p2

    iget v6, p4, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v6

    iget v6, p4, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v1

    .line 110
    iget v6, p4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v6, v0

    if-lt v6, p3, :cond_2

    iget v6, p4, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v1

    if-ge v6, v2, :cond_1

    goto :goto_3

    .line 113
    :cond_1
    aget-byte v4, p1, v4

    aput-byte v4, p1, v5

    goto :goto_4

    .line 111
    :cond_2
    :goto_3
    aput-byte v3, p1, v5

    :cond_3
    :goto_4
    if-ltz v2, :cond_6

    if-gtz p3, :cond_6

    sub-int v4, v0, p3

    mul-int/2addr v4, p2

    .line 119
    iget v5, p4, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v5

    iget v5, p4, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v1

    sub-int/2addr v4, v2

    mul-int v5, v0, p2

    .line 120
    iget v6, p4, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v6

    iget v6, p4, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v1

    .line 122
    iget v6, p4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, p3

    if-gt v0, v6, :cond_5

    iget v6, p4, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v1

    if-ge v6, v2, :cond_4

    goto :goto_5

    .line 124
    :cond_4
    aget-byte v4, p1, v4

    aput-byte v4, p1, v5

    goto :goto_6

    .line 123
    :cond_5
    :goto_5
    aput-byte v3, p1, v5

    :cond_6
    :goto_6
    if-gtz v2, :cond_9

    if-ltz p3, :cond_9

    .line 131
    iget v4, p4, Landroid/graphics/Rect;->bottom:I

    iget v5, p4, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v0

    sub-int/2addr v4, p3

    mul-int/2addr v4, p2

    add-int/2addr v4, v1

    sub-int/2addr v4, v2

    .line 132
    iget v5, p4, Landroid/graphics/Rect;->bottom:I

    iget v6, p4, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v0

    mul-int/2addr v5, p2

    add-int/2addr v5, v1

    .line 134
    iget v6, p4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v6, v0

    if-lt v6, p3, :cond_8

    iget v6, p4, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, v2

    if-le v1, v6, :cond_7

    goto :goto_7

    .line 136
    :cond_7
    aget-byte v4, p1, v4

    aput-byte v4, p1, v5

    goto :goto_8

    .line 135
    :cond_8
    :goto_7
    aput-byte v3, p1, v5

    :cond_9
    :goto_8
    if-gtz v2, :cond_c

    if-gtz p3, :cond_c

    sub-int v4, v0, p3

    mul-int/2addr v4, p2

    add-int/2addr v4, v1

    sub-int/2addr v4, v2

    mul-int v5, v0, p2

    add-int/2addr v5, v1

    .line 146
    iget v6, p4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, p3

    if-gt v0, v6, :cond_b

    iget v6, p4, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, v2

    if-le v1, v6, :cond_a

    goto :goto_9

    .line 148
    :cond_a
    aget-byte v3, p1, v4

    aput-byte v3, p1, v5

    goto :goto_a

    .line 147
    :cond_b
    :goto_9
    aput-byte v3, p1, v5

    :cond_c
    :goto_a
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_e
    return-object p1
.end method
