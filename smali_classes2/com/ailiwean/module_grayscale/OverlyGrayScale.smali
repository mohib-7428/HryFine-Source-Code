.class Lcom/ailiwean/module_grayscale/OverlyGrayScale;
.super Ljava/lang/Object;
.source "OverlyGrayScale.java"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# instance fields
.field translationScale:Lcom/ailiwean/module_grayscale/TranslationScale;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lcom/ailiwean/module_grayscale/TranslationScale;

    const/16 v1, 0xa

    invoke-direct {v0, v1, v1}, Lcom/ailiwean/module_grayscale/TranslationScale;-><init>(II)V

    iput-object v0, p0, Lcom/ailiwean/module_grayscale/OverlyGrayScale;->translationScale:Lcom/ailiwean/module_grayscale/TranslationScale;

    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 0

    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 9

    .line 27
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 28
    iget-object v1, p0, Lcom/ailiwean/module_grayscale/OverlyGrayScale;->translationScale:Lcom/ailiwean/module_grayscale/TranslationScale;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/ailiwean/module_grayscale/TranslationScale;->dispatch([BIILandroid/graphics/Rect;)[B

    move-result-object p1

    .line 33
    iget p3, p4, Landroid/graphics/Rect;->top:I

    :goto_0
    iget v1, p4, Landroid/graphics/Rect;->bottom:I

    if-ge p3, v1, :cond_6

    .line 34
    iget v1, p4, Landroid/graphics/Rect;->left:I

    :goto_1
    iget v2, p4, Landroid/graphics/Rect;->right:I

    if-ge v1, v2, :cond_5

    const/4 v2, 0x0

    const v3, 0x7fffffff

    move v5, p3

    move v4, v3

    move v3, v2

    :goto_2
    add-int/lit8 v6, p3, 0x2

    if-ge v5, v6, :cond_2

    move v6, v1

    :goto_3
    add-int/lit8 v7, v1, 0x2

    if-ge v6, v7, :cond_1

    mul-int v7, v5, p2

    add-int/2addr v7, v6

    .line 40
    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v2, v8

    .line 41
    aget-byte v7, p1, v7

    and-int/lit16 v8, v7, 0xff

    add-int/2addr v3, v8

    and-int/lit16 v8, v7, 0xff

    if-ge v8, v4, :cond_0

    and-int/lit16 v4, v7, 0xff

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_2
    if-gt v2, v3, :cond_3

    goto :goto_5

    :cond_3
    move v2, p3

    :goto_4
    if-ge v2, v6, :cond_4

    mul-int v3, v2, p2

    add-int/2addr v3, v1

    add-int/lit8 v4, v1, 0x2

    sub-int/2addr v4, v1

    .line 51
    invoke-static {p1, v3, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_4
    :goto_5
    add-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_5
    add-int/lit8 p3, p3, 0x2

    goto :goto_0

    :cond_6
    return-object v0
.end method
