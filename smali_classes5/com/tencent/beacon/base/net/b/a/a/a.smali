.class public Lcom/tencent/beacon/base/net/b/a/a/a;
.super Lcom/tencent/beacon/base/net/b/a/a/b;
.source "BinTree.java"


# static fields
.field private static final l:[I


# instance fields
.field m:I

.field n:I

.field o:I

.field p:[I

.field q:[I

.field r:I

.field s:I

.field t:I

.field u:Z

.field v:I

.field w:I

.field x:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/16 v0, 0x100

    .line 1
    new-array v1, v0, [I

    sput-object v1, Lcom/tencent/beacon/base/net/b/a/a/a;->l:[I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    move v3, v1

    move v4, v2

    :goto_1
    const/16 v5, 0x8

    if-ge v3, v5, :cond_1

    and-int/lit8 v5, v4, 0x1

    ushr-int/lit8 v4, v4, 0x1

    if-eqz v5, :cond_0

    const v5, -0x12477ce0

    xor-int/2addr v4, v5

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2
    :cond_1
    sget-object v3, Lcom/tencent/beacon/base/net/b/a/a/a;->l:[I

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/tencent/beacon/base/net/b/a/a/b;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    const/16 v1, 0xff

    .line 3
    iput v1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->r:I

    .line 4
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->t:I

    const/4 v1, 0x1

    .line 5
    iput-boolean v1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->u:Z

    .line 6
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->v:I

    const/4 v0, 0x4

    .line 7
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->w:I

    const v0, 0x10400

    .line 8
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    return-void
.end method


# virtual methods
.method public a([I)I
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 12
    iget v1, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->o:I

    add-int v3, v1, v2

    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->k:I

    const/4 v5, 0x0

    if-gt v3, v4, :cond_0

    goto :goto_0

    :cond_0
    sub-int v2, v4, v1

    .line 13
    iget v1, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->w:I

    if-ge v2, v1, :cond_1

    .line 14
    invoke-virtual/range {p0 .. p0}, Lcom/tencent/beacon/base/net/b/a/a/a;->e()V

    return v5

    .line 15
    :cond_1
    :goto_0
    iget v1, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    iget v3, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    if-le v1, v3, :cond_2

    sub-int/2addr v1, v3

    goto :goto_1

    :cond_2
    move v1, v5

    .line 16
    :goto_1
    iget v3, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    add-int/2addr v3, v4

    .line 17
    iget-boolean v4, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->u:Z

    if-eqz v4, :cond_3

    .line 18
    sget-object v4, Lcom/tencent/beacon/base/net/b/a/a/a;->l:[I

    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    aget-byte v7, v6, v3

    and-int/lit16 v7, v7, 0xff

    aget v7, v4, v7

    add-int/lit8 v8, v3, 0x1

    aget-byte v8, v6, v8

    and-int/lit16 v8, v8, 0xff

    xor-int/2addr v7, v8

    and-int/lit16 v8, v7, 0x3ff

    add-int/lit8 v9, v3, 0x2

    .line 19
    aget-byte v9, v6, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    xor-int/2addr v7, v9

    const v9, 0xffff

    and-int/2addr v9, v7

    add-int/lit8 v10, v3, 0x3

    .line 20
    aget-byte v6, v6, v10

    and-int/lit16 v6, v6, 0xff

    aget v4, v4, v6

    shl-int/lit8 v4, v4, 0x5

    xor-int/2addr v4, v7

    iget v6, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->s:I

    and-int/2addr v4, v6

    goto :goto_2

    .line 21
    :cond_3
    iget-object v4, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    aget-byte v6, v4, v3

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v3, 0x1

    aget-byte v4, v4, v7

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    xor-int/2addr v4, v6

    move v8, v5

    move v9, v8

    .line 22
    :goto_2
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    add-int/2addr v7, v4

    aget v7, v6, v7

    .line 23
    iget-boolean v10, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->u:Z

    const/4 v11, 0x1

    if-eqz v10, :cond_7

    .line 24
    aget v10, v6, v8

    add-int/lit16 v9, v9, 0x400

    .line 25
    aget v12, v6, v9

    .line 26
    iget v13, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    aput v13, v6, v8

    .line 27
    aput v13, v6, v9

    const/4 v6, 0x2

    if-le v10, v1, :cond_4

    .line 28
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    add-int/2addr v9, v10

    aget-byte v9, v8, v9

    aget-byte v8, v8, v3

    if-ne v9, v8, :cond_4

    .line 29
    aput v6, p1, v5

    sub-int/2addr v13, v10

    sub-int/2addr v13, v11

    .line 30
    aput v13, p1, v11

    move v8, v6

    move v9, v8

    goto :goto_3

    :cond_4
    move v8, v5

    move v9, v11

    :goto_3
    if-le v12, v1, :cond_6

    .line 31
    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    iget v14, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    add-int/2addr v14, v12

    aget-byte v14, v13, v14

    aget-byte v13, v13, v3

    if-ne v14, v13, :cond_6

    if-ne v12, v10, :cond_5

    add-int/lit8 v8, v8, -0x2

    :cond_5
    add-int/lit8 v9, v8, 0x1

    const/4 v10, 0x3

    .line 32
    aput v10, p1, v8

    add-int/2addr v8, v6

    .line 33
    iget v6, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    sub-int/2addr v6, v12

    sub-int/2addr v6, v11

    aput v6, p1, v9

    move v9, v10

    move v10, v12

    :cond_6
    if-eqz v8, :cond_8

    if-ne v10, v7, :cond_8

    add-int/lit8 v8, v8, -0x2

    goto :goto_4

    :cond_7
    move v8, v5

    :goto_4
    move v9, v11

    .line 34
    :cond_8
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    iget v10, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    add-int/2addr v10, v4

    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    aput v4, v6, v10

    .line 35
    iget v6, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    shl-int/2addr v6, v11

    add-int/lit8 v10, v6, 0x1

    .line 36
    iget v12, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->v:I

    if-eqz v12, :cond_9

    if-le v7, v1, :cond_9

    .line 37
    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    iget v14, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    add-int/2addr v14, v7

    add-int/2addr v14, v12

    aget-byte v14, v13, v14

    add-int v15, v3, v12

    aget-byte v13, v13, v15

    if-eq v14, v13, :cond_9

    add-int/lit8 v9, v8, 0x1

    .line 38
    aput v12, p1, v8

    add-int/lit8 v8, v8, 0x2

    sub-int/2addr v4, v7

    sub-int/2addr v4, v11

    .line 39
    aput v4, p1, v9

    move v9, v12

    .line 40
    :cond_9
    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->r:I

    move v13, v12

    :goto_5
    if-le v7, v1, :cond_12

    add-int/lit8 v14, v4, -0x1

    if-nez v4, :cond_a

    goto/16 :goto_b

    .line 41
    :cond_a
    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    sub-int/2addr v4, v7

    .line 42
    iget v15, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    if-gt v4, v15, :cond_b

    sub-int/2addr v15, v4

    goto :goto_6

    :cond_b
    sub-int/2addr v15, v4

    .line 43
    iget v5, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    add-int/2addr v15, v5

    :goto_6
    shl-int/lit8 v5, v15, 0x1

    .line 44
    iget v15, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    add-int/2addr v15, v7

    .line 45
    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 46
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    add-int v17, v15, v16

    move/from16 v18, v1

    aget-byte v1, v11, v17

    add-int v17, v3, v16

    aget-byte v11, v11, v17

    if-ne v1, v11, :cond_10

    :goto_7
    const/4 v1, 0x1

    add-int/lit8 v11, v16, 0x1

    if-eq v11, v2, :cond_d

    .line 47
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    add-int v16, v15, v11

    move/from16 v17, v12

    aget-byte v12, v1, v16

    add-int v16, v3, v11

    aget-byte v1, v1, v16

    if-eq v12, v1, :cond_c

    goto :goto_8

    :cond_c
    move/from16 v16, v11

    move/from16 v12, v17

    goto :goto_7

    :cond_d
    move/from16 v17, v12

    :goto_8
    if-ge v9, v11, :cond_f

    add-int/lit8 v1, v8, 0x1

    .line 48
    aput v11, p1, v8

    add-int/lit8 v8, v8, 0x2

    add-int/lit8 v4, v4, -0x1

    .line 49
    aput v4, p1, v1

    if-ne v11, v2, :cond_e

    .line 50
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    aget v2, v1, v5

    aput v2, v1, v6

    const/4 v4, 0x1

    add-int/2addr v5, v4

    .line 51
    aget v2, v1, v5

    aput v2, v1, v10

    goto :goto_c

    :cond_e
    const/4 v4, 0x1

    move v9, v11

    move/from16 v16, v9

    goto :goto_9

    :cond_f
    const/4 v4, 0x1

    move/from16 v16, v11

    goto :goto_9

    :cond_10
    move/from16 v17, v12

    const/4 v4, 0x1

    .line 52
    :goto_9
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    add-int v15, v15, v16

    aget-byte v11, v1, v15

    and-int/lit16 v11, v11, 0xff

    add-int v12, v3, v16

    aget-byte v1, v1, v12

    and-int/lit16 v1, v1, 0xff

    if-ge v11, v1, :cond_11

    .line 53
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    aput v7, v1, v6

    add-int/lit8 v5, v5, 0x1

    .line 54
    aget v1, v1, v5

    move v7, v1

    move v6, v5

    move/from16 v13, v16

    move/from16 v12, v17

    goto :goto_a

    .line 55
    :cond_11
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    aput v7, v1, v10

    .line 56
    aget v1, v1, v5

    move v7, v1

    move v10, v5

    move/from16 v12, v16

    :goto_a
    move v11, v4

    move v4, v14

    move/from16 v1, v18

    const/4 v5, 0x0

    goto/16 :goto_5

    .line 57
    :cond_12
    :goto_b
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    const/4 v2, 0x0

    aput v2, v1, v6

    aput v2, v1, v10

    .line 58
    :goto_c
    invoke-virtual/range {p0 .. p0}, Lcom/tencent/beacon/base/net/b/a/a/a;->e()V

    return v8
.end method

.method a([III)V
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 59
    aget v2, p1, v1

    if-gt v2, p3, :cond_0

    move v2, v0

    goto :goto_1

    :cond_0
    sub-int/2addr v2, p3

    .line 60
    :goto_1
    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(IIII)Z
    .locals 1

    const v0, 0x3ffffeff    # 1.9999694f

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    shr-int/lit8 v0, p3, 0x1

    add-int/lit8 v0, v0, 0x10

    .line 1
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->r:I

    add-int/2addr p2, p1

    add-int v0, p2, p3

    add-int/2addr v0, p4

    .line 2
    div-int/lit8 v0, v0, 0x2

    add-int/lit16 v0, v0, 0x100

    add-int/2addr p4, p3

    .line 3
    invoke-super {p0, p2, p4, v0}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(III)V

    .line 4
    iput p3, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->o:I

    add-int/lit8 p2, p1, 0x1

    .line 5
    iget p3, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    if-eq p3, p2, :cond_1

    .line 6
    iput p2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    mul-int/lit8 p2, p2, 0x2

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    .line 7
    :cond_1
    iget-boolean p2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->u:Z

    const/4 p3, 0x1

    if-eqz p2, :cond_3

    sub-int/2addr p1, p3

    shr-int/lit8 p2, p1, 0x1

    or-int/2addr p1, p2

    shr-int/lit8 p2, p1, 0x2

    or-int/2addr p1, p2

    shr-int/lit8 p2, p1, 0x4

    or-int/2addr p1, p2

    shr-int/lit8 p2, p1, 0x8

    or-int/2addr p1, p2

    shr-int/2addr p1, p3

    const p2, 0xffff

    or-int/2addr p1, p2

    const/high16 p2, 0x1000000

    if-le p1, p2, :cond_2

    shr-int/lit8 p1, p1, 0x1

    .line 8
    :cond_2
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->s:I

    add-int/2addr p1, p3

    .line 9
    iget p2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    add-int/2addr p1, p2

    goto :goto_0

    :cond_3
    const/high16 p1, 0x10000

    .line 10
    :goto_0
    iget p2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->t:I

    if-eq p1, p2, :cond_4

    .line 11
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->t:I

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    :cond_4
    return p3
.end method

.method public c()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    invoke-super {p0}, Lcom/tencent/beacon/base/net/b/a/a/b;->c()V

    const/4 v0, 0x0

    move v1, v0

    .line 10
    :goto_0
    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->t:I

    if-ge v1, v2, :cond_0

    .line 11
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 12
    :cond_0
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    const/4 v0, -0x1

    .line 13
    invoke-virtual {p0, v0}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(I)V

    return-void
.end method

.method public c(I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x2

    if-le p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 1
    :goto_0
    iput-boolean p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->u:Z

    if-eqz p1, :cond_1

    .line 3
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->v:I

    const/4 p1, 0x4

    .line 4
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->w:I

    const p1, 0x10400

    .line 5
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    goto :goto_1

    .line 6
    :cond_1
    iput v1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->v:I

    const/4 p1, 0x3

    .line 7
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->w:I

    .line 8
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    :goto_1
    return-void
.end method

.method public d(I)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 1
    :cond_0
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    iget v3, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->o:I

    add-int v4, v2, v3

    iget v5, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->k:I

    if-gt v4, v5, :cond_1

    goto :goto_0

    :cond_1
    sub-int v3, v5, v2

    .line 2
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->w:I

    if-ge v3, v2, :cond_2

    .line 3
    invoke-virtual/range {p0 .. p0}, Lcom/tencent/beacon/base/net/b/a/a/a;->e()V

    goto/16 :goto_8

    .line 4
    :cond_2
    :goto_0
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    if-le v2, v4, :cond_3

    sub-int/2addr v2, v4

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 5
    :goto_1
    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    iget v6, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    add-int/2addr v4, v6

    .line 6
    iget-boolean v7, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->u:Z

    if-eqz v7, :cond_4

    .line 7
    sget-object v7, Lcom/tencent/beacon/base/net/b/a/a/a;->l:[I

    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    aget-byte v9, v8, v4

    and-int/lit16 v9, v9, 0xff

    aget v9, v7, v9

    add-int/lit8 v10, v4, 0x1

    aget-byte v10, v8, v10

    and-int/lit16 v10, v10, 0xff

    xor-int/2addr v9, v10

    and-int/lit16 v10, v9, 0x3ff

    .line 8
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    aput v6, v11, v10

    add-int/lit8 v10, v4, 0x2

    .line 9
    aget-byte v10, v8, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    xor-int/2addr v9, v10

    const v10, 0xffff

    and-int/2addr v10, v9

    add-int/lit16 v10, v10, 0x400

    .line 10
    aput v6, v11, v10

    add-int/lit8 v6, v4, 0x3

    .line 11
    aget-byte v6, v8, v6

    and-int/lit16 v6, v6, 0xff

    aget v6, v7, v6

    shl-int/lit8 v6, v6, 0x5

    xor-int/2addr v6, v9

    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->s:I

    and-int/2addr v6, v7

    goto :goto_2

    .line 12
    :cond_4
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    aget-byte v7, v6, v4

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v8, v4, 0x1

    aget-byte v6, v6, v8

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    xor-int/2addr v6, v7

    .line 13
    :goto_2
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    iget v8, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->x:I

    add-int/2addr v8, v6

    aget v6, v7, v8

    .line 14
    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    aput v9, v7, v8

    .line 15
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    shl-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v7, 0x1

    .line 16
    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->v:I

    .line 17
    iget v10, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->r:I

    move v11, v10

    move v10, v9

    :goto_3
    if-le v6, v2, :cond_b

    add-int/lit8 v12, v11, -0x1

    if-nez v11, :cond_5

    goto/16 :goto_6

    .line 18
    :cond_5
    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    sub-int/2addr v11, v6

    .line 19
    iget v13, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    if-gt v11, v13, :cond_6

    sub-int/2addr v13, v11

    goto :goto_4

    :cond_6
    sub-int/2addr v13, v11

    .line 20
    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    add-int/2addr v13, v11

    :goto_4
    shl-int/lit8 v11, v13, 0x1

    .line 21
    iget v13, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->f:I

    add-int/2addr v13, v6

    .line 22
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 23
    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    add-int v16, v13, v14

    aget-byte v5, v15, v16

    add-int v16, v4, v14

    aget-byte v15, v15, v16

    if-ne v5, v15, :cond_9

    :cond_7
    add-int/lit8 v14, v14, 0x1

    if-eq v14, v3, :cond_8

    .line 24
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    add-int v15, v13, v14

    aget-byte v15, v5, v15

    add-int v16, v4, v14

    aget-byte v5, v5, v16

    if-eq v15, v5, :cond_7

    :cond_8
    if-ne v14, v3, :cond_9

    .line 25
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    aget v3, v2, v11

    aput v3, v2, v7

    add-int/lit8 v11, v11, 0x1

    .line 26
    aget v3, v2, v11

    aput v3, v2, v8

    goto :goto_7

    .line 27
    :cond_9
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/a/b;->a:[B

    add-int/2addr v13, v14

    aget-byte v13, v5, v13

    and-int/lit16 v13, v13, 0xff

    add-int v15, v4, v14

    aget-byte v5, v5, v15

    and-int/lit16 v5, v5, 0xff

    if-ge v13, v5, :cond_a

    .line 28
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    aput v6, v5, v7

    add-int/lit8 v11, v11, 0x1

    .line 29
    aget v5, v5, v11

    move v6, v5

    move v7, v11

    move v10, v14

    goto :goto_5

    .line 30
    :cond_a
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    aput v6, v5, v8

    .line 31
    aget v5, v5, v11

    move v6, v5

    move v8, v11

    move v9, v14

    :goto_5
    move v11, v12

    goto :goto_3

    .line 32
    :cond_b
    :goto_6
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    const/4 v3, 0x0

    aput v3, v2, v7

    aput v3, v2, v8

    .line 33
    :goto_7
    invoke-virtual/range {p0 .. p0}, Lcom/tencent/beacon/base/net/b/a/a/a;->e()V

    :goto_8
    add-int/lit8 v1, v1, -0x1

    if-nez v1, :cond_0

    return-void
.end method

.method public e()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->m:I

    .line 3
    :cond_0
    invoke-super {p0}, Lcom/tencent/beacon/base/net/b/a/a/b;->e()V

    .line 4
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    const v1, 0x3fffffff    # 1.9999999f

    if-ne v0, v1, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/a/a;->h()V

    :cond_1
    return-void
.end method

.method h()V
    .locals 3

    .line 1
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/a/b;->h:I

    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->n:I

    sub-int/2addr v0, v1

    .line 2
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->p:[I

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v2, v1, v0}, Lcom/tencent/beacon/base/net/b/a/a/a;->a([III)V

    .line 3
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->q:[I

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/a/a;->t:I

    invoke-virtual {p0, v1, v2, v0}, Lcom/tencent/beacon/base/net/b/a/a/a;->a([III)V

    .line 4
    invoke-virtual {p0, v0}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(I)V

    return-void
.end method
