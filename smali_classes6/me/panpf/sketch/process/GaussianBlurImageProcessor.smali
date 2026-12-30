.class public Lme/panpf/sketch/process/GaussianBlurImageProcessor;
.super Lme/panpf/sketch/process/WrappedImageProcessor;
.source "GaussianBlurImageProcessor.java"


# static fields
.field private static final DEFAULT_RADIUS:I = 0xf

.field private static final NO_LAYER_COLOR:I = -0x1


# instance fields
.field private maskColor:I

.field private radius:I


# direct methods
.method private constructor <init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 0

    .line 23
    invoke-direct {p0, p3}, Lme/panpf/sketch/process/WrappedImageProcessor;-><init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V

    .line 24
    iput p1, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->radius:I

    .line 25
    iput p2, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->maskColor:I

    return-void
.end method

.method public static fastGaussianBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    .locals 38

    move-object/from16 v1, p0

    move/from16 v0, p1

    const/4 v2, 0x1

    if-eqz p2, :cond_0

    move-object v3, v1

    goto :goto_1

    .line 127
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    goto :goto_0

    :cond_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_0
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_1
    const/4 v12, 0x0

    if-ge v0, v2, :cond_2

    return-object v12

    .line 135
    :cond_2
    :try_start_0
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    .line 136
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    mul-int v15, v13, v14

    .line 138
    new-array v11, v15, [I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object v4, v3

    move-object v5, v11

    move v7, v13

    move v10, v13

    move-object/from16 v16, v11

    move v11, v14

    .line 139
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    add-int/lit8 v4, v13, -0x1

    add-int/lit8 v5, v14, -0x1

    add-int v6, v0, v0

    add-int/lit8 v7, v6, 0x1

    .line 146
    new-array v8, v15, [I

    .line 147
    new-array v9, v15, [I

    .line 148
    new-array v10, v15, [I

    .line 150
    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v11

    new-array v11, v11, [I

    const/4 v15, 0x2

    add-int/2addr v6, v15

    shr-int/2addr v6, v2

    mul-int/2addr v6, v6

    mul-int/lit16 v12, v6, 0x100

    .line 154
    new-array v2, v12, [I

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v12, :cond_3

    .line 156
    div-int v20, v15, v6

    aput v20, v2, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x2

    .line 161
    new-array v12, v6, [I

    const/4 v6, 0x3

    const/4 v15, 0x1

    aput v6, v12, v15

    const/4 v6, 0x0

    aput v7, v12, v6

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    add-int/lit8 v12, v0, 0x1

    const/4 v15, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_3
    if-ge v15, v14, :cond_8

    neg-int v1, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    :goto_4
    const v31, 0xff00

    const/high16 v32, 0xff0000

    if-gt v1, v0, :cond_5

    move-object/from16 v33, v3

    move/from16 v34, v14

    const/4 v3, 0x0

    .line 173
    :try_start_1
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-static {v4, v14}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int v3, v20, v3

    aget v3, v16, v3

    add-int v14, v1, v0

    .line 174
    aget-object v14, v6, v14

    and-int v32, v3, v32

    shr-int/lit8 v32, v32, 0x10

    const/16 v19, 0x0

    .line 175
    aput v32, v14, v19

    and-int v31, v3, v31

    shr-int/lit8 v31, v31, 0x8

    const/16 v17, 0x1

    .line 176
    aput v31, v14, v17

    and-int/lit16 v3, v3, 0xff

    const/16 v18, 0x2

    .line 177
    aput v3, v14, v18

    .line 178
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    sub-int v3, v12, v3

    const/16 v19, 0x0

    .line 179
    aget v31, v14, v19

    mul-int v32, v31, v3

    add-int v22, v22, v32

    const/16 v17, 0x1

    .line 180
    aget v32, v14, v17

    mul-int v35, v32, v3

    add-int v23, v23, v35

    const/16 v18, 0x2

    .line 181
    aget v14, v14, v18

    mul-int/2addr v3, v14

    add-int v24, v24, v3

    if-lez v1, :cond_4

    add-int v26, v26, v31

    add-int v28, v28, v32

    add-int v30, v30, v14

    goto :goto_5

    :cond_4
    add-int v25, v25, v31

    add-int v27, v27, v32

    add-int v29, v29, v14

    :goto_5
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v3, v33

    move/from16 v14, v34

    goto :goto_4

    :cond_5
    move-object/from16 v33, v3

    move/from16 v34, v14

    move v3, v0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v13, :cond_7

    .line 196
    aget v14, v2, v22

    aput v14, v8, v20

    .line 197
    aget v14, v2, v23

    aput v14, v9, v20

    .line 198
    aget v14, v2, v24

    aput v14, v10, v20

    sub-int v22, v22, v25

    sub-int v23, v23, v27

    sub-int v24, v24, v29

    sub-int v14, v3, v0

    add-int/2addr v14, v7

    .line 205
    rem-int/2addr v14, v7

    aget-object v14, v6, v14

    const/16 v19, 0x0

    .line 207
    aget v35, v14, v19

    sub-int v25, v25, v35

    const/16 v17, 0x1

    .line 208
    aget v35, v14, v17

    sub-int v27, v27, v35

    const/16 v18, 0x2

    .line 209
    aget v35, v14, v18

    sub-int v29, v29, v35

    if-nez v15, :cond_6

    add-int v35, v1, v0

    move-object/from16 v36, v2

    add-int/lit8 v2, v35, 0x1

    .line 212
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v11, v1

    goto :goto_7

    :cond_6
    move-object/from16 v36, v2

    .line 214
    :goto_7
    aget v2, v11, v1

    add-int v2, v21, v2

    aget v2, v16, v2

    and-int v35, v2, v32

    shr-int/lit8 v35, v35, 0x10

    const/16 v19, 0x0

    .line 216
    aput v35, v14, v19

    and-int v37, v2, v31

    shr-int/lit8 v37, v37, 0x8

    const/16 v17, 0x1

    .line 217
    aput v37, v14, v17

    and-int/lit16 v2, v2, 0xff

    const/16 v18, 0x2

    .line 218
    aput v2, v14, v18

    add-int v26, v26, v35

    add-int v28, v28, v37

    add-int v30, v30, v2

    add-int v22, v22, v26

    add-int v23, v23, v28

    add-int v24, v24, v30

    add-int/lit8 v3, v3, 0x1

    .line 228
    rem-int/2addr v3, v7

    .line 229
    rem-int v2, v3, v7

    aget-object v2, v6, v2

    const/4 v14, 0x0

    .line 231
    aget v35, v2, v14

    add-int v25, v25, v35

    const/4 v14, 0x1

    .line 232
    aget v37, v2, v14

    add-int v27, v27, v37

    const/4 v14, 0x2

    .line 233
    aget v2, v2, v14

    add-int v29, v29, v2

    sub-int v26, v26, v35

    sub-int v28, v28, v37

    sub-int v30, v30, v2

    add-int/lit8 v20, v20, 0x1

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, v36

    goto/16 :goto_6

    :cond_7
    move-object/from16 v36, v2

    add-int v21, v21, v13

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, v33

    move/from16 v14, v34

    goto/16 :goto_3

    :cond_8
    move-object/from16 v36, v2

    move-object/from16 v33, v3

    move/from16 v34, v14

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v13, :cond_e

    neg-int v2, v0

    mul-int v3, v2, v13

    const/4 v4, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    :goto_9
    if-gt v2, v0, :cond_b

    move-object/from16 v26, v11

    const/4 v11, 0x0

    .line 247
    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v19

    add-int v27, v19, v1

    add-int v19, v2, v0

    .line 249
    aget-object v28, v6, v19

    .line 251
    aget v19, v8, v27

    aput v19, v28, v11

    .line 252
    aget v11, v9, v27

    const/16 v17, 0x1

    aput v11, v28, v17

    .line 253
    aget v11, v10, v27

    const/16 v18, 0x2

    aput v11, v28, v18

    .line 255
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v11

    sub-int v11, v12, v11

    .line 257
    aget v29, v8, v27

    mul-int v29, v29, v11

    add-int v4, v4, v29

    .line 258
    aget v29, v9, v27

    mul-int v29, v29, v11

    add-int v14, v14, v29

    .line 259
    aget v27, v10, v27

    mul-int v27, v27, v11

    add-int v15, v15, v27

    if-lez v2, :cond_9

    const/4 v11, 0x0

    .line 262
    aget v27, v28, v11

    add-int v21, v21, v27

    const/4 v11, 0x1

    .line 263
    aget v27, v28, v11

    add-int v23, v23, v27

    const/4 v11, 0x2

    .line 264
    aget v27, v28, v11

    add-int v25, v25, v27

    goto :goto_a

    :cond_9
    const/4 v11, 0x0

    .line 266
    aget v27, v28, v11

    add-int v20, v20, v27

    const/4 v11, 0x1

    .line 267
    aget v27, v28, v11

    add-int v22, v22, v27

    const/4 v11, 0x2

    .line 268
    aget v27, v28, v11

    add-int v24, v24, v27

    :goto_a
    if-ge v2, v5, :cond_a

    add-int/2addr v3, v13

    :cond_a
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v11, v26

    goto :goto_9

    :cond_b
    move-object/from16 v26, v11

    move/from16 v27, v0

    move v11, v1

    move/from16 v3, v34

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v3, :cond_d

    .line 279
    aget v28, v16, v11

    const/high16 v29, -0x1000000

    and-int v28, v28, v29

    aget v29, v36, v4

    shl-int/lit8 v29, v29, 0x10

    or-int v28, v28, v29

    aget v29, v36, v14

    shl-int/lit8 v29, v29, 0x8

    or-int v28, v28, v29

    aget v29, v36, v15

    or-int v28, v28, v29

    aput v28, v16, v11

    sub-int v4, v4, v20

    sub-int v14, v14, v22

    sub-int v15, v15, v24

    sub-int v28, v27, v0

    add-int v28, v28, v7

    .line 286
    rem-int v28, v28, v7

    aget-object v28, v6, v28

    const/16 v19, 0x0

    .line 288
    aget v29, v28, v19

    sub-int v20, v20, v29

    const/16 v17, 0x1

    .line 289
    aget v29, v28, v17

    sub-int v22, v22, v29

    const/16 v18, 0x2

    .line 290
    aget v29, v28, v18

    sub-int v24, v24, v29

    if-nez v1, :cond_c

    add-int v0, v2, v12

    .line 293
    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int/2addr v0, v13

    aput v0, v26, v2

    .line 295
    :cond_c
    aget v0, v26, v2

    add-int/2addr v0, v1

    .line 297
    aget v29, v8, v0

    const/16 v19, 0x0

    aput v29, v28, v19

    .line 298
    aget v30, v9, v0

    const/16 v17, 0x1

    aput v30, v28, v17

    .line 299
    aget v0, v10, v0

    const/16 v18, 0x2

    aput v0, v28, v18

    add-int v21, v21, v29

    add-int v23, v23, v30

    add-int v25, v25, v0

    add-int v4, v4, v21

    add-int v14, v14, v23

    add-int v15, v15, v25

    add-int/lit8 v27, v27, 0x1

    .line 309
    rem-int v27, v27, v7

    .line 310
    aget-object v0, v6, v27

    const/16 v19, 0x0

    .line 312
    aget v28, v0, v19

    add-int v20, v20, v28

    const/16 v17, 0x1

    .line 313
    aget v29, v0, v17

    add-int v22, v22, v29

    const/16 v18, 0x2

    .line 314
    aget v0, v0, v18

    add-int v24, v24, v0

    sub-int v21, v21, v28

    sub-int v23, v23, v29

    sub-int v25, v25, v0

    add-int/2addr v11, v13

    add-int/lit8 v2, v2, 0x1

    move/from16 v0, p1

    goto/16 :goto_b

    :cond_d
    const/16 v17, 0x1

    const/16 v18, 0x2

    const/16 v19, 0x0

    add-int/lit8 v1, v1, 0x1

    move/from16 v0, p1

    move/from16 v34, v3

    move-object/from16 v11, v26

    goto/16 :goto_8

    :cond_e
    move/from16 v3, v34

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object/from16 v4, v33

    move-object/from16 v5, v16

    move v7, v13

    move v10, v13

    move v11, v3

    .line 324
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v33

    :catchall_0
    move-exception v0

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object/from16 v33, v3

    .line 328
    :goto_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    if-eqz v33, :cond_f

    move-object/from16 v1, p0

    move-object/from16 v3, v33

    if-eq v3, v1, :cond_f

    .line 330
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_f
    const/4 v1, 0x0

    return-object v1
.end method

.method public static make()Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 4

    .line 116
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/16 v3, 0xf

    invoke-direct {v0, v3, v1, v2}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static make(II)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 2

    .line 50
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static make(IILme/panpf/sketch/process/WrappedImageProcessor;)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 1

    .line 38
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    invoke-direct {v0, p0, p1, p2}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static make(Lme/panpf/sketch/process/WrappedImageProcessor;)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 3

    .line 106
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/16 v1, 0xf

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2, p0}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static makeLayerColor(I)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 3

    .line 72
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/16 v1, 0xf

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static makeLayerColor(ILme/panpf/sketch/process/WrappedImageProcessor;)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 2

    .line 62
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p0, p1}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static makeRadius(I)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 3

    .line 95
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method

.method public static makeRadius(ILme/panpf/sketch/process/WrappedImageProcessor;)Lme/panpf/sketch/process/GaussianBlurImageProcessor;
    .locals 2

    .line 84
    new-instance v0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1, p1}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;-><init>(IILme/panpf/sketch/process/WrappedImageProcessor;)V

    return-object v0
.end method


# virtual methods
.method public getMaskColor()I
    .locals 1

    .line 372
    iget v0, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->maskColor:I

    return v0
.end method

.method public getRadius()I
    .locals 1

    .line 364
    iget v0, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->radius:I

    return v0
.end method

.method public onGetKey()Ljava/lang/String;
    .locals 3

    .line 383
    iget v0, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->radius:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->maskColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "GaussianBlur"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(radius=%d,maskColor=%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 0

    .line 339
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p2

    .line 344
    :cond_0
    iget p1, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->radius:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    invoke-static {p2, p1, p3}, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->fastGaussianBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_2

    return-object p2

    .line 351
    :cond_2
    iget p2, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->maskColor:I

    const/4 p3, -0x1

    if-eq p2, p3, :cond_3

    .line 352
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 353
    iget p3, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->maskColor:I

    invoke-virtual {p2, p3}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_3
    return-object p1
.end method

.method public onToString()Ljava/lang/String;
    .locals 3

    .line 378
    iget v0, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->radius:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/process/GaussianBlurImageProcessor;->maskColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "GaussianBlurImageProcessor"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(radius=%d,maskColor=%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
