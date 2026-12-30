.class public Lme/panpf/sketch/zoom/block/BlockManager;
.super Ljava/lang/Object;
.source "BlockManager.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "BlockManager"


# instance fields
.field private bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

.field public blockBaseNumber:I

.field private blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

.field public blockList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lme/panpf/sketch/zoom/block/Block;",
            ">;"
        }
    .end annotation
.end field

.field private blockPool:Lme/panpf/sketch/util/ObjectPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/util/ObjectPool<",
            "Lme/panpf/sketch/zoom/block/Block;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field public decodeRect:Landroid/graphics/Rect;

.field public decodeSrcRect:Landroid/graphics/Rect;

.field public drawRect:Landroid/graphics/Rect;

.field public drawSrcRect:Landroid/graphics/Rect;

.field private rectPool:Lme/panpf/sketch/util/ObjectPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/util/ObjectPool<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field public visibleRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lme/panpf/sketch/zoom/BlockDisplayer;)V
    .locals 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 48
    iput v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockBaseNumber:I

    .line 49
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->drawRect:Landroid/graphics/Rect;

    .line 50
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    .line 51
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->drawSrcRect:Landroid/graphics/Rect;

    .line 52
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeSrcRect:Landroid/graphics/Rect;

    .line 53
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    .line 54
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->visibleRect:Landroid/graphics/Rect;

    .line 59
    new-instance v0, Lme/panpf/sketch/util/ObjectPool;

    new-instance v1, Lme/panpf/sketch/zoom/block/BlockManager$1;

    invoke-direct {v1, p0}, Lme/panpf/sketch/zoom/block/BlockManager$1;-><init>(Lme/panpf/sketch/zoom/block/BlockManager;)V

    const/16 v2, 0x3c

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/util/ObjectPool;-><init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;I)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockPool:Lme/panpf/sketch/util/ObjectPool;

    .line 65
    new-instance v0, Lme/panpf/sketch/util/ObjectPool;

    new-instance v1, Lme/panpf/sketch/zoom/block/BlockManager$2;

    invoke-direct {v1, p0}, Lme/panpf/sketch/zoom/block/BlockManager$2;-><init>(Lme/panpf/sketch/zoom/block/BlockManager;)V

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/util/ObjectPool;-><init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;I)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 74
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->context:Landroid/content/Context;

    .line 75
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    .line 76
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    return-void
.end method

.method private calculateBlocksDecodeRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIIIII)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p7

    move/from16 v4, p8

    .line 250
    iget-object v5, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v5}, Lme/panpf/sketch/zoom/BlockDisplayer;->getZoomScale()F

    move-result v5

    iget-object v6, v0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v6}, Lme/panpf/sketch/zoom/BlockDisplayer;->getLastZoomScale()F

    move-result v6

    cmpl-float v5, v5, v6

    if-nez v5, :cond_12

    iget-object v5, v0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_9

    .line 256
    :cond_0
    iget-object v5, v0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move/from16 v5, p3

    int-to-float v5, v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v6

    .line 258
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    move/from16 v7, p4

    int-to-float v7, v7

    mul-float/2addr v7, v6

    .line 259
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 260
    iget v7, v2, Landroid/graphics/Rect;->left:I

    iget v8, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    .line 261
    iget v8, v2, Landroid/graphics/Rect;->top:I

    iget v9, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    .line 262
    iget v9, v2, Landroid/graphics/Rect;->right:I

    iget v10, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    .line 263
    iget v10, v2, Landroid/graphics/Rect;->bottom:I

    iget v11, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    .line 266
    iget v11, v2, Landroid/graphics/Rect;->left:I

    iget v12, v1, Landroid/graphics/Rect;->left:I

    const/4 v13, 0x0

    const-string v14, "BlockManager"

    const v15, 0x100002

    if-ge v11, v12, :cond_3

    .line 267
    iget v11, v2, Landroid/graphics/Rect;->left:I

    if-nez v11, :cond_1

    .line 269
    iput v13, v1, Landroid/graphics/Rect;->left:I

    .line 270
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 271
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v11, "decode rect left to 0, newDecodeRect=%s"

    invoke-static {v14, v11, v7}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    :cond_1
    if-gt v7, v5, :cond_2

    .line 273
    iget v7, v1, Landroid/graphics/Rect;->left:I

    sub-int v7, v7, p5

    if-gtz v7, :cond_3

    .line 276
    :cond_2
    :goto_0
    iget v7, v1, Landroid/graphics/Rect;->left:I

    iget v11, v2, Landroid/graphics/Rect;->left:I

    if-le v7, v11, :cond_3

    .line 277
    iget v7, v1, Landroid/graphics/Rect;->left:I

    sub-int v7, v7, p5

    invoke-static {v13, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v1, Landroid/graphics/Rect;->left:I

    .line 278
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 280
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v11

    filled-new-array {v7, v11}, [Ljava/lang/Object;

    move-result-object v7

    .line 279
    const-string v11, "decode rect left expand %d, newDecodeRect=%s"

    invoke-static {v14, v11, v7}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 287
    :cond_3
    :goto_1
    iget v7, v2, Landroid/graphics/Rect;->top:I

    iget v11, v1, Landroid/graphics/Rect;->top:I

    if-ge v7, v11, :cond_6

    .line 288
    iget v7, v2, Landroid/graphics/Rect;->top:I

    if-nez v7, :cond_4

    .line 290
    iput v13, v1, Landroid/graphics/Rect;->top:I

    .line 291
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 292
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "decode rect top to 0, newDecodeRect=%s"

    invoke-static {v14, v8, v7}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_3

    :cond_4
    if-gt v8, v6, :cond_5

    .line 294
    iget v7, v1, Landroid/graphics/Rect;->top:I

    sub-int v7, v7, p6

    if-gtz v7, :cond_6

    .line 297
    :cond_5
    :goto_2
    iget v7, v1, Landroid/graphics/Rect;->top:I

    iget v8, v2, Landroid/graphics/Rect;->top:I

    if-le v7, v8, :cond_6

    .line 298
    iget v7, v1, Landroid/graphics/Rect;->top:I

    sub-int v7, v7, p6

    invoke-static {v13, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v1, Landroid/graphics/Rect;->top:I

    .line 299
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 301
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    .line 300
    const-string v8, "decode rect top expand %d, newDecodeRect=%s"

    invoke-static {v14, v8, v7}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_2

    .line 309
    :cond_6
    :goto_3
    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v8, v1, Landroid/graphics/Rect;->right:I

    if-le v7, v8, :cond_9

    .line 310
    iget v7, v2, Landroid/graphics/Rect;->right:I

    if-ne v7, v3, :cond_7

    .line 312
    iput v3, v1, Landroid/graphics/Rect;->right:I

    .line 313
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 315
    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 314
    const-string v5, "decode rect right to %d, newDecodeRect=%s"

    invoke-static {v14, v5, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_5

    :cond_7
    if-gt v9, v5, :cond_8

    .line 317
    iget v5, v1, Landroid/graphics/Rect;->right:I

    add-int v5, v5, p5

    if-lt v5, v3, :cond_9

    .line 320
    :cond_8
    :goto_4
    iget v5, v1, Landroid/graphics/Rect;->right:I

    iget v7, v2, Landroid/graphics/Rect;->right:I

    if-ge v5, v7, :cond_9

    .line 321
    iget v5, v1, Landroid/graphics/Rect;->right:I

    add-int v5, v5, p5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v1, Landroid/graphics/Rect;->right:I

    .line 322
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 324
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 323
    const-string v7, "decode rect right expand %d, newDecodeRect=%s"

    invoke-static {v14, v7, v5}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_4

    .line 331
    :cond_9
    :goto_5
    iget v3, v2, Landroid/graphics/Rect;->bottom:I

    iget v5, v1, Landroid/graphics/Rect;->bottom:I

    if-le v3, v5, :cond_c

    .line 332
    iget v3, v2, Landroid/graphics/Rect;->bottom:I

    if-le v3, v4, :cond_a

    .line 334
    iput v4, v1, Landroid/graphics/Rect;->bottom:I

    .line 335
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 337
    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 336
    const-string v4, "decode rect bottom to %d, newDecodeRect=%s"

    invoke-static {v14, v4, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_7

    :cond_a
    if-gt v10, v6, :cond_b

    .line 339
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    add-int v3, v3, p6

    if-lt v3, v4, :cond_c

    .line 342
    :cond_b
    :goto_6
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    iget v5, v2, Landroid/graphics/Rect;->bottom:I

    if-ge v3, v5, :cond_c

    .line 343
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    add-int v3, v3, p6

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v1, Landroid/graphics/Rect;->bottom:I

    .line 344
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 346
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 345
    const-string v5, "decode rect bottom expand %d, newDecodeRect=%s"

    invoke-static {v14, v5, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_6

    .line 353
    :cond_c
    :goto_7
    iget v3, v1, Landroid/graphics/Rect;->left:I

    add-int v3, v3, p5

    iget v4, v2, Landroid/graphics/Rect;->left:I

    if-lt v3, v4, :cond_e

    iget v3, v1, Landroid/graphics/Rect;->top:I

    add-int v3, v3, p6

    iget v4, v2, Landroid/graphics/Rect;->top:I

    if-lt v3, v4, :cond_e

    iget v3, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v3, p5

    iget v4, v2, Landroid/graphics/Rect;->right:I

    if-gt v3, v4, :cond_e

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v3, v3, p6

    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    if-le v3, v4, :cond_d

    goto :goto_8

    :cond_d
    return-void

    .line 357
    :cond_e
    :goto_8
    iget v3, v1, Landroid/graphics/Rect;->left:I

    add-int v3, v3, p5

    iget v4, v2, Landroid/graphics/Rect;->left:I

    if-ge v3, v4, :cond_f

    .line 358
    iget v3, v1, Landroid/graphics/Rect;->left:I

    add-int v3, v3, p5

    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 359
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 361
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 360
    const-string v4, "decode rect left reduced %d, newDecodeRect=%s"

    invoke-static {v14, v4, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 364
    :cond_f
    iget v3, v1, Landroid/graphics/Rect;->top:I

    add-int v3, v3, p6

    iget v4, v2, Landroid/graphics/Rect;->top:I

    if-ge v3, v4, :cond_10

    .line 365
    iget v3, v1, Landroid/graphics/Rect;->top:I

    add-int v3, v3, p6

    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 366
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 368
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 367
    const-string v4, "decode rect top reduced %d, newDecodeRect=%s"

    invoke-static {v14, v4, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 371
    :cond_10
    iget v3, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v3, p5

    iget v4, v2, Landroid/graphics/Rect;->right:I

    if-le v3, v4, :cond_11

    .line 372
    iget v3, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v3, p5

    iput v3, v1, Landroid/graphics/Rect;->right:I

    .line 373
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 375
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 374
    const-string v4, "decode rect right reduced %d, newDecodeRect=%s"

    invoke-static {v14, v4, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 378
    :cond_11
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v3, v3, p6

    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    if-le v3, v4, :cond_c

    .line 379
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v3, v3, p6

    iput v3, v1, Landroid/graphics/Rect;->bottom:I

    .line 380
    invoke-static {v15}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 382
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 381
    const-string v4, "decode rect bottom reduced %d, newDecodeRect=%s"

    invoke-static {v14, v4, v3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto/16 :goto_7

    .line 251
    :cond_12
    :goto_9
    invoke-virtual/range {p1 .. p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    return-void
.end method

.method private calculateInSampleSize(IIII)I
    .locals 7

    .line 234
    iget v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockBaseNumber:I

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    int-to-float p3, p3

    mul-float/2addr p3, v0

    .line 235
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float p3, p4

    mul-float/2addr p3, v0

    .line 236
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 238
    iget-object p3, p0, Lme/panpf/sketch/zoom/block/BlockManager;->context:Landroid/content/Context;

    invoke-static {p3}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p3

    invoke-virtual {p3}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v1

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    .line 239
    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/decode/ImageSizeCalculator;->calculateInSampleSize(IIIIZ)I

    move-result p1

    return p1
.end method

.method private calculateSrcRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIFF)V
    .locals 2

    .line 223
    iget v0, p2, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    mul-float/2addr v0, p5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 224
    iget v0, p2, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    mul-float/2addr v0, p6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 225
    iget v0, p2, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    mul-float/2addr v0, p5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p5

    invoke-static {p3, p5}, Ljava/lang/Math;->min(II)I

    move-result p3

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 226
    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p2, p2

    mul-float/2addr p2, p6

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private canLoad(IIII)Z
    .locals 3

    .line 392
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/zoom/block/Block;

    .line 393
    iget-object v2, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    if-ne v2, p2, :cond_0

    iget-object v2, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    if-ne v2, p3, :cond_0

    iget-object v1, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-ne v1, p4, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private findEmptyRect(Landroid/graphics/Rect;Ljava/util/List;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "Ljava/util/List<",
            "Lme/panpf/sketch/zoom/block/Block;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 412
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    if-eqz p2, :cond_15

    .line 417
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_5

    .line 427
    :cond_1
    new-instance v0, Lme/panpf/sketch/zoom/block/BlockManager$3;

    invoke-direct {v0, p0}, Lme/panpf/sketch/zoom/block/BlockManager$3;-><init>(Lme/panpf/sketch/zoom/block/BlockManager;)V

    const/4 v2, 0x0

    .line 440
    :try_start_0
    invoke-static {p2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 442
    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 448
    iget-object v4, p0, Lme/panpf/sketch/zoom/block/BlockManager;->context:Landroid/content/Context;

    invoke-static {v4}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v4

    invoke-virtual {v4}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v4

    .line 449
    invoke-virtual {v4}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v4

    .line 450
    invoke-virtual {v4, v3, p2, v2}, Lme/panpf/sketch/ErrorTracker;->onBlockSortError(Ljava/lang/IllegalArgumentException;Ljava/util/List;Z)V

    .line 452
    const-string v5, "true"

    const-string v6, "java.util.Arrays.useLegacyMergeSort"

    invoke-static {v6, v5}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 454
    :try_start_1
    invoke-static {p2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 456
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    const/4 v0, 0x1

    .line 458
    invoke-virtual {v4, v3, p2, v0}, Lme/panpf/sketch/ErrorTracker;->onBlockSortError(Ljava/lang/IllegalArgumentException;Ljava/util/List;Z)V

    .line 460
    :goto_0
    const-string v0, "false"

    invoke-static {v6, v0}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 463
    :goto_1
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    .line 466
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v4, -0x1

    move v5, v3

    move v6, v4

    move v3, v2

    move-object v2, v1

    .line 467
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10

    .line 468
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lme/panpf/sketch/zoom/block/Block;

    if-eqz v1, :cond_8

    .line 470
    iget-object v8, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->top:I

    if-lt v8, v6, :cond_2

    goto :goto_4

    .line 511
    :cond_2
    iget-object v8, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    iget-object v9, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->bottom:I

    if-ne v8, v9, :cond_7

    .line 514
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    if-le v1, v3, :cond_4

    .line 515
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 516
    iget-object v8, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1, v3, v5, v8, v6}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_3

    .line 518
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 520
    :cond_3
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    :cond_4
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-le v1, v5, :cond_6

    .line 525
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 526
    iget-object v3, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget-object v8, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->right:I

    iget-object v9, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1, v3, v5, v8, v9}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_5

    .line 528
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 530
    :cond_5
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    :cond_6
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    :goto_3
    move v3, v1

    move-object v1, v7

    goto :goto_2

    .line 536
    :cond_7
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_2

    :cond_8
    :goto_4
    if-eqz v1, :cond_a

    .line 474
    iget-object v3, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget v8, p1, Landroid/graphics/Rect;->right:I

    if-ge v3, v8, :cond_a

    .line 475
    iget-object v3, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v3}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    .line 476
    iget-object v1, v1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    iget v8, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {v3, v1, v5, v8, v6}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_9

    .line 478
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 480
    :cond_9
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    if-eq v6, v4, :cond_b

    move v5, v6

    .line 486
    :cond_b
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v6, v1, Landroid/graphics/Rect;->bottom:I

    .line 489
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    if-le v1, v0, :cond_d

    .line 490
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 491
    iget-object v3, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget-object v8, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->left:I

    iget-object v9, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v1, v0, v3, v8, v9}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_c

    .line 493
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 495
    :cond_c
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 499
    :cond_d
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-le v1, v5, :cond_f

    .line 500
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 501
    iget-object v3, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget-object v8, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1, v0, v5, v3, v8}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_e

    .line 503
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 505
    :cond_e
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 508
    :cond_f
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    goto/16 :goto_3

    .line 542
    :cond_10
    iget p2, p1, Landroid/graphics/Rect;->right:I

    if-ge v3, p2, :cond_12

    .line 543
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {p2}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Rect;

    .line 544
    iget v0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2, v3, v5, v0, v6}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_11

    .line 546
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    move-object v2, v0

    .line 548
    :cond_11
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 551
    :cond_12
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    if-ge v6, p2, :cond_14

    .line 552
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {p2}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Rect;

    .line 553
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2, v0, v6, v1, p1}, Landroid/graphics/Rect;->set(IIII)V

    if-nez v2, :cond_13

    .line 555
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    move-object v2, p1

    .line 557
    :cond_13
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    return-object v2

    .line 418
    :cond_15
    :goto_5
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {p2}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Rect;

    .line 419
    invoke-virtual {p2, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 421
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 422
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method private loadBlocks(Ljava/util/List;IIIIFFILandroid/graphics/Rect;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;IIIIFFI",
            "Landroid/graphics/Rect;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p0

    .line 595
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/graphics/Rect;

    const v10, 0x100002

    .line 596
    invoke-static {v10}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    const-string v11, "BlockManager"

    if-eqz v0, :cond_0

    .line 597
    invoke-virtual {v9}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "load emptyRect=%s"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 600
    :cond_0
    iget v0, v9, Landroid/graphics/Rect;->left:I

    iget v1, v9, Landroid/graphics/Rect;->top:I

    const/4 v2, 0x0

    move v12, v1

    move v1, v2

    :goto_1
    int-to-float v2, v2

    .line 601
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v9, Landroid/graphics/Rect;->right:I

    if-lt v2, v3, :cond_2

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, v9, Landroid/graphics/Rect;->bottom:I

    if-ge v1, v2, :cond_1

    goto :goto_2

    .line 636
    :cond_1
    invoke-virtual {v9}, Landroid/graphics/Rect;->setEmpty()V

    .line 637
    iget-object v0, v7, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0, v9}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    :goto_2
    add-int v1, v0, p2

    .line 602
    iget v2, v9, Landroid/graphics/Rect;->right:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v13

    add-int v1, v12, p3

    .line 603
    iget v2, v9, Landroid/graphics/Rect;->bottom:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 605
    invoke-direct {v7, v0, v12, v13, v14}, Lme/panpf/sketch/zoom/block/BlockManager;->canLoad(IIII)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 606
    iget-object v1, v7, Lme/panpf/sketch/zoom/block/BlockManager;->blockPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lme/panpf/sketch/zoom/block/Block;

    .line 608
    iget-object v1, v15, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v12, v13, v14}, Landroid/graphics/Rect;->set(IIII)V

    move/from16 v6, p8

    .line 609
    iput v6, v15, Lme/panpf/sketch/zoom/block/Block;->inSampleSize:I

    .line 610
    iget-object v0, v7, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getZoomScale()F

    move-result v0

    iput v0, v15, Lme/panpf/sketch/zoom/block/Block;->scale:F

    .line 611
    iget-object v1, v15, Lme/panpf/sketch/zoom/block/Block;->srcRect:Landroid/graphics/Rect;

    iget-object v2, v15, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/zoom/block/BlockManager;->calculateSrcRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIFF)V

    .line 613
    iget-object v0, v7, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 614
    invoke-static {v10}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 616
    invoke-virtual/range {p9 .. p9}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 615
    const-string v1, "submit and refresh key. newDecodeRect=%s, block=%s"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 619
    :cond_3
    invoke-virtual {v15}, Lme/panpf/sketch/zoom/block/Block;->refreshKey()V

    .line 620
    iget-object v0, v7, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getBlockDecoder()Lme/panpf/sketch/zoom/block/BlockDecoder;

    move-result-object v0

    invoke-virtual {v0, v15}, Lme/panpf/sketch/zoom/block/BlockDecoder;->decodeBlock(Lme/panpf/sketch/zoom/block/Block;)V

    goto :goto_3

    .line 622
    :cond_4
    invoke-static {v10}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_5

    int-to-float v0, v0

    .line 624
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    int-to-float v1, v12

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    int-to-float v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    int-to-float v3, v14

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 623
    const-string v1, "repeated block. blockDrawRect=%d, %d, %d, %d"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_5
    :goto_3
    int-to-float v0, v13

    .line 628
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, v9, Landroid/graphics/Rect;->right:I

    if-lt v0, v1, :cond_6

    .line 629
    iget v0, v9, Landroid/graphics/Rect;->left:I

    move v2, v13

    move v1, v14

    move v12, v1

    goto/16 :goto_1

    :cond_6
    move v0, v13

    move v2, v0

    move v1, v14

    goto/16 :goto_1

    :cond_7
    return-void
.end method

.method private recycleBlocks(Ljava/util/List;Landroid/graphics/Rect;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lme/panpf/sketch/zoom/block/Block;",
            ">;",
            "Landroid/graphics/Rect;",
            ")V"
        }
    .end annotation

    .line 568
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 569
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 570
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/zoom/block/Block;

    .line 573
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/BlockDisplayer;->getZoomScale()F

    move-result v1

    iget v2, v0, Lme/panpf/sketch/zoom/block/Block;->scale:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_1

    iget-object v1, v0, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    invoke-static {v1, p2}, Lme/panpf/sketch/util/SketchUtils;->isCross(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 574
    :cond_1
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/Block;->isEmpty()Z

    move-result v1

    const-string v2, "BlockManager"

    const v3, 0x100002

    if-nez v1, :cond_3

    .line 575
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 576
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "recycle block. block=%s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 578
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 579
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/zoom/block/Block;->clean(Lme/panpf/sketch/cache/BitmapPool;)V

    .line 580
    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1, v0}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    goto :goto_0

    .line 582
    :cond_3
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 583
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "recycle loading block and refresh key. block=%s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 585
    :cond_4
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/Block;->refreshKey()V

    .line 586
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_5
    return-void
.end method


# virtual methods
.method public clean(Ljava/lang/String;)V
    .locals 4

    .line 671
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/zoom/block/Block;

    .line 672
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/block/Block;->refreshKey()V

    .line 673
    iget-object v2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-virtual {v1, v2}, Lme/panpf/sketch/zoom/block/Block;->clean(Lme/panpf/sketch/cache/BitmapPool;)V

    .line 674
    iget-object v2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v2, v1}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    const v2, 0x100002

    .line 675
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 676
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "BlockManager"

    const-string v3, "clean block and refresh key. %s. block=%s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 679
    :cond_1
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 680
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->visibleRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 681
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->drawRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 682
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->drawSrcRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 683
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 684
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->decodeSrcRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    return-void
.end method

.method public decodeCompleted(Lme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V
    .locals 8

    const v0, 0x100002

    .line 642
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 643
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap$Config;->name()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_0

    :cond_0
    move-object v6, v1

    .line 645
    :goto_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object p3, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object p3

    .line 644
    const-string v0, "BlockManager"

    const-string v2, "decode completed. useTime=%dms, block=%s, bitmap=%dx%d(%s), blocks=%d"

    invoke-static {v0, v2, p3}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 648
    :cond_1
    iput-object p2, p1, Lme/panpf/sketch/zoom/block/Block;->bitmap:Landroid/graphics/Bitmap;

    .line 649
    iget-object p3, p1, Lme/panpf/sketch/zoom/block/Block;->bitmapDrawSrcRect:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    const/4 v2, 0x0

    invoke-virtual {p3, v2, v2, v0, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 650
    iput-object v1, p1, Lme/panpf/sketch/zoom/block/Block;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    .line 652
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->invalidateView()V

    .line 654
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->getOnBlockChangedListener()Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 656
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-interface {p1, p2}, Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;->onBlockChanged(Lme/panpf/sketch/zoom/BlockDisplayer;)V

    :cond_2
    return-void
.end method

.method public decodeError(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V
    .locals 2

    .line 662
    invoke-virtual {p2}, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;->getCauseMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p2, v0, v1}, [Ljava/lang/Object;

    move-result-object p2

    .line 661
    const-string v0, "BlockManager"

    const-string v1, "decode failed. %s. block=%s, blocks=%d"

    invoke-static {v0, v1, p2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 664
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 666
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-virtual {p1, p2}, Lme/panpf/sketch/zoom/block/Block;->clean(Lme/panpf/sketch/cache/BitmapPool;)V

    .line 667
    iget-object p2, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {p2, p1}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    return-void
.end method

.method public getAllocationByteCount()J
    .locals 5

    .line 688
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 693
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lme/panpf/sketch/zoom/block/Block;

    .line 694
    invoke-virtual {v3}, Lme/panpf/sketch/zoom/block/Block;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 695
    iget-object v3, v3, Lme/panpf/sketch/zoom/block/Block;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    goto :goto_0

    :cond_2
    :goto_1
    return-wide v1
.end method

.method public recycle(Ljava/lang/String;)V
    .locals 0

    .line 702
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/block/BlockManager;->clean(Ljava/lang/String;)V

    .line 703
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->blockPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {p1}, Lme/panpf/sketch/util/ObjectPool;->clear()V

    .line 704
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {p1}, Lme/panpf/sketch/util/ObjectPool;->clear()V

    return-void
.end method

.method public update(Landroid/graphics/Rect;Lme/panpf/sketch/zoom/Size;Lme/panpf/sketch/zoom/Size;Landroid/graphics/Point;Z)V
    .locals 22

    move-object/from16 v10, p0

    move-object/from16 v7, p1

    move-object/from16 v0, p4

    .line 80
    const-string v11, "BlockManager"

    if-eqz p5, :cond_1

    const v0, 0x80002

    .line 81
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 82
    const-string v1, "zooming. newVisibleRect=%s, blocks=%d"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 89
    :cond_1
    iget-object v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->visibleRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v7}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v12, 0x100002

    if-eqz v1, :cond_3

    .line 90
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 92
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->visibleRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 91
    const-string v1, "visible rect no changed. update. newVisibleRect=%s, oldVisibleRect=%s"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_2
    return-void

    .line 96
    :cond_3
    iget-object v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->visibleRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v7}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 98
    iget v9, v0, Landroid/graphics/Point;->x:I

    .line 99
    iget v13, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v9

    .line 102
    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v14, v0, v1

    int-to-float v0, v13

    .line 103
    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v15, v0, v1

    .line 106
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockBaseNumber:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    float-to-int v8, v0

    .line 107
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget v2, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockBaseNumber:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    div-float/2addr v0, v1

    float-to-int v6, v0

    .line 111
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/graphics/Rect;

    .line 112
    iget v0, v7, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v8

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Landroid/graphics/Rect;->left:I

    .line 113
    iget v0, v7, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v6

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Landroid/graphics/Rect;->top:I

    .line 114
    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v0

    iget v1, v7, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v5, Landroid/graphics/Rect;->right:I

    .line 115
    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v0

    iget v1, v7, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v5, Landroid/graphics/Rect;->bottom:I

    .line 117
    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 118
    invoke-virtual {v5}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "newDrawRect is empty. %s"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 123
    :cond_4
    iget v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockBaseNumber:I

    add-int/lit8 v0, v0, 0x1

    .line 124
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v1

    div-int v16, v1, v0

    .line 125
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v1

    div-int v17, v1, v0

    if-lez v16, :cond_11

    if-gtz v17, :cond_5

    goto/16 :goto_4

    .line 133
    :cond_5
    iget v1, v5, Landroid/graphics/Rect;->right:I

    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 134
    iget v1, v5, Landroid/graphics/Rect;->left:I

    mul-int v2, v0, v16

    add-int/2addr v1, v2

    iput v1, v5, Landroid/graphics/Rect;->right:I

    goto :goto_0

    .line 135
    :cond_6
    iget v1, v5, Landroid/graphics/Rect;->left:I

    if-lez v1, :cond_7

    .line 136
    iget v1, v5, Landroid/graphics/Rect;->right:I

    mul-int v2, v0, v16

    sub-int/2addr v1, v2

    iput v1, v5, Landroid/graphics/Rect;->left:I

    .line 138
    :cond_7
    :goto_0
    iget v1, v5, Landroid/graphics/Rect;->bottom:I

    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 139
    iget v1, v5, Landroid/graphics/Rect;->top:I

    mul-int v0, v0, v17

    add-int/2addr v1, v0

    iput v1, v5, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    .line 140
    :cond_8
    iget v1, v5, Landroid/graphics/Rect;->top:I

    if-lez v1, :cond_9

    .line 141
    iget v1, v5, Landroid/graphics/Rect;->bottom:I

    mul-int v0, v0, v17

    sub-int/2addr v1, v0

    iput v1, v5, Landroid/graphics/Rect;->top:I

    .line 144
    :cond_9
    :goto_1
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object v1, v4

    move-object v2, v5

    move v3, v9

    move-object/from16 p4, v4

    move v4, v13

    move-object/from16 p5, v5

    move v5, v14

    move/from16 v18, v6

    move v6, v15

    .line 145
    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/zoom/block/BlockManager;->calculateSrcRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIFF)V

    .line 146
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v2

    invoke-virtual/range {p3 .. p3}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v3

    invoke-direct {v10, v0, v1, v2, v3}, Lme/panpf/sketch/zoom/block/BlockManager;->calculateInSampleSize(IIII)I

    move-result v19

    .line 148
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 150
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v3

    .line 151
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getZoomScale()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getLastZoomScale()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    .line 149
    const-string v1, "update start. newVisibleRect=%s, newDrawRect=%s, oldDecodeRect=%s, inSampleSize=%d, scale=%s, lastScale=%s, blocks=%d"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 155
    :cond_a
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/graphics/Rect;

    .line 157
    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v20

    invoke-virtual/range {p2 .. p2}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v21

    move-object/from16 v0, p0

    move-object v1, v7

    move-object/from16 v2, p5

    move v3, v8

    move/from16 v4, v18

    move/from16 v5, v16

    move/from16 v6, v17

    move-object v8, v7

    move/from16 v7, v20

    move-object/from16 p1, v8

    move/from16 v8, v21

    .line 156
    invoke-direct/range {v0 .. v8}, Lme/panpf/sketch/zoom/block/BlockManager;->calculateBlocksDecodeRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIIIII)V

    .line 159
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object v1, v8

    move-object/from16 v2, p1

    move v3, v9

    move v4, v13

    move v5, v14

    move v6, v15

    .line 160
    invoke-direct/range {v0 .. v6}, Lme/panpf/sketch/zoom/block/BlockManager;->calculateSrcRect(Landroid/graphics/Rect;Landroid/graphics/Rect;IIFF)V

    .line 163
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 165
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    move-object/from16 v7, p1

    invoke-virtual {v7, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 168
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-direct {v10, v0, v7}, Lme/panpf/sketch/zoom/block/BlockManager;->recycleBlocks(Ljava/util/List;Landroid/graphics/Rect;)V

    .line 171
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-direct {v10, v7, v0}, Lme/panpf/sketch/zoom/block/BlockManager;->findEmptyRect(Landroid/graphics/Rect;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 172
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_b

    move-object/from16 v0, p0

    move/from16 v2, v16

    move/from16 v3, v17

    move v4, v9

    move v5, v13

    move v6, v14

    move-object v13, v7

    move v7, v15

    move-object v14, v8

    move/from16 v8, v19

    move-object v9, v13

    .line 173
    invoke-direct/range {v0 .. v9}, Lme/panpf/sketch/zoom/block/BlockManager;->loadBlocks(Ljava/util/List;IIIIFFILandroid/graphics/Rect;)V

    goto :goto_2

    :cond_b
    move-object v13, v7

    move-object v14, v8

    .line 176
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 177
    const-string v0, "not found empty rect"

    invoke-static {v11, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :cond_c
    :goto_2
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getOnBlockChangedListener()Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 183
    iget-object v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-interface {v0, v1}, Lme/panpf/sketch/zoom/BlockDisplayer$OnBlockChangedListener;->onBlockChanged(Lme/panpf/sketch/zoom/BlockDisplayer;)V

    .line 186
    :cond_d
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 188
    invoke-virtual {v13}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v10, Lme/panpf/sketch/zoom/block/BlockManager;->blockList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 187
    const-string v1, "update finished, newDecodeRect=%s, blocks=%d"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_3

    :cond_e
    move-object v13, v7

    move-object v14, v8

    .line 191
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 192
    const-string v0, "update finished draw rect no change"

    invoke-static {v11, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_f
    move-object/from16 v13, p1

    move-object v14, v8

    .line 196
    invoke-static {v12}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 198
    invoke-virtual {v13}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 197
    const-string v1, "update finished. final draw rect is empty. newDecodeRect=%s"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 202
    :cond_10
    :goto_3
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->drawRect:Landroid/graphics/Rect;

    move-object/from16 v1, p5

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 203
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->drawSrcRect:Landroid/graphics/Rect;

    move-object/from16 v2, p4

    invoke-virtual {v0, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 204
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->decodeRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v13}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 205
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->decodeSrcRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v14}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 207
    invoke-virtual {v1}, Landroid/graphics/Rect;->setEmpty()V

    .line 208
    invoke-virtual {v2}, Landroid/graphics/Rect;->setEmpty()V

    .line 209
    invoke-virtual {v13}, Landroid/graphics/Rect;->setEmpty()V

    .line 210
    invoke-virtual {v14}, Landroid/graphics/Rect;->setEmpty()V

    .line 212
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    .line 213
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    .line 214
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0, v13}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    .line 215
    iget-object v0, v10, Lme/panpf/sketch/zoom/block/BlockManager;->rectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0, v14}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    return-void

    .line 128
    :cond_11
    :goto_4
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "blockWidth or blockHeight exception. %dx%d"

    invoke-static {v11, v1, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method
