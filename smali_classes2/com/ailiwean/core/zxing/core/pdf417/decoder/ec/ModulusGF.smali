.class public final Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;
.super Ljava/lang/Object;
.source "ModulusGF.java"


# static fields
.field public static final PDF417_GF:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;


# instance fields
.field private final expTable:[I

.field private final logTable:[I

.field private final modulus:I

.field private final one:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

.field private final zero:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 31
    new-instance v0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;

    const/16 v1, 0x3a1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;-><init>(II)V

    sput-object v0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->PDF417_GF:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;

    return-void
.end method

.method private constructor <init>(II)V
    .locals 5

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput p1, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->modulus:I

    .line 41
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->expTable:[I

    .line 42
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->logTable:[I

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_0

    .line 45
    iget-object v4, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->expTable:[I

    aput v3, v4, v2

    mul-int/2addr v3, p2

    .line 46
    rem-int/2addr v3, p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_1
    add-int/lit8 v2, p1, -0x1

    if-ge p2, v2, :cond_1

    .line 49
    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->logTable:[I

    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->expTable:[I

    aget v3, v3, p2

    aput p2, v2, v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 52
    :cond_1
    new-instance p1, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    filled-new-array {v1}, [I

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;[I)V

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->zero:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    .line 53
    new-instance p1, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    filled-new-array {v0}, [I

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;[I)V

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->one:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    return-void
.end method


# virtual methods
.method add(II)I
    .locals 0

    add-int/2addr p1, p2

    .line 78
    iget p2, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->modulus:I

    rem-int/2addr p1, p2

    return p1
.end method

.method buildMonomial(II)Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;
    .locals 1

    if-ltz p1, :cond_1

    if-nez p2, :cond_0

    .line 70
    iget-object p1, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->zero:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    return-object p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 72
    new-array p1, p1, [I

    const/4 v0, 0x0

    .line 73
    aput p2, p1, v0

    .line 74
    new-instance p2, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    invoke-direct {p2, p0, p1}, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;[I)V

    return-object p2

    .line 67
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method exp(I)I
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->expTable:[I

    aget p1, v0, p1

    return p1
.end method

.method getOne()Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->one:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    return-object v0
.end method

.method getSize()I
    .locals 1

    .line 111
    iget v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->modulus:I

    return v0
.end method

.method getZero()Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->zero:Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusPoly;

    return-object v0
.end method

.method inverse(I)I
    .locals 3

    if-eqz p1, :cond_0

    .line 100
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->expTable:[I

    iget v1, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->modulus:I

    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->logTable:[I

    aget p1, v2, p1

    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    aget p1, v0, v1

    return p1

    .line 98
    :cond_0
    new-instance p1, Ljava/lang/ArithmeticException;

    invoke-direct {p1}, Ljava/lang/ArithmeticException;-><init>()V

    throw p1
.end method

.method log(I)I
    .locals 1

    if-eqz p1, :cond_0

    .line 93
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->logTable:[I

    aget p1, v0, p1

    return p1

    .line 91
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method multiply(II)I
    .locals 2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->expTable:[I

    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->logTable:[I

    aget p1, v1, p1

    aget p2, v1, p2

    add-int/2addr p1, p2

    iget p2, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->modulus:I

    add-int/lit8 p2, p2, -0x1

    rem-int/2addr p1, p2

    aget p1, v0, p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method subtract(II)I
    .locals 1

    .line 82
    iget v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/decoder/ec/ModulusGF;->modulus:I

    add-int/2addr p1, v0

    sub-int/2addr p1, p2

    rem-int/2addr p1, v0

    return p1
.end method
