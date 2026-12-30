.class public Lcom/tencent/beacon/base/net/b/a/b/c;
.super Ljava/lang/Object;
.source "Encoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/beacon/base/net/b/a/b/c$d;,
        Lcom/tencent/beacon/base/net/b/a/b/c$b;,
        Lcom/tencent/beacon/base/net/b/a/b/c$a;,
        Lcom/tencent/beacon/base/net/b/a/b/c$c;
    }
.end annotation


# static fields
.field static a:[B


# instance fields
.field A:Z

.field B:[I

.field C:[I

.field D:[I

.field E:I

.field F:I

.field G:I

.field H:I

.field I:I

.field J:I

.field K:I

.field L:I

.field M:I

.field N:J

.field O:Z

.field P:Ljava/io/InputStream;

.field Q:I

.field R:Z

.field S:Z

.field T:[I

.field U:[I

.field V:I

.field W:[J

.field X:[J

.field Y:[Z

.field Z:[B

.field aa:[I

.field b:I

.field ba:I

.field c:B

.field d:[I

.field e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

.field f:Lcom/tencent/beacon/base/net/b/a/a/a;

.field g:Lcom/tencent/beacon/base/net/b/a/c/d;

.field h:[S

.field i:[S

.field j:[S

.field k:[S

.field l:[S

.field m:[S

.field n:[Lcom/tencent/beacon/base/net/b/a/c/b;

.field o:[S

.field p:Lcom/tencent/beacon/base/net/b/a/c/b;

.field q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

.field r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

.field s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

.field t:[I

.field u:I

.field v:I

.field w:I

.field x:I

.field y:I

.field z:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0x800

    .line 1
    new-array v0, v0, [B

    sput-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    const/4 v1, 0x0

    .line 2
    aput-byte v1, v0, v1

    const/4 v2, 0x1

    .line 3
    aput-byte v2, v0, v2

    const/4 v0, 0x2

    move v3, v0

    :goto_0
    const/16 v4, 0x16

    if-ge v0, v4, :cond_1

    shr-int/lit8 v4, v0, 0x1

    sub-int/2addr v4, v2

    shl-int v4, v2, v4

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_0

    .line 4
    sget-object v6, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    int-to-byte v7, v0

    aput-byte v7, v6, v3

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Lcom/tencent/beacon/base/net/b/a/b/a;->a()I

    move-result v0

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    const/4 v0, 0x4

    .line 3
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    const/16 v1, 0x1000

    .line 4
    new-array v2, v1, [Lcom/tencent/beacon/base/net/b/a/b/c$d;

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    const/4 v2, 0x0

    .line 5
    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    .line 6
    new-instance v2, Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-direct {v2}, Lcom/tencent/beacon/base/net/b/a/c/d;-><init>()V

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    const/16 v2, 0xc0

    .line 7
    new-array v3, v2, [S

    iput-object v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    const/16 v3, 0xc

    .line 8
    new-array v4, v3, [S

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    .line 9
    new-array v4, v3, [S

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    .line 10
    new-array v4, v3, [S

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->k:[S

    .line 11
    new-array v3, v3, [S

    iput-object v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->l:[S

    .line 12
    new-array v2, v2, [S

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->m:[S

    .line 13
    new-array v2, v0, [Lcom/tencent/beacon/base/net/b/a/c/b;

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->n:[Lcom/tencent/beacon/base/net/b/a/c/b;

    const/16 v2, 0x72

    .line 14
    new-array v2, v2, [S

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->o:[S

    .line 15
    new-instance v2, Lcom/tencent/beacon/base/net/b/a/c/b;

    invoke-direct {v2, v0}, Lcom/tencent/beacon/base/net/b/a/c/b;-><init>(I)V

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->p:Lcom/tencent/beacon/base/net/b/a/c/b;

    .line 16
    new-instance v2, Lcom/tencent/beacon/base/net/b/a/b/c$b;

    invoke-direct {v2, p0}, Lcom/tencent/beacon/base/net/b/a/b/c$b;-><init>(Lcom/tencent/beacon/base/net/b/a/b/c;)V

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    .line 17
    new-instance v2, Lcom/tencent/beacon/base/net/b/a/b/c$b;

    invoke-direct {v2, p0}, Lcom/tencent/beacon/base/net/b/a/b/c$b;-><init>(Lcom/tencent/beacon/base/net/b/a/b/c;)V

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    .line 18
    new-instance v2, Lcom/tencent/beacon/base/net/b/a/b/c$c;

    invoke-direct {v2, p0}, Lcom/tencent/beacon/base/net/b/a/b/c$c;-><init>(Lcom/tencent/beacon/base/net/b/a/b/c;)V

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    const/16 v2, 0x224

    .line 19
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    const/16 v2, 0x20

    .line 20
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    const/16 v2, 0x100

    .line 21
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->B:[I

    const/16 v2, 0x200

    .line 22
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->C:[I

    const/16 v2, 0x10

    .line 23
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->D:[I

    const/16 v2, 0x2c

    .line 24
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->F:I

    const/4 v2, 0x2

    .line 25
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    const/4 v2, 0x3

    .line 26
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    const/4 v3, 0x0

    .line 27
    iput v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->I:I

    .line 28
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->J:I

    const/high16 v2, 0x400000

    .line 29
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->K:I

    const/4 v2, -0x1

    .line 30
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->L:I

    .line 31
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->M:I

    const/4 v2, 0x1

    .line 32
    iput v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Q:I

    .line 33
    iput-boolean v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->R:Z

    .line 34
    iput-boolean v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->S:Z

    .line 35
    new-array v4, v0, [I

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    .line 36
    new-array v4, v0, [I

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    .line 37
    new-array v4, v2, [J

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->W:[J

    new-array v4, v2, [J

    iput-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->X:[J

    new-array v2, v2, [Z

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Y:[Z

    const/4 v2, 0x5

    .line 38
    new-array v2, v2, [B

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Z:[B

    const/16 v2, 0x80

    .line 39
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->aa:[I

    move v2, v3

    :goto_0
    if-ge v2, v1, :cond_0

    .line 40
    iget-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    new-instance v5, Lcom/tencent/beacon/base/net/b/a/b/c$d;

    invoke-direct {v5, p0}, Lcom/tencent/beacon/base/net/b/a/b/c$d;-><init>(Lcom/tencent/beacon/base/net/b/a/b/c;)V

    aput-object v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v3, v0, :cond_1

    .line 41
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->n:[Lcom/tencent/beacon/base/net/b/a/c/b;

    new-instance v2, Lcom/tencent/beacon/base/net/b/a/c/b;

    const/4 v4, 0x6

    invoke-direct {v2, v4}, Lcom/tencent/beacon/base/net/b/a/c/b;-><init>(I)V

    aput-object v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method static d(I)I
    .locals 1

    const/16 v0, 0x800

    if-ge p0, v0, :cond_0

    .line 1
    sget-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    aget-byte p0, v0, p0

    return p0

    :cond_0
    const/high16 v0, 0x200000

    if-ge p0, v0, :cond_1

    .line 2
    sget-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    shr-int/lit8 p0, p0, 0xa

    aget-byte p0, v0, p0

    add-int/lit8 p0, p0, 0x14

    return p0

    .line 3
    :cond_1
    sget-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    shr-int/lit8 p0, p0, 0x14

    aget-byte p0, v0, p0

    add-int/lit8 p0, p0, 0x28

    return p0
.end method

.method static e(I)I
    .locals 1

    const/high16 v0, 0x20000

    if-ge p0, v0, :cond_0

    .line 1
    sget-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    shr-int/lit8 p0, p0, 0x6

    aget-byte p0, v0, p0

    add-int/lit8 p0, p0, 0xc

    return p0

    :cond_0
    const/high16 v0, 0x8000000

    if-ge p0, v0, :cond_1

    .line 2
    sget-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    shr-int/lit8 p0, p0, 0x10

    aget-byte p0, v0, p0

    add-int/lit8 p0, p0, 0x20

    return p0

    .line 3
    :cond_1
    sget-object v0, Lcom/tencent/beacon/base/net/b/a/b/c;->a:[B

    shr-int/lit8 p0, p0, 0x1a

    aget-byte p0, v0, p0

    add-int/lit8 p0, p0, 0x34

    return p0
.end method


# virtual methods
.method a(I)I
    .locals 7

    .line 12
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->y:I

    .line 13
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v1, v0, p1

    iget v1, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 14
    aget-object v0, v0, p1

    iget v0, v0, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 15
    :goto_0
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v3, v2, p1

    iget-boolean v3, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 16
    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b()V

    .line 17
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v3, v2, v1

    add-int/lit8 v5, v1, -0x1

    iput v5, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 18
    aget-object v3, v2, p1

    iget-boolean v3, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c:Z

    if-eqz v3, :cond_0

    .line 19
    aget-object v3, v2, v5

    iput-boolean v4, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    .line 20
    aget-object v3, v2, v5

    aget-object v6, v2, p1

    iget v6, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->d:I

    iput v6, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 21
    aget-object v3, v2, v5

    aget-object v2, v2, p1

    iget v2, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->e:I

    iput v2, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 22
    :cond_0
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v3, v2, v1

    iget v3, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 23
    aget-object v5, v2, v1

    iget v5, v5, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 24
    aget-object v6, v2, v1

    iput v0, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 25
    aget-object v0, v2, v1

    iput p1, v0, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    if-gtz v1, :cond_1

    .line 26
    aget-object p1, v2, v4

    iget p1, p1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    .line 27
    aget-object p1, v2, v4

    iget p1, p1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->z:I

    return p1

    :cond_1
    move p1, v1

    move v0, v3

    move v1, v5

    goto :goto_0
.end method

.method a(II)I
    .locals 2

    .line 4
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    aget-short v0, v0, p1

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v0

    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->m:[S

    shl-int/lit8 p1, p1, 0x4

    add-int/2addr p1, p2

    aget-short p1, v1, p1

    .line 5
    invoke-static {p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result p1

    add-int/2addr v0, p1

    return v0
.end method

.method a(III)I
    .locals 3

    .line 8
    invoke-static {p2}, Lcom/tencent/beacon/base/net/b/a/b/a;->a(I)I

    move-result v0

    const/16 v1, 0x80

    if-ge p1, v1, :cond_0

    .line 9
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->C:[I

    mul-int/2addr v0, v1

    add-int/2addr v0, p1

    aget p1, v2, v0

    goto :goto_0

    .line 10
    :cond_0
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->B:[I

    shl-int/lit8 v0, v0, 0x6

    invoke-static {p1}, Lcom/tencent/beacon/base/net/b/a/b/c;->e(I)I

    move-result v2

    add-int/2addr v0, v2

    aget v0, v1, v0

    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->D:[I

    and-int/lit8 p1, p1, 0xf

    aget p1, v1, p1

    add-int/2addr p1, v0

    .line 11
    :goto_0
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    add-int/lit8 p2, p2, -0x2

    invoke-virtual {v0, p2, p3}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->a(II)I

    move-result p2

    add-int/2addr p1, p2

    return p1
.end method

.method a(IIII)I
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    add-int/lit8 p2, p2, -0x2

    invoke-virtual {v0, p2, p4}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->a(II)I

    move-result p2

    .line 7
    invoke-virtual {p0, p1, p3, p4}, Lcom/tencent/beacon/base/net/b/a/b/c;->b(III)I

    move-result p1

    add-int/2addr p2, p1

    return p2
.end method

.method a()V
    .locals 3

    .line 1
    invoke-static {}, Lcom/tencent/beacon/base/net/b/a/b/a;->a()I

    move-result v0

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    const/4 v0, 0x0

    .line 2
    iput-byte v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 3
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method a(Ljava/io/InputStream;Ljava/io/OutputStream;JJ)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->P:Ljava/io/InputStream;

    const/4 p1, 0x0

    .line 111
    iput-boolean p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->O:Z

    .line 112
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->b()V

    .line 113
    invoke-virtual {p0, p2}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(Ljava/io/OutputStream;)V

    .line 114
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->e()V

    .line 115
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->d()V

    .line 116
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->c()V

    .line 117
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->b(I)V

    .line 118
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    const/4 p3, 0x1

    shl-int p2, p3, p2

    invoke-virtual {p1, p2}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->d(I)V

    .line 119
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->b(I)V

    .line 120
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    shl-int p2, p3, p2

    invoke-virtual {p1, p2}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->d(I)V

    const-wide/16 p1, 0x0

    .line 121
    iput-wide p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    return-void
.end method

.method public a(Ljava/io/InputStream;Ljava/io/OutputStream;JJLcom/tencent/beacon/base/net/b/a/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 122
    iput-boolean v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->S:Z

    .line 123
    :try_start_0
    invoke-virtual/range {p0 .. p6}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(Ljava/io/InputStream;Ljava/io/OutputStream;JJ)V

    .line 124
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->W:[J

    iget-object p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->X:[J

    iget-object p3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Y:[Z

    invoke-virtual {p0, p1, p2, p3}, Lcom/tencent/beacon/base/net/b/a/b/c;->a([J[J[Z)V

    .line 125
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Y:[Z

    aget-boolean p1, p1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    .line 126
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->i()V

    return-void

    :cond_1
    if-eqz p7, :cond_0

    .line 127
    :try_start_1
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->W:[J

    aget-wide p2, p1, v0

    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->X:[J

    aget-wide p4, p1, v0

    invoke-interface {p7, p2, p3, p4, p5}, Lcom/tencent/beacon/base/net/b/a/a;->a(JJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 128
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->i()V

    .line 129
    throw p1
.end method

.method a(Ljava/io/OutputStream;)V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v0, p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method public a(Z)V
    .locals 0

    .line 130
    iput-boolean p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->R:Z

    return-void
.end method

.method public a([J[J[Z)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 29
    aput-wide v2, p1, v1

    .line 30
    aput-wide v2, p2, v1

    const/4 v4, 0x1

    .line 31
    aput-boolean v4, p3, v1

    .line 32
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->P:Ljava/io/InputStream;

    if-eqz v5, :cond_0

    .line 33
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v6, v5}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(Ljava/io/InputStream;)V

    .line 34
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v5}, Lcom/tencent/beacon/base/net/b/a/a/a;->c()V

    .line 35
    iput-boolean v4, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->S:Z

    const/4 v5, 0x0

    .line 36
    iput-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->P:Ljava/io/InputStream;

    .line 37
    :cond_0
    iget-boolean v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->O:Z

    if-eqz v5, :cond_1

    return-void

    .line 38
    :cond_1
    iput-boolean v4, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->O:Z

    .line 39
    iget-wide v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    cmp-long v2, v5, v2

    const/4 v3, 0x4

    if-nez v2, :cond_3

    .line 40
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/a/b;->b()I

    move-result v2

    if-nez v2, :cond_2

    .line 41
    iget-wide v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->b(I)V

    return-void

    .line 42
    :cond_2
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->f()I

    .line 43
    iget-wide v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v2, v7

    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v2, v7

    .line 44
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    shl-int/2addr v9, v3

    add-int/2addr v9, v2

    invoke-virtual {v7, v8, v9, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    .line 45
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v2}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v2

    iput v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    .line 46
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    rsub-int/lit8 v7, v7, 0x0

    invoke-virtual {v2, v7}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v2

    .line 47
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget-wide v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v8, v8

    iget-byte v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    invoke-virtual {v7, v8, v9}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(IB)Lcom/tencent/beacon/base/net/b/a/b/c$c$a;

    move-result-object v7

    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v7, v8, v2}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(Lcom/tencent/beacon/base/net/b/a/c/d;B)V

    .line 48
    iput-byte v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    .line 49
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    sub-int/2addr v2, v4

    iput v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    .line 50
    iget-wide v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    iput-wide v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    .line 51
    :cond_3
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/a/b;->b()I

    move-result v2

    if-nez v2, :cond_4

    .line 52
    iget-wide v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->b(I)V

    return-void

    .line 53
    :cond_4
    iget-wide v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v2, v7

    invoke-virtual {p0, v2}, Lcom/tencent/beacon/base/net/b/a/b/c;->c(I)I

    move-result v2

    .line 54
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    .line 55
    iget-wide v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v8, v8

    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v8, v9

    .line 56
    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    shl-int/2addr v9, v3

    add-int/2addr v9, v8

    if-ne v2, v4, :cond_6

    const/4 v10, -0x1

    if-ne v7, v10, :cond_6

    .line 57
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    invoke-virtual {v7, v8, v9, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    .line 58
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    rsub-int/lit8 v8, v8, 0x0

    invoke-virtual {v7, v8}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v7

    .line 59
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget-wide v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v9, v11

    iget-byte v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    invoke-virtual {v8, v9, v11}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(IB)Lcom/tencent/beacon/base/net/b/a/b/c$c$a;

    move-result-object v8

    .line 60
    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v9}, Lcom/tencent/beacon/base/net/b/a/b/a;->b(I)Z

    move-result v9

    if-nez v9, :cond_5

    .line 61
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aget v11, v11, v1

    sub-int/2addr v10, v11

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    sub-int/2addr v10, v11

    invoke-virtual {v9, v10}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v9

    .line 62
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v8, v10, v9, v7}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(Lcom/tencent/beacon/base/net/b/a/c/d;BB)V

    goto :goto_0

    .line 63
    :cond_5
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v8, v9, v7}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(Lcom/tencent/beacon/base/net/b/a/c/d;B)V

    .line 64
    :goto_0
    iput-byte v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    .line 65
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v7}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v7

    iput v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    goto/16 :goto_7

    .line 66
    :cond_6
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    invoke-virtual {v10, v11, v9, v4}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    if-ge v7, v3, :cond_c

    .line 67
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    iget v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v10, v11, v12, v4}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    if-nez v7, :cond_8

    .line 68
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    iget v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v10, v11, v12, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    if-ne v2, v4, :cond_7

    .line 69
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->m:[S

    invoke-virtual {v10, v11, v9, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    goto :goto_1

    .line 70
    :cond_7
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->m:[S

    invoke-virtual {v10, v11, v9, v4}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    goto :goto_1

    .line 71
    :cond_8
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v9, v10, v11, v4}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    if-ne v7, v4, :cond_9

    .line 72
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->k:[S

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v9, v10, v11, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    goto :goto_1

    .line 73
    :cond_9
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->k:[S

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v9, v10, v11, v4}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    .line 74
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->l:[S

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    add-int/lit8 v12, v7, -0x2

    invoke-virtual {v9, v10, v11, v12}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    :goto_1
    if-ne v2, v4, :cond_a

    .line 75
    iget v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v8}, Lcom/tencent/beacon/base/net/b/a/b/a;->f(I)I

    move-result v8

    iput v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    goto :goto_2

    .line 76
    :cond_a
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    add-int/lit8 v11, v2, -0x2

    invoke-virtual {v9, v10, v11, v8}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->a(Lcom/tencent/beacon/base/net/b/a/c/d;II)V

    .line 77
    iget v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v8}, Lcom/tencent/beacon/base/net/b/a/b/a;->e(I)I

    move-result v8

    iput v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    .line 78
    :goto_2
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aget v8, v8, v7

    if-eqz v7, :cond_10

    :goto_3
    if-lt v7, v4, :cond_b

    .line 79
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    add-int/lit8 v10, v7, -0x1

    aget v10, v9, v10

    aput v10, v9, v7

    add-int/lit8 v7, v7, -0x1

    goto :goto_3

    .line 80
    :cond_b
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aput v8, v7, v1

    goto/16 :goto_6

    .line 81
    :cond_c
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v9, v10, v11, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    .line 82
    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v9}, Lcom/tencent/beacon/base/net/b/a/b/a;->d(I)I

    move-result v9

    iput v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    .line 83
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    add-int/lit8 v11, v2, -0x2

    invoke-virtual {v9, v10, v11, v8}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->a(Lcom/tencent/beacon/base/net/b/a/c/d;II)V

    add-int/lit8 v7, v7, -0x4

    .line 84
    invoke-static {v7}, Lcom/tencent/beacon/base/net/b/a/b/c;->d(I)I

    move-result v8

    .line 85
    invoke-static {v2}, Lcom/tencent/beacon/base/net/b/a/b/a;->a(I)I

    move-result v9

    .line 86
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->n:[Lcom/tencent/beacon/base/net/b/a/c/b;

    aget-object v9, v10, v9

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v9, v10, v8}, Lcom/tencent/beacon/base/net/b/a/c/b;->a(Lcom/tencent/beacon/base/net/b/a/c/d;I)V

    if-lt v8, v3, :cond_e

    shr-int/lit8 v9, v8, 0x1

    add-int/lit8 v10, v9, -0x1

    and-int/lit8 v11, v8, 0x1

    or-int/lit8 v11, v11, 0x2

    shl-int/2addr v11, v10

    sub-int v12, v7, v11

    const/16 v13, 0xe

    if-ge v8, v13, :cond_d

    .line 87
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->o:[S

    sub-int/2addr v11, v8

    sub-int/2addr v11, v4

    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-static {v9, v11, v8, v10, v12}, Lcom/tencent/beacon/base/net/b/a/c/b;->a([SILcom/tencent/beacon/base/net/b/a/c/d;II)V

    goto :goto_4

    .line 88
    :cond_d
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    shr-int/lit8 v10, v12, 0x4

    add-int/lit8 v9, v9, -0x5

    invoke-virtual {v8, v10, v9}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(II)V

    .line 89
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->p:Lcom/tencent/beacon/base/net/b/a/c/b;

    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    and-int/lit8 v10, v12, 0xf

    invoke-virtual {v8, v9, v10}, Lcom/tencent/beacon/base/net/b/a/c/b;->b(Lcom/tencent/beacon/base/net/b/a/c/d;I)V

    .line 90
    iget v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->E:I

    add-int/2addr v8, v4

    iput v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->E:I

    :cond_e
    :goto_4
    const/4 v8, 0x3

    :goto_5
    if-lt v8, v4, :cond_f

    .line 91
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    add-int/lit8 v10, v8, -0x1

    aget v10, v9, v10

    aput v10, v9, v8

    add-int/lit8 v8, v8, -0x1

    goto :goto_5

    .line 92
    :cond_f
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aput v7, v8, v1

    .line 93
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->ba:I

    add-int/2addr v7, v4

    iput v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->ba:I

    .line 94
    :cond_10
    :goto_6
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    add-int/lit8 v8, v2, -0x1

    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    sub-int/2addr v8, v9

    invoke-virtual {v7, v8}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v7

    iput-byte v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    .line 95
    :goto_7
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    sub-int/2addr v7, v2

    iput v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    .line 96
    iget-wide v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    int-to-long v10, v2

    add-long/2addr v8, v10

    iput-wide v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    if-nez v7, :cond_4

    .line 98
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->ba:I

    const/16 v7, 0x80

    if-lt v2, v7, :cond_11

    .line 99
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->d()V

    .line 100
    :cond_11
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->E:I

    const/16 v7, 0x10

    if-lt v2, v7, :cond_12

    .line 101
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->c()V

    .line 102
    :cond_12
    iget-wide v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    aput-wide v7, p1, v1

    .line 103
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/c/d;->c()J

    move-result-wide v7

    aput-wide v7, p2, v1

    .line 104
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/a/b;->b()I

    move-result v2

    if-nez v2, :cond_13

    .line 105
    iget-wide v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    long-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->b(I)V

    return-void

    .line 106
    :cond_13
    iget-wide v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->N:J

    sub-long/2addr v7, v5

    const-wide/16 v9, 0x1000

    cmp-long v2, v7, v9

    if-ltz v2, :cond_4

    .line 107
    iput-boolean v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->O:Z

    .line 108
    aput-boolean v1, p3, v1

    return-void
.end method

.method b(III)I
    .locals 1

    if-nez p1, :cond_0

    .line 11
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    aget-short p1, p1, p2

    invoke-static {p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result p1

    .line 12
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->m:[S

    shl-int/lit8 p2, p2, 0x4

    add-int/2addr p2, p3

    aget-short p2, v0, p2

    invoke-static {p2}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result p2

    add-int/2addr p1, p2

    goto :goto_1

    .line 13
    :cond_0
    iget-object p3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    aget-short p3, p3, p2

    invoke-static {p3}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 14
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->k:[S

    aget-short p1, p1, p2

    invoke-static {p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result p1

    goto :goto_0

    .line 15
    :cond_1
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->k:[S

    aget-short v0, v0, p2

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v0

    add-int/2addr p3, v0

    .line 16
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->l:[S

    aget-short p2, v0, p2

    add-int/lit8 p1, p1, -0x2

    invoke-static {p2, p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(II)I

    move-result p1

    :goto_0
    add-int/2addr p1, p3

    :goto_1
    return p1
.end method

.method b()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    if-nez v0, :cond_1

    .line 2
    new-instance v0, Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-direct {v0}, Lcom/tencent/beacon/base/net/b/a/a/a;-><init>()V

    .line 3
    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Q:I

    if-nez v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    .line 4
    :goto_0
    invoke-virtual {v0, v1}, Lcom/tencent/beacon/base/net/b/a/a/a;->c(I)V

    .line 5
    iput-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->I:I

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->J:I

    invoke-virtual {v0, v1, v2}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(II)V

    .line 7
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->K:I

    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->L:I

    if-ne v0, v1, :cond_2

    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->M:I

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    if-ne v1, v2, :cond_2

    return-void

    .line 8
    :cond_2
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    const/16 v3, 0x1000

    const/16 v4, 0x112

    invoke-virtual {v1, v0, v3, v2, v4}, Lcom/tencent/beacon/base/net/b/a/a/a;->a(IIII)Z

    .line 9
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->K:I

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->L:I

    .line 10
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->M:I

    return-void
.end method

.method b(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->g()V

    .line 18
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/tencent/beacon/base/net/b/a/b/c;->k(I)V

    .line 19
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a()V

    .line 20
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {p1}, Lcom/tencent/beacon/base/net/b/a/c/d;->b()V

    return-void
.end method

.method public b(Ljava/io/OutputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Z:[B

    iget v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    const/4 v2, 0x5

    mul-int/2addr v1, v2

    iget v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->I:I

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x9

    iget v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->J:I

    add-int/2addr v1, v3

    int-to-byte v1, v1

    const/4 v3, 0x0

    aput-byte v1, v0, v3

    move v0, v3

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 22
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Z:[B

    add-int/lit8 v4, v0, 0x1

    iget v5, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->K:I

    mul-int/lit8 v0, v0, 0x8

    shr-int v0, v5, v0

    int-to-byte v0, v0

    aput-byte v0, v1, v4

    move v0, v4

    goto :goto_0

    .line 23
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Z:[B

    invoke-virtual {p1, v0, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method c(I)I
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 1
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->y:I

    iget v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->z:I

    if-eq v2, v3, :cond_0

    .line 2
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v2, v1, v3

    iget v2, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    sub-int/2addr v2, v3

    .line 3
    aget-object v4, v1, v3

    iget v4, v4, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    iput v4, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    .line 4
    aget-object v1, v1, v3

    iget v1, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    iput v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->z:I

    return v2

    :cond_0
    const/4 v2, 0x0

    .line 5
    iput v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->y:I

    iput v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->z:I

    .line 6
    iget-boolean v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->A:Z

    if-nez v3, :cond_1

    .line 7
    invoke-virtual/range {p0 .. p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->f()I

    move-result v3

    goto :goto_0

    .line 8
    :cond_1
    iget v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->v:I

    .line 9
    iput-boolean v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->A:Z

    .line 10
    :goto_0
    iget v4, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->w:I

    .line 11
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v5}, Lcom/tencent/beacon/base/net/b/a/a/b;->b()I

    move-result v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    const/4 v7, -0x1

    const/4 v8, 0x2

    if-ge v5, v8, :cond_2

    .line 12
    iput v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    return v6

    :cond_2
    move v5, v2

    move v9, v5

    :goto_1
    const/4 v10, 0x4

    if-ge v5, v10, :cond_4

    .line 13
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aget v11, v11, v5

    aput v11, v10, v5

    .line 14
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    const/16 v13, 0x111

    invoke-virtual {v12, v7, v11, v13}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(III)I

    move-result v11

    aput v11, v10, v5

    .line 15
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    aget v11, v10, v5

    aget v10, v10, v9

    if-le v11, v10, :cond_3

    move v9, v5

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 16
    :cond_4
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    aget v5, v5, v9

    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    if-lt v5, v11, :cond_5

    .line 17
    iput v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    add-int/lit8 v1, v5, -0x1

    .line 19
    invoke-virtual {v0, v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->f(I)V

    return v5

    :cond_5
    if-lt v3, v11, :cond_6

    .line 20
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    sub-int/2addr v4, v6

    aget v1, v1, v4

    add-int/2addr v1, v10

    iput v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    add-int/lit8 v1, v3, -0x1

    .line 21
    invoke-virtual {v0, v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->f(I)V

    return v3

    .line 22
    :cond_6
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v5, v7}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v5

    .line 23
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->d:[I

    aget v12, v12, v2

    const/4 v13, -0x2

    rsub-int/lit8 v12, v12, -0x2

    invoke-virtual {v11, v12}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v11

    if-ge v3, v8, :cond_7

    if-eq v5, v11, :cond_7

    .line 24
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    aget v12, v12, v9

    if-ge v12, v8, :cond_7

    .line 25
    iput v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    return v6

    .line 26
    :cond_7
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v14, v12, v2

    iget v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    iput v15, v14, Lcom/tencent/beacon/base/net/b/a/b/c$d;->a:I

    .line 27
    iget v14, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v14, v1

    .line 28
    aget-object v12, v12, v6

    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/2addr v15, v10

    add-int/2addr v15, v14

    aget-short v13, v13, v15

    invoke-static {v13}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v13

    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget-byte v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->c:B

    .line 29
    invoke-virtual {v15, v1, v7}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(IB)Lcom/tencent/beacon/base/net/b/a/b/c$c$a;

    move-result-object v7

    iget v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v15}, Lcom/tencent/beacon/base/net/b/a/b/a;->b(I)Z

    move-result v15

    xor-int/2addr v15, v6

    invoke-virtual {v7, v15, v11, v5}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(ZBB)I

    move-result v7

    add-int/2addr v13, v7

    iput v13, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 30
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v7, v7, v6

    invoke-virtual {v7}, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b()V

    .line 31
    iget-object v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    iget v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    shl-int/2addr v12, v10

    add-int/2addr v12, v14

    aget-short v7, v7, v12

    invoke-static {v7}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v7

    .line 32
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    iget v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    aget-short v12, v12, v13

    invoke-static {v12}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v12

    add-int/2addr v12, v7

    if-ne v11, v5, :cond_8

    .line 33
    iget v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v0, v5, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(II)I

    move-result v5

    add-int/2addr v5, v12

    .line 34
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v13, v11, v6

    iget v13, v13, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v5, v13, :cond_8

    .line 35
    aget-object v13, v11, v6

    iput v5, v13, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 36
    aget-object v5, v11, v6

    invoke-virtual {v5}, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c()V

    .line 37
    :cond_8
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    aget v5, v5, v9

    if-lt v3, v5, :cond_9

    move v5, v3

    :cond_9
    if-ge v5, v8, :cond_a

    .line 38
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v1, v1, v6

    iget v1, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    iput v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->V:I

    return v6

    .line 39
    :cond_a
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v11, v9, v6

    iput v2, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 40
    aget-object v11, v9, v2

    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    aget v15, v13, v2

    iput v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    .line 41
    aget-object v11, v9, v2

    aget v15, v13, v6

    iput v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    .line 42
    aget-object v11, v9, v2

    aget v15, v13, v8

    iput v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    .line 43
    aget-object v9, v9, v2

    const/4 v11, 0x3

    aget v13, v13, v11

    iput v13, v9, Lcom/tencent/beacon/base/net/b/a/b/c$d;->l:I

    move v9, v5

    .line 44
    :goto_2
    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v15, v9, -0x1

    aget-object v9, v13, v9

    const v13, 0xfffffff

    iput v13, v9, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v15, v8, :cond_3f

    move v9, v2

    :goto_3
    if-ge v9, v10, :cond_e

    .line 45
    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    aget v15, v15, v9

    if-ge v15, v8, :cond_b

    goto :goto_5

    .line 46
    :cond_b
    iget v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-virtual {v0, v9, v13, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->b(III)I

    move-result v13

    add-int/2addr v13, v12

    .line 47
    :goto_4
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    add-int/lit8 v10, v15, -0x2

    invoke-virtual {v11, v10, v14}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->a(II)I

    move-result v10

    add-int/2addr v10, v13

    .line 48
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v11, v11, v15

    .line 49
    iget v6, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v10, v6, :cond_c

    .line 50
    iput v10, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 51
    iput v2, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 52
    iput v9, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 53
    iput-boolean v2, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    :cond_c
    add-int/lit8 v15, v15, -0x1

    if-ge v15, v8, :cond_d

    :goto_5
    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x1

    const/4 v10, 0x4

    const/4 v11, 0x3

    const v13, 0xfffffff

    goto :goto_3

    :cond_d
    const/4 v6, 0x1

    const/4 v10, 0x4

    goto :goto_4

    .line 54
    :cond_e
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    aget-short v6, v6, v9

    invoke-static {v6}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v6

    add-int/2addr v7, v6

    .line 55
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->U:[I

    aget v6, v6, v2

    if-lt v6, v8, :cond_f

    const/4 v9, 0x1

    add-int/2addr v6, v9

    goto :goto_6

    :cond_f
    move v6, v8

    :goto_6
    if-gt v6, v3, :cond_13

    move v3, v2

    .line 56
    :goto_7
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    aget v9, v9, v3

    if-le v6, v9, :cond_10

    add-int/lit8 v3, v3, 0x2

    goto :goto_7

    .line 57
    :cond_10
    :goto_8
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    add-int/lit8 v10, v3, 0x1

    aget v9, v9, v10

    .line 58
    invoke-virtual {v0, v9, v6, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(III)I

    move-result v10

    add-int/2addr v10, v7

    .line 59
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v11, v11, v6

    .line 60
    iget v12, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v10, v12, :cond_11

    .line 61
    iput v10, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 62
    iput v2, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    add-int/lit8 v9, v9, 0x4

    .line 63
    iput v9, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 64
    iput-boolean v2, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    .line 65
    :cond_11
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    aget v9, v9, v3

    if-ne v6, v9, :cond_12

    add-int/lit8 v3, v3, 0x2

    if-ne v3, v4, :cond_12

    goto :goto_9

    :cond_12
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_13
    :goto_9
    move v3, v2

    :goto_a
    add-int/lit8 v4, v3, 0x1

    if-ne v4, v5, :cond_14

    .line 66
    invoke-virtual {v0, v4}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(I)I

    move-result v1

    return v1

    .line 67
    :cond_14
    invoke-virtual/range {p0 .. p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->f()I

    move-result v6

    .line 68
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->w:I

    .line 69
    iget v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    if-lt v6, v9, :cond_15

    .line 70
    iput v6, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->v:I

    const/4 v1, 0x1

    .line 71
    iput-boolean v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->A:Z

    .line 72
    invoke-virtual {v0, v4}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(I)I

    move-result v1

    return v1

    :cond_15
    add-int/lit8 v9, v1, 0x1

    .line 73
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v11, v10, v4

    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 74
    aget-object v12, v10, v4

    iget-boolean v12, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    if-eqz v12, :cond_18

    add-int/lit8 v11, v11, -0x1

    .line 75
    aget-object v12, v10, v4

    iget-boolean v12, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c:Z

    if-eqz v12, :cond_17

    .line 76
    aget-object v12, v10, v4

    iget v12, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->d:I

    aget-object v12, v10, v12

    iget v12, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->a:I

    .line 77
    aget-object v10, v10, v4

    iget v10, v10, Lcom/tencent/beacon/base/net/b/a/b/c$d;->e:I

    const/4 v13, 0x4

    if-ge v10, v13, :cond_16

    .line 78
    invoke-static {v12}, Lcom/tencent/beacon/base/net/b/a/b/a;->e(I)I

    move-result v10

    goto :goto_b

    .line 79
    :cond_16
    invoke-static {v12}, Lcom/tencent/beacon/base/net/b/a/b/a;->d(I)I

    move-result v10

    goto :goto_b

    .line 80
    :cond_17
    aget-object v10, v10, v11

    iget v10, v10, Lcom/tencent/beacon/base/net/b/a/b/c$d;->a:I

    .line 81
    :goto_b
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v10

    goto :goto_c

    .line 82
    :cond_18
    aget-object v10, v10, v11

    iget v10, v10, Lcom/tencent/beacon/base/net/b/a/b/c$d;->a:I

    :goto_c
    if-ne v11, v3, :cond_1a

    .line 83
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v11, v11, v4

    invoke-virtual {v11}, Lcom/tencent/beacon/base/net/b/a/b/c$d;->a()Z

    move-result v11

    if-eqz v11, :cond_19

    .line 84
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->f(I)I

    move-result v10

    goto/16 :goto_e

    .line 85
    :cond_19
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v10

    goto/16 :goto_e

    .line 86
    :cond_1a
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v13, v12, v4

    iget-boolean v13, v13, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    if-eqz v13, :cond_1b

    aget-object v13, v12, v4

    iget-boolean v13, v13, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c:Z

    if-eqz v13, :cond_1b

    .line 87
    aget-object v11, v12, v4

    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->d:I

    .line 88
    aget-object v12, v12, v4

    iget v12, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->e:I

    .line 89
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->e(I)I

    move-result v10

    const/4 v13, 0x4

    goto :goto_d

    .line 90
    :cond_1b
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v12, v12, v4

    iget v12, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    const/4 v13, 0x4

    if-ge v12, v13, :cond_1c

    .line 91
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->e(I)I

    move-result v10

    goto :goto_d

    .line 92
    :cond_1c
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->d(I)I

    move-result v10

    .line 93
    :goto_d
    iget-object v14, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v11, v14, v11

    if-ge v12, v13, :cond_20

    if-nez v12, :cond_1d

    .line 94
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    iget v13, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    aput v13, v12, v2

    .line 95
    iget v13, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    const/4 v14, 0x1

    aput v13, v12, v14

    .line 96
    iget v13, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    aput v13, v12, v8

    .line 97
    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->l:I

    const/4 v13, 0x3

    aput v11, v12, v13

    goto :goto_e

    :cond_1d
    const/4 v13, 0x3

    const/4 v14, 0x1

    if-ne v12, v14, :cond_1e

    .line 98
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    aput v15, v12, v2

    .line 99
    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    aput v15, v12, v14

    .line 100
    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    aput v15, v12, v8

    .line 101
    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->l:I

    aput v11, v12, v13

    goto :goto_e

    :cond_1e
    if-ne v12, v8, :cond_1f

    .line 102
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    aput v15, v12, v2

    .line 103
    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    aput v15, v12, v14

    .line 104
    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    aput v15, v12, v8

    .line 105
    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->l:I

    aput v11, v12, v13

    goto :goto_e

    .line 106
    :cond_1f
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->l:I

    aput v15, v12, v2

    .line 107
    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    aput v15, v12, v14

    .line 108
    iget v15, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    aput v15, v12, v8

    .line 109
    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    aput v11, v12, v13

    goto :goto_e

    :cond_20
    const/4 v13, 0x3

    const/4 v14, 0x1

    .line 110
    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    add-int/lit8 v12, v12, -0x4

    aput v12, v15, v2

    .line 111
    iget v12, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    aput v12, v15, v14

    .line 112
    iget v12, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    aput v12, v15, v8

    .line 113
    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    aput v11, v15, v13

    .line 114
    :goto_e
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v12, v11, v4

    iput v10, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->a:I

    .line 115
    aget-object v12, v11, v4

    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    aget v14, v13, v2

    iput v14, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->i:I

    .line 116
    aget-object v12, v11, v4

    const/4 v14, 0x1

    aget v15, v13, v14

    iput v15, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->j:I

    .line 117
    aget-object v12, v11, v4

    aget v14, v13, v8

    iput v14, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->k:I

    .line 118
    aget-object v12, v11, v4

    const/16 v17, 0x3

    aget v13, v13, v17

    iput v13, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->l:I

    .line 119
    aget-object v11, v11, v4

    iget v11, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 120
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    const/4 v13, -0x1

    invoke-virtual {v12, v13}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v12

    .line 121
    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v14, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    aget v14, v14, v2

    const/4 v15, -0x2

    rsub-int/lit8 v14, v14, -0x2

    invoke-virtual {v13, v14}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v13

    .line 122
    iget v14, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v14, v9

    .line 123
    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/lit8 v18, v10, 0x4

    add-int v18, v18, v14

    aget-short v15, v15, v18

    .line 124
    invoke-static {v15}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v15

    add-int/2addr v15, v11

    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    move/from16 p1, v5

    const/4 v5, -0x2

    .line 125
    invoke-virtual {v8, v5}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v8

    invoke-virtual {v2, v9, v8}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(IB)Lcom/tencent/beacon/base/net/b/a/b/c$c$a;

    move-result-object v2

    .line 126
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->b(I)Z

    move-result v8

    const/16 v16, 0x1

    xor-int/lit8 v8, v8, 0x1

    invoke-virtual {v2, v8, v13, v12}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(ZBB)I

    move-result v2

    add-int/2addr v15, v2

    .line 127
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v3, v3, 0x2

    aget-object v2, v2, v3

    .line 128
    iget v8, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v15, v8, :cond_21

    .line 129
    iput v15, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 130
    iput v4, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 131
    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b()V

    const/4 v8, 0x1

    goto :goto_f

    :cond_21
    const/4 v8, 0x0

    .line 132
    :goto_f
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    aget-short v5, v5, v18

    invoke-static {v5}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v5

    add-int/2addr v11, v5

    .line 133
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    aget-short v5, v5, v10

    invoke-static {v5}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v5

    add-int/2addr v5, v11

    move/from16 v18, v7

    if-ne v13, v12, :cond_23

    .line 134
    iget v7, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    if-ge v7, v4, :cond_22

    iget v7, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    if-eqz v7, :cond_23

    .line 135
    :cond_22
    invoke-virtual {v0, v10, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(II)I

    move-result v7

    add-int/2addr v7, v5

    move/from16 v19, v8

    .line 136
    iget v8, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-gt v7, v8, :cond_24

    .line 137
    iput v7, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 138
    iput v4, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 139
    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c()V

    const/16 v19, 0x1

    goto :goto_10

    :cond_23
    move/from16 v19, v8

    .line 140
    :cond_24
    :goto_10
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/a/b;->b()I

    move-result v2

    const/4 v7, 0x1

    add-int/2addr v2, v7

    rsub-int v7, v4, 0xfff

    .line 141
    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v7, 0x2

    if-ge v2, v7, :cond_25

    move/from16 v5, p1

    move v3, v4

    move v8, v7

    move v1, v9

    const/4 v2, 0x0

    goto/16 :goto_a

    .line 142
    :cond_25
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    if-le v2, v7, :cond_26

    move v8, v7

    goto :goto_11

    :cond_26
    move v8, v2

    :goto_11
    if-nez v19, :cond_29

    if-eq v13, v12, :cond_29

    add-int/lit8 v12, v2, -0x1

    .line 143
    invoke-static {v12, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 144
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    move/from16 v19, v11

    const/4 v11, 0x0

    aget v13, v13, v11

    invoke-virtual {v12, v11, v13, v7}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(III)I

    move-result v7

    const/4 v11, 0x2

    if-lt v7, v11, :cond_28

    .line 145
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v11

    add-int/lit8 v1, v1, 0x2

    .line 146
    iget v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v1, v12

    .line 147
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/lit8 v13, v11, 0x4

    add-int/2addr v13, v1

    aget-short v12, v12, v13

    .line 148
    invoke-static {v12}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v12

    add-int/2addr v15, v12

    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    aget-short v12, v12, v11

    .line 149
    invoke-static {v12}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v12

    add-int/2addr v15, v12

    add-int v12, v3, v7

    move/from16 v13, p1

    :goto_12
    if-ge v13, v12, :cond_27

    move/from16 v20, v6

    .line 150
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v13, v13, 0x1

    aget-object v6, v6, v13

    move/from16 p1, v13

    const v13, 0xfffffff

    iput v13, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    move/from16 v13, p1

    move/from16 v6, v20

    goto :goto_12

    :cond_27
    move/from16 v20, v6

    const/4 v6, 0x0

    .line 151
    invoke-virtual {v0, v6, v7, v11, v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(IIII)I

    move-result v1

    add-int/2addr v15, v1

    .line 152
    iget-object v1, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v1, v1, v12

    .line 153
    iget v7, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v15, v7, :cond_2a

    .line 154
    iput v15, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 155
    iput v3, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 156
    iput v6, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    const/4 v3, 0x1

    .line 157
    iput-boolean v3, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    .line 158
    iput-boolean v6, v1, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c:Z

    goto :goto_14

    :cond_28
    move/from16 v20, v6

    goto :goto_13

    :cond_29
    move/from16 v20, v6

    move/from16 v19, v11

    :goto_13
    move/from16 v13, p1

    :cond_2a
    :goto_14
    const/4 v1, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x2

    :goto_15
    if-ge v1, v6, :cond_33

    .line 159
    iget-object v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    aget v11, v11, v1

    const/4 v12, -0x1

    invoke-virtual {v3, v12, v11, v8}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(III)I

    move-result v3

    const/4 v11, 0x2

    if-ge v3, v11, :cond_2b

    move/from16 p1, v5

    move/from16 v24, v9

    goto/16 :goto_18

    :cond_2b
    move v11, v3

    :goto_16
    add-int v15, v4, v11

    if-ge v13, v15, :cond_2c

    .line 160
    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v13, v13, 0x1

    aget-object v15, v15, v13

    const v6, 0xfffffff

    iput v6, v15, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    const/4 v6, 0x4

    goto :goto_16

    .line 161
    :cond_2c
    invoke-virtual {v0, v1, v11, v10, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(IIII)I

    move-result v6

    add-int/2addr v6, v5

    .line 162
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v12, v12, v15

    .line 163
    iget v15, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v6, v15, :cond_2d

    .line 164
    iput v6, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 165
    iput v4, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 166
    iput v1, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    const/4 v6, 0x0

    .line 167
    iput-boolean v6, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    :cond_2d
    add-int/lit8 v11, v11, -0x1

    const/4 v6, 0x2

    if-ge v11, v6, :cond_32

    if-nez v1, :cond_2e

    add-int/lit8 v7, v3, 0x1

    :cond_2e
    if-ge v3, v2, :cond_31

    add-int/lit8 v6, v2, -0x1

    sub-int/2addr v6, v3

    .line 168
    iget v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 169
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    aget v12, v12, v1

    invoke-virtual {v11, v3, v12, v6}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(III)I

    move-result v6

    const/4 v11, 0x2

    if-lt v6, v11, :cond_31

    .line 170
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->e(I)I

    move-result v11

    add-int v12, v9, v3

    .line 171
    iget v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v15, v12

    .line 172
    invoke-virtual {v0, v1, v3, v10, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(IIII)I

    move-result v21

    add-int v21, v5, v21

    move/from16 p1, v5

    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/lit8 v22, v11, 0x4

    add-int v22, v22, v15

    aget-short v5, v5, v22

    .line 173
    invoke-static {v5}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v5

    add-int v21, v21, v5

    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    move/from16 v22, v7

    add-int/lit8 v7, v3, -0x1

    move/from16 v23, v13

    add-int/lit8 v13, v3, -0x2

    .line 174
    invoke-virtual {v15, v13}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v13

    .line 175
    invoke-virtual {v5, v12, v13}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(IB)Lcom/tencent/beacon/base/net/b/a/b/c$c$a;

    move-result-object v5

    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->T:[I

    aget v15, v15, v1

    move/from16 v24, v9

    const/4 v9, 0x1

    add-int/2addr v15, v9

    sub-int v15, v7, v15

    .line 176
    invoke-virtual {v13, v15}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v13

    iget-object v15, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    .line 177
    invoke-virtual {v15, v7}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v7

    .line 178
    invoke-virtual {v5, v9, v13, v7}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(ZBB)I

    move-result v5

    add-int v21, v21, v5

    .line 179
    invoke-static {v11}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v5

    add-int/2addr v12, v9

    .line 180
    iget v7, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v7, v12

    .line 181
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/lit8 v11, v5, 0x4

    add-int/2addr v11, v7

    aget-short v9, v9, v11

    invoke-static {v9}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v9

    add-int v21, v21, v9

    .line 182
    iget-object v9, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    aget-short v9, v9, v5

    invoke-static {v9}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v9

    add-int v21, v21, v9

    add-int/lit8 v9, v3, 0x1

    add-int/2addr v9, v6

    move/from16 v13, v23

    :goto_17
    add-int v11, v4, v9

    if-ge v13, v11, :cond_2f

    .line 183
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v13, v13, 0x1

    aget-object v11, v11, v13

    const v12, 0xfffffff

    iput v12, v11, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    goto :goto_17

    :cond_2f
    const/4 v12, 0x0

    .line 184
    invoke-virtual {v0, v12, v6, v5, v7}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(IIII)I

    move-result v5

    add-int v5, v21, v5

    .line 185
    iget-object v6, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v6, v6, v11

    .line 186
    iget v7, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v5, v7, :cond_30

    .line 187
    iput v5, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    add-int/2addr v3, v4

    const/4 v5, 0x1

    add-int/2addr v3, v5

    .line 188
    iput v3, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 189
    iput v12, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    .line 190
    iput-boolean v5, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    .line 191
    iput-boolean v5, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c:Z

    .line 192
    iput v4, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->d:I

    .line 193
    iput v1, v6, Lcom/tencent/beacon/base/net/b/a/b/c$d;->e:I

    :cond_30
    move/from16 v7, v22

    goto :goto_18

    :cond_31
    move/from16 p1, v5

    move/from16 v22, v7

    move/from16 v24, v9

    move/from16 v23, v13

    move/from16 v7, v22

    move/from16 v13, v23

    :goto_18
    add-int/lit8 v1, v1, 0x1

    move/from16 v5, p1

    move/from16 v9, v24

    const/4 v6, 0x4

    goto/16 :goto_15

    :cond_32
    move/from16 v23, v13

    const/4 v6, 0x4

    const/4 v12, -0x1

    goto/16 :goto_16

    :cond_33
    move/from16 v24, v9

    move/from16 v5, v20

    if-le v5, v8, :cond_35

    const/4 v1, 0x0

    .line 194
    :goto_19
    iget-object v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    aget v5, v3, v1

    if-le v8, v5, :cond_34

    add-int/lit8 v1, v1, 0x2

    goto :goto_19

    .line 195
    :cond_34
    aput v8, v3, v1

    add-int/lit8 v1, v1, 0x2

    move v6, v8

    goto :goto_1a

    :cond_35
    move v6, v5

    move/from16 v1, v18

    :goto_1a
    if-lt v6, v7, :cond_3e

    .line 196
    iget-object v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    aget-short v3, v3, v10

    invoke-static {v3}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v3

    add-int v11, v19, v3

    :goto_1b
    add-int v3, v4, v6

    if-ge v13, v3, :cond_36

    .line 197
    iget-object v3, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v13, v13, 0x1

    aget-object v3, v3, v13

    const v5, 0xfffffff

    iput v5, v3, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    goto :goto_1b

    :cond_36
    const/4 v3, 0x0

    .line 198
    :goto_1c
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    aget v5, v5, v3

    if-le v7, v5, :cond_37

    add-int/lit8 v3, v3, 0x2

    goto :goto_1c

    .line 199
    :cond_37
    :goto_1d
    iget-object v5, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    add-int/lit8 v6, v3, 0x1

    aget v5, v5, v6

    .line 200
    invoke-virtual {v0, v5, v7, v14}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(III)I

    move-result v6

    add-int/2addr v6, v11

    .line 201
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int v9, v4, v7

    aget-object v8, v8, v9

    .line 202
    iget v12, v8, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v6, v12, :cond_38

    .line 203
    iput v6, v8, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    .line 204
    iput v4, v8, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    add-int/lit8 v12, v5, 0x4

    .line 205
    iput v12, v8, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    const/4 v12, 0x0

    .line 206
    iput-boolean v12, v8, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    .line 207
    :cond_38
    iget-object v8, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    aget v8, v8, v3

    if-ne v7, v8, :cond_3d

    if-ge v7, v2, :cond_3b

    add-int/lit8 v8, v2, -0x1

    sub-int/2addr v8, v7

    .line 208
    iget v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    invoke-static {v8, v12}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 209
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v12, v7, v5, v8}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(III)I

    move-result v8

    const/4 v12, 0x2

    if-lt v8, v12, :cond_3b

    .line 210
    invoke-static {v10}, Lcom/tencent/beacon/base/net/b/a/b/a;->d(I)I

    move-result v15

    add-int v12, v24, v7

    move/from16 p1, v2

    .line 211
    iget v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v2, v12

    move/from16 v18, v10

    .line 212
    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/lit8 v19, v15, 0x4

    add-int v19, v19, v2

    aget-short v2, v10, v19

    .line 213
    invoke-static {v2}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(I)I

    move-result v2

    add-int/2addr v6, v2

    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    move/from16 v19, v11

    add-int/lit8 v11, v7, -0x1

    move/from16 v20, v13

    add-int/lit8 v13, v7, -0x2

    .line 214
    invoke-virtual {v10, v13}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v10

    .line 215
    invoke-virtual {v2, v12, v10}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a(IB)Lcom/tencent/beacon/base/net/b/a/b/c$c$a;

    move-result-object v2

    iget-object v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    add-int/lit8 v13, v5, 0x1

    sub-int v13, v7, v13

    move/from16 v21, v14

    const/4 v14, 0x1

    sub-int/2addr v13, v14

    .line 216
    invoke-virtual {v10, v13}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v10

    iget-object v13, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    .line 217
    invoke-virtual {v13, v11}, Lcom/tencent/beacon/base/net/b/a/a/b;->a(I)B

    move-result v11

    .line 218
    invoke-virtual {v2, v14, v10, v11}, Lcom/tencent/beacon/base/net/b/a/b/c$c$a;->a(ZBB)I

    move-result v2

    add-int/2addr v6, v2

    .line 219
    invoke-static {v15}, Lcom/tencent/beacon/base/net/b/a/b/a;->c(I)I

    move-result v2

    add-int/2addr v12, v14

    .line 220
    iget v10, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    and-int/2addr v10, v12

    .line 221
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    shl-int/lit8 v12, v2, 0x4

    add-int/2addr v12, v10

    aget-short v11, v11, v12

    invoke-static {v11}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v11

    add-int/2addr v6, v11

    .line 222
    iget-object v11, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    aget-short v11, v11, v2

    invoke-static {v11}, Lcom/tencent/beacon/base/net/b/a/c/d;->b(I)I

    move-result v11

    add-int/2addr v6, v11

    add-int/lit8 v11, v7, 0x1

    add-int/2addr v11, v8

    move/from16 v13, v20

    :goto_1e
    add-int v12, v4, v11

    if-ge v13, v12, :cond_39

    .line 223
    iget-object v12, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    add-int/lit8 v13, v13, 0x1

    aget-object v12, v12, v13

    const v14, 0xfffffff

    iput v14, v12, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    goto :goto_1e

    :cond_39
    const v14, 0xfffffff

    const/4 v15, 0x0

    .line 224
    invoke-virtual {v0, v15, v8, v2, v10}, Lcom/tencent/beacon/base/net/b/a/b/c;->a(IIII)I

    move-result v2

    add-int/2addr v6, v2

    .line 225
    iget-object v2, v0, Lcom/tencent/beacon/base/net/b/a/b/c;->e:[Lcom/tencent/beacon/base/net/b/a/b/c$d;

    aget-object v2, v2, v12

    .line 226
    iget v8, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    if-ge v6, v8, :cond_3a

    .line 227
    iput v6, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->f:I

    add-int/lit8 v9, v9, 0x1

    .line 228
    iput v9, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->g:I

    .line 229
    iput v15, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->h:I

    const/4 v6, 0x1

    .line 230
    iput-boolean v6, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->b:Z

    .line 231
    iput-boolean v6, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->c:Z

    .line 232
    iput v4, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->d:I

    add-int/lit8 v5, v5, 0x4

    .line 233
    iput v5, v2, Lcom/tencent/beacon/base/net/b/a/b/c$d;->e:I

    goto :goto_1f

    :cond_3a
    const/4 v6, 0x1

    :goto_1f
    move v5, v13

    goto :goto_20

    :cond_3b
    move/from16 p1, v2

    move/from16 v18, v10

    move/from16 v19, v11

    move/from16 v20, v13

    move/from16 v21, v14

    const/4 v6, 0x1

    const v14, 0xfffffff

    const/4 v15, 0x0

    move/from16 v5, v20

    :goto_20
    add-int/lit8 v3, v3, 0x2

    if-ne v3, v1, :cond_3c

    move v3, v4

    move v2, v15

    move/from16 v1, v24

    goto :goto_22

    :cond_3c
    move v13, v5

    goto :goto_21

    :cond_3d
    move/from16 p1, v2

    move/from16 v18, v10

    move/from16 v19, v11

    move/from16 v20, v13

    move/from16 v21, v14

    const/4 v6, 0x1

    const v14, 0xfffffff

    const/4 v15, 0x0

    :goto_21
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, p1

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v14, v21

    goto/16 :goto_1d

    :cond_3e
    move v3, v4

    move v5, v13

    move/from16 v1, v24

    const/4 v2, 0x0

    :goto_22
    const/4 v8, 0x2

    goto/16 :goto_a

    :cond_3f
    move v9, v8

    move v9, v15

    goto/16 :goto_2
.end method

.method c()V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    .line 234
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->D:[I

    iget-object v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->p:Lcom/tencent/beacon/base/net/b/a/c/b;

    invoke-virtual {v3, v1}, Lcom/tencent/beacon/base/net/b/a/c/b;->b(I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 235
    :cond_0
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->E:I

    return-void
.end method

.method public c(III)Z
    .locals 2

    if-ltz p2, :cond_1

    const/4 v0, 0x4

    if-gt p2, v0, :cond_1

    if-ltz p1, :cond_1

    const/16 v1, 0x8

    if-gt p1, v1, :cond_1

    if-ltz p3, :cond_1

    if-le p3, v0, :cond_0

    goto :goto_0

    .line 236
    :cond_0
    iput p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->I:I

    .line 237
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->J:I

    .line 238
    iput p3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    const/4 p1, 0x1

    shl-int p2, p1, p3

    sub-int/2addr p2, p1

    .line 239
    iput p2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->H:I

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method d()V
    .locals 11

    const/4 v0, 0x4

    move v1, v0

    :goto_0
    const/16 v2, 0x80

    if-ge v1, v2, :cond_0

    .line 4
    invoke-static {v1}, Lcom/tencent/beacon/base/net/b/a/b/c;->d(I)I

    move-result v2

    shr-int/lit8 v3, v2, 0x1

    add-int/lit8 v3, v3, -0x1

    and-int/lit8 v4, v2, 0x1

    or-int/lit8 v4, v4, 0x2

    shl-int/2addr v4, v3

    .line 5
    iget-object v5, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->aa:[I

    iget-object v6, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->o:[S

    sub-int v2, v4, v2

    add-int/lit8 v2, v2, -0x1

    sub-int v4, v1, v4

    invoke-static {v6, v2, v3, v4}, Lcom/tencent/beacon/base/net/b/a/c/b;->a([SIII)I

    move-result v2

    aput v2, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_5

    .line 6
    iget-object v4, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->n:[Lcom/tencent/beacon/base/net/b/a/c/b;

    aget-object v4, v4, v3

    shl-int/lit8 v5, v3, 0x6

    move v6, v1

    .line 7
    :goto_2
    iget v7, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->F:I

    if-ge v6, v7, :cond_1

    .line 8
    iget-object v7, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->B:[I

    add-int v8, v5, v6

    invoke-virtual {v4, v6}, Lcom/tencent/beacon/base/net/b/a/c/b;->a(I)I

    move-result v9

    aput v9, v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_1
    const/16 v4, 0xe

    .line 9
    :goto_3
    iget v6, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->F:I

    if-ge v4, v6, :cond_2

    .line 10
    iget-object v6, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->B:[I

    add-int v7, v5, v4

    aget v8, v6, v7

    shr-int/lit8 v9, v4, 0x1

    add-int/lit8 v9, v9, -0x5

    shl-int/lit8 v9, v9, 0x6

    add-int/2addr v8, v9

    aput v8, v6, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_2
    mul-int/lit16 v4, v3, 0x80

    move v6, v1

    :goto_4
    if-ge v6, v0, :cond_3

    .line 11
    iget-object v7, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->C:[I

    add-int v8, v4, v6

    iget-object v9, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->B:[I

    add-int v10, v5, v6

    aget v9, v9, v10

    aput v9, v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_3
    :goto_5
    if-ge v6, v2, :cond_4

    .line 12
    iget-object v7, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->C:[I

    add-int v8, v4, v6

    iget-object v9, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->B:[I

    invoke-static {v6}, Lcom/tencent/beacon/base/net/b/a/b/c;->d(I)I

    move-result v10

    add-int/2addr v10, v5

    aget v9, v9, v10

    iget-object v10, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->aa:[I

    aget v10, v10, v6

    add-int/2addr v9, v10

    aput v9, v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 13
    :cond_5
    iput v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->ba:I

    return-void
.end method

.method e()V
    .locals 4

    .line 4
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->a()V

    .line 5
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->d()V

    .line 6
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 7
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->m:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 8
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 9
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->j:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 10
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->k:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 11
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->l:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 12
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->o:[S

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([S)V

    .line 13
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->s:Lcom/tencent/beacon/base/net/b/a/b/c$c;

    invoke-virtual {v0}, Lcom/tencent/beacon/base/net/b/a/b/c$c;->a()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 14
    iget-object v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->n:[Lcom/tencent/beacon/base/net/b/a/c/b;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/tencent/beacon/base/net/b/a/c/b;->a()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 15
    :cond_0
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    const/4 v3, 0x1

    shl-int v2, v3, v2

    invoke-virtual {v1, v2}, Lcom/tencent/beacon/base/net/b/a/b/c$a;->a(I)V

    .line 16
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->r:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->G:I

    shl-int v2, v3, v2

    invoke-virtual {v1, v2}, Lcom/tencent/beacon/base/net/b/a/b/c$a;->a(I)V

    .line 17
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->p:Lcom/tencent/beacon/base/net/b/a/c/b;

    invoke-virtual {v1}, Lcom/tencent/beacon/base/net/b/a/c/b;->a()V

    .line 18
    iput-boolean v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->A:Z

    .line 19
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->y:I

    .line 20
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->z:I

    .line 21
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    return-void
.end method

.method f()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    invoke-virtual {v0, v1}, Lcom/tencent/beacon/base/net/b/a/a/a;->a([I)I

    move-result v0

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->w:I

    if-lez v0, :cond_0

    .line 3
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->t:[I

    add-int/lit8 v2, v0, -0x2

    aget v2, v1, v2

    .line 4
    iget v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    if-ne v2, v3, :cond_1

    .line 5
    iget-object v3, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    add-int/lit8 v4, v2, -0x1

    add-int/lit8 v0, v0, -0x1

    aget v0, v1, v0

    rsub-int v1, v2, 0x111

    invoke-virtual {v3, v4, v0, v1}, Lcom/tencent/beacon/base/net/b/a/a/b;->b(III)I

    move-result v0

    add-int/2addr v2, v0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 6
    :cond_1
    :goto_0
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    return v2
.end method

.method f(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p1, :cond_0

    .line 7
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    invoke-virtual {v0, p1}, Lcom/tencent/beacon/base/net/b/a/a/a;->d(I)V

    .line 8
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->x:I

    :cond_0
    return-void
.end method

.method g()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->S:Z

    if-eqz v1, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/tencent/beacon/base/net/b/a/a/b;->g()V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->S:Z

    :cond_0
    return-void
.end method

.method public g(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method h()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v0}, Lcom/tencent/beacon/base/net/b/a/c/d;->e()V

    return-void
.end method

.method public h(I)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p1, v1, :cond_2

    const/high16 v2, 0x20000000

    if-le p1, v2, :cond_0

    goto :goto_1

    .line 2
    :cond_0
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->K:I

    :goto_0
    shl-int v2, v1, v0

    if-le p1, v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    mul-int/lit8 v0, v0, 0x2

    .line 3
    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->F:I

    return v1

    :cond_2
    :goto_1
    return v0
.end method

.method i()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->g()V

    .line 2
    invoke-virtual {p0}, Lcom/tencent/beacon/base/net/b/a/b/c;->h()V

    return-void
.end method

.method public i(I)Z
    .locals 2

    if-ltz p1, :cond_2

    const/4 v0, 0x2

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Q:I

    .line 4
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->Q:I

    .line 5
    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    if-eqz v1, :cond_1

    if-eq v0, p1, :cond_1

    const/4 p1, -0x1

    .line 6
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->L:I

    const/4 p1, 0x0

    .line 7
    iput-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->f:Lcom/tencent/beacon/base/net/b/a/a/a;

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public j(I)Z
    .locals 1

    const/4 v0, 0x5

    if-lt p1, v0, :cond_1

    const/16 v0, 0x111

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    iput p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->u:I

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method k(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->R:Z

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->h:[S

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    shl-int/lit8 v2, v2, 0x4

    add-int/2addr v2, p1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    .line 3
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->i:[S

    iget v2, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/tencent/beacon/base/net/b/a/c/d;->a([SII)V

    .line 4
    iget v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    invoke-static {v0}, Lcom/tencent/beacon/base/net/b/a/b/a;->d(I)I

    move-result v0

    iput v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->b:I

    .line 5
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->q:Lcom/tencent/beacon/base/net/b/a/b/c$b;

    iget-object v1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    invoke-virtual {v0, v1, v3, p1}, Lcom/tencent/beacon/base/net/b/a/b/c$b;->a(Lcom/tencent/beacon/base/net/b/a/c/d;II)V

    const/4 p1, 0x2

    .line 6
    invoke-static {p1}, Lcom/tencent/beacon/base/net/b/a/b/a;->a(I)I

    move-result p1

    .line 7
    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->n:[Lcom/tencent/beacon/base/net/b/a/c/b;

    aget-object p1, v0, p1

    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    const/16 v1, 0x3f

    invoke-virtual {p1, v0, v1}, Lcom/tencent/beacon/base/net/b/a/c/b;->a(Lcom/tencent/beacon/base/net/b/a/c/d;I)V

    .line 8
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    const v0, 0x3ffffff

    const/16 v1, 0x1a

    invoke-virtual {p1, v0, v1}, Lcom/tencent/beacon/base/net/b/a/c/d;->a(II)V

    .line 9
    iget-object p1, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->p:Lcom/tencent/beacon/base/net/b/a/c/b;

    iget-object v0, p0, Lcom/tencent/beacon/base/net/b/a/b/c;->g:Lcom/tencent/beacon/base/net/b/a/c/d;

    const/16 v1, 0xf

    invoke-virtual {p1, v0, v1}, Lcom/tencent/beacon/base/net/b/a/c/b;->b(Lcom/tencent/beacon/base/net/b/a/c/d;I)V

    return-void
.end method
