.class Lcom/ailiwean/module_grayscale/InterruptGrayScale_;
.super Ljava/lang/Object;
.source "InterruptGrayScale_.java"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# static fields
.field private static final BLOCK_SIZE:I = 0x4

.field private static final BLOCK_SIZE_MASK:I = 0x3

.field private static final BLOCK_SIZE_POWER:I = 0x2

.field private static final MINIMUM_DIMENSION:I = 0x14

.field private static final MIN_DYNAMIC_RANGE:I = 0x18


# instance fields
.field private stepX:I

.field private stepY:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    .line 18
    iput v0, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    .line 19
    iput v0, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    return-void
.end method

.method private calculateBlackPoints([BIIII)[[I
    .locals 18

    move/from16 v0, p2

    move/from16 v1, p3

    const/4 v2, 0x4

    add-int/lit8 v3, p5, -0x4

    add-int/lit8 v4, p4, -0x4

    const/4 v5, 0x2

    .line 226
    new-array v6, v5, [I

    const/4 v7, 0x1

    aput v0, v6, v7

    const/4 v8, 0x0

    aput v1, v6, v8

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    move v9, v8

    :goto_0
    if-ge v9, v1, :cond_b

    shl-int/lit8 v10, v9, 0x2

    if-le v10, v3, :cond_0

    move v10, v3

    :cond_0
    move v11, v8

    :goto_1
    if-ge v11, v0, :cond_a

    shl-int/lit8 v12, v11, 0x2

    if-le v12, v4, :cond_1

    move v12, v4

    :cond_1
    mul-int v13, v10, p4

    add-int/2addr v13, v12

    const/16 v12, 0xff

    move v14, v8

    move v15, v14

    move/from16 v16, v15

    move v8, v12

    :goto_2
    if-ge v14, v2, :cond_7

    move/from16 v7, v16

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v2, :cond_4

    add-int v16, v13, v5

    .line 242
    aget-byte v2, p1, v16

    and-int/2addr v2, v12

    add-int/2addr v15, v2

    if-ge v2, v8, :cond_2

    move v8, v2

    :cond_2
    if-le v2, v7, :cond_3

    move v7, v2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    const/4 v2, 0x4

    goto :goto_3

    :cond_4
    sub-int v2, v7, v8

    const/16 v5, 0x18

    if-le v2, v5, :cond_6

    :cond_5
    add-int/lit8 v14, v14, 0x1

    add-int v13, v13, p4

    const/4 v2, 0x4

    if-ge v14, v2, :cond_6

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v2, :cond_5

    add-int v2, v13, v5

    .line 257
    aget-byte v2, p1, v2

    and-int/2addr v2, v12

    add-int/2addr v15, v2

    add-int/lit8 v5, v5, 0x1

    const/4 v2, 0x4

    goto :goto_4

    :cond_6
    const/4 v2, 0x1

    add-int/2addr v14, v2

    add-int v13, v13, p4

    move/from16 v16, v7

    move v7, v2

    const/4 v2, 0x4

    goto :goto_2

    :cond_7
    move v2, v7

    shr-int/lit8 v5, v15, 0x4

    sub-int v7, v16, v8

    const/16 v12, 0x18

    if-gt v7, v12, :cond_8

    .line 272
    div-int/lit8 v5, v8, 0x2

    if-lez v9, :cond_8

    if-lez v11, :cond_8

    add-int/lit8 v7, v9, -0x1

    .line 282
    aget-object v7, v6, v7

    aget v12, v7, v11

    aget-object v13, v6, v9

    add-int/lit8 v14, v11, -0x1

    aget v13, v13, v14

    const/4 v15, 0x2

    mul-int/2addr v13, v15

    add-int/2addr v12, v13

    aget v7, v7, v14

    add-int/2addr v12, v7

    const/4 v7, 0x4

    div-int/2addr v12, v7

    if-ge v8, v12, :cond_9

    move v5, v12

    goto :goto_5

    :cond_8
    const/4 v7, 0x4

    const/4 v15, 0x2

    .line 289
    :cond_9
    :goto_5
    aget-object v8, v6, v9

    aput v5, v8, v11

    add-int/lit8 v11, v11, 0x1

    move v5, v15

    const/4 v8, 0x0

    move/from16 v17, v7

    move v7, v2

    move/from16 v2, v17

    goto/16 :goto_1

    :cond_a
    move v15, v5

    move/from16 v17, v7

    move v7, v2

    move/from16 v2, v17

    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    move/from16 v17, v7

    move v7, v2

    move/from16 v2, v17

    goto/16 :goto_0

    :cond_b
    return-object v6
.end method

.method private calculateThresholdForBlock([BIIII[[I)V
    .locals 18

    move-object/from16 v6, p0

    move/from16 v7, p2

    move/from16 v8, p3

    add-int/lit8 v9, p5, -0x4

    add-int/lit8 v10, p4, -0x4

    const/4 v11, 0x0

    move v12, v11

    :goto_0
    if-ge v12, v8, :cond_4

    shl-int/lit8 v0, v12, 0x2

    if-le v0, v9, :cond_0

    move v13, v9

    goto :goto_1

    :cond_0
    move v13, v0

    :goto_1
    add-int/lit8 v0, v8, -0x3

    .line 309
    invoke-direct {v6, v12, v0}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->cap(II)I

    move-result v14

    move v15, v11

    :goto_2
    if-ge v15, v7, :cond_3

    shl-int/lit8 v0, v15, 0x2

    if-le v0, v10, :cond_1

    move v2, v10

    goto :goto_3

    :cond_1
    move v2, v0

    :goto_3
    add-int/lit8 v0, v7, -0x3

    .line 315
    invoke-direct {v6, v15, v0}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->cap(II)I

    move-result v0

    const/4 v1, -0x2

    move v3, v11

    :goto_4
    const/4 v4, 0x2

    if-gt v1, v4, :cond_2

    add-int v5, v14, v1

    .line 318
    aget-object v5, p6, v5

    add-int/lit8 v16, v0, -0x2

    .line 319
    aget v16, v5, v16

    add-int/lit8 v17, v0, -0x1

    aget v17, v5, v17

    add-int v16, v16, v17

    aget v17, v5, v0

    add-int v16, v16, v17

    add-int/lit8 v17, v0, 0x1

    aget v17, v5, v17

    add-int v16, v16, v17

    add-int/2addr v4, v0

    aget v4, v5, v4

    add-int v16, v16, v4

    add-int v3, v3, v16

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 321
    :cond_2
    div-int/lit8 v4, v3, 0x19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v13

    move/from16 v5, p4

    .line 322
    invoke-direct/range {v0 .. v5}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->thresholdBlock([BIIII)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private cap(II)I
    .locals 1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    goto :goto_0

    .line 328
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private closeOp([BIII)V
    .locals 8

    .line 161
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move v1, p4

    .line 163
    :goto_0
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v2, v1

    if-ge v2, p3, :cond_8

    move v2, p4

    .line 164
    :goto_1
    iget v3, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v3, v2

    if-ge v3, p2, :cond_7

    const/4 v3, 0x0

    move v4, v1

    .line 166
    :goto_2
    iget v5, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v5, v1

    if-ge v4, v5, :cond_3

    move v5, v2

    .line 167
    :goto_3
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v6, v2

    if-ge v5, v6, :cond_2

    mul-int v6, v4, p2

    add-int/2addr v6, v5

    mul-int v7, p2, p3

    if-lt v6, v7, :cond_0

    return-void

    .line 173
    :cond_0
    aget-byte v6, p1, v6

    const/16 v7, 0xff

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    if-nez v3, :cond_4

    goto :goto_6

    :cond_4
    move v3, v1

    .line 180
    :goto_4
    iget v4, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v4, v1

    if-ge v3, v4, :cond_6

    move v4, v2

    .line 181
    :goto_5
    iget v5, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v5, v2

    if-ge v4, v5, :cond_5

    mul-int v5, v3, p2

    add-int/2addr v5, v4

    .line 182
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 164
    :cond_6
    :goto_6
    iget v3, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v2, v3

    goto :goto_1

    .line 163
    :cond_7
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v1, v2

    goto :goto_0

    .line 188
    :cond_8
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    const/4 p4, -0x1

    .line 189
    aput-byte p4, p1, p3

    goto :goto_7

    :cond_9
    return-void
.end method

.method private openOp([BIII)V
    .locals 9

    .line 125
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move v1, p4

    .line 127
    :goto_0
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v2, v1

    const/4 v3, 0x0

    if-ge v2, p3, :cond_8

    move v2, p4

    .line 128
    :goto_1
    iget v4, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v4, v2

    if-ge v4, p2, :cond_7

    move v4, v1

    move v5, v3

    .line 130
    :goto_2
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v6, v1

    if-ge v4, v6, :cond_3

    move v6, v2

    .line 131
    :goto_3
    iget v7, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v7, v2

    if-ge v6, v7, :cond_2

    mul-int v7, v4, p2

    add-int/2addr v7, v6

    mul-int v8, p2, p3

    if-lt v7, v8, :cond_0

    return-void

    .line 136
    :cond_0
    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    if-nez v7, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    if-nez v5, :cond_4

    goto :goto_6

    :cond_4
    move v4, v1

    .line 143
    :goto_4
    iget v5, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v5, v1

    if-ge v4, v5, :cond_6

    move v5, v2

    .line 144
    :goto_5
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v6, v2

    if-ge v5, v6, :cond_5

    mul-int v6, v4, p2

    add-int/2addr v6, v5

    .line 145
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 128
    :cond_6
    :goto_6
    iget v4, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v2, v4

    goto :goto_1

    .line 127
    :cond_7
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v1, v2

    goto :goto_0

    .line 152
    :cond_8
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    .line 153
    aput-byte v3, p1, p3

    goto :goto_7

    :cond_9
    return-void
.end method

.method private thresholdBlock([BIIII)V
    .locals 5

    mul-int/2addr p3, p5

    add-int/2addr p3, p2

    const/4 p2, 0x0

    move v0, p2

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    move v2, p2

    :goto_1
    if-ge v2, v1, :cond_1

    add-int v3, p3, v2

    .line 339
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    if-gt v4, p4, :cond_0

    .line 342
    aput-byte p2, p1, v3

    goto :goto_2

    :cond_0
    const/4 v4, -0x1

    .line 343
    aput-byte v4, p1, v3

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    add-int/2addr p3, p5

    goto :goto_0

    :cond_2
    return-void
.end method

.method private toBinarization([BII)V
    .locals 9

    shr-int/lit8 v0, p2, 0x2

    and-int/lit8 v1, p2, 0x3

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    shr-int/lit8 v1, p3, 0x2

    and-int/lit8 v2, p3, 0x3

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    move v7, v1

    move-object v1, p0

    move-object v2, p1

    move v3, v0

    move v4, v7

    move v5, p2

    move v6, p3

    .line 213
    invoke-direct/range {v1 .. v6}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->calculateBlackPoints([BIIII)[[I

    move-result-object v8

    move-object v7, v8

    .line 215
    invoke-direct/range {v1 .. v7}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->calculateThresholdForBlock([BIIII[[I)V

    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 10

    .line 23
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    const/4 v0, 0x0

    move v1, v0

    .line 24
    :goto_0
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v2, v1

    if-ge v2, p3, :cond_8

    move v2, v0

    .line 25
    :goto_1
    iget v3, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v3, v2

    if-ge v3, p2, :cond_7

    move v4, v0

    move v5, v4

    move v3, v1

    .line 28
    :goto_2
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v6, v1

    if-ge v3, v6, :cond_2

    move v6, v2

    .line 29
    :goto_3
    iget v7, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v7, v2

    if-ge v6, v7, :cond_1

    mul-int v7, v3, p2

    add-int/2addr v7, v6

    .line 30
    aget-byte v7, p1, v7

    and-int/lit16 v8, v7, 0xff

    const/16 v9, 0x82

    if-ge v8, v9, :cond_0

    add-int/lit8 v4, v4, 0x1

    :cond_0
    and-int/lit16 v7, v7, 0xff

    add-int/2addr v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    if-nez v4, :cond_3

    goto :goto_7

    :cond_3
    move v3, v1

    .line 38
    :goto_4
    iget v4, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v4, v1

    if-ge v3, v4, :cond_6

    move v4, v2

    .line 39
    :goto_5
    iget v6, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v6, v2

    if-ge v4, v6, :cond_5

    mul-int v6, v3, p2

    add-int/2addr v6, v4

    .line 40
    aget-byte v7, p1, v6

    and-int/lit16 v8, v7, 0xff

    if-le v8, v5, :cond_4

    and-int/lit16 v7, v5, 0xff

    int-to-byte v7, v7

    .line 41
    aput-byte v7, p1, v6

    goto :goto_6

    :cond_4
    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    .line 42
    aput-byte v7, p1, v6

    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 25
    :cond_6
    :goto_7
    iget v3, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepX:I

    add-int/2addr v2, v3

    goto :goto_1

    .line 24
    :cond_7
    iget v2, p0, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->stepY:I

    add-int/2addr v1, v2

    goto :goto_0

    :cond_8
    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 6

    .line 52
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 62
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p3

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v0

    mul-int/2addr p3, v0

    new-array p3, p3, [B

    .line 65
    iget v0, p4, Landroid/graphics/Rect;->top:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget v3, p4, Landroid/graphics/Rect;->bottom:I

    if-ge v0, v3, :cond_1

    .line 66
    iget v3, p4, Landroid/graphics/Rect;->left:I

    :goto_1
    iget v4, p4, Landroid/graphics/Rect;->right:I

    if-ge v3, v4, :cond_0

    mul-int v4, v0, p2

    add-int/2addr v4, v3

    add-int/lit8 v5, v2, 0x1

    .line 68
    aget-byte v4, p1, v4

    aput-byte v4, p3, v2

    add-int/lit8 v3, v3, 0x1

    move v2, v5

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 72
    :cond_1
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-direct {p0, p3, v0, v2}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->toBinarization([BII)V

    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_2

    .line 75
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {p0, p3, v2, v3, v1}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->openOp([BIII)V

    .line 76
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {p0, p3, v2, v3, v1}, Lcom/ailiwean/module_grayscale/InterruptGrayScale_;->closeOp([BIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 79
    :cond_2
    iget v0, p4, Landroid/graphics/Rect;->top:I

    :goto_3
    iget v2, p4, Landroid/graphics/Rect;->bottom:I

    if-ge v0, v2, :cond_4

    .line 80
    iget v2, p4, Landroid/graphics/Rect;->left:I

    :goto_4
    iget v3, p4, Landroid/graphics/Rect;->right:I

    if-ge v2, v3, :cond_3

    mul-int v3, v0, p2

    add-int/2addr v3, v2

    add-int/lit8 v4, v1, 0x1

    .line 82
    aget-byte v1, p3, v1

    aput-byte v1, p1, v3

    add-int/lit8 v2, v2, 0x1

    move v1, v4

    goto :goto_4

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    return-object p1
.end method
